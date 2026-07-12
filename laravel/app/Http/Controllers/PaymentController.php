<?php

namespace App\Http\Controllers;

use App\Models\Package;
use App\Models\Payment;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class PaymentController extends Controller
{
    // ── GET /api/check-access?package_id=xxx atau ?menu_name=xxx
    public function checkAccess(Request $request): JsonResponse
    {
        $packageId = $request->query('package_id');
        $menuName  = $request->query('menu_name', '');

        // Cari package
        if ($packageId) {
            $package = Package::find($packageId);
        } else {
            $package = Package::where('display_name', $menuName)
                ->orWhere('name', $menuName)
                ->first();
        }

        // Package tidak ditemukan → granted
        if (!$package) {
            return response()->json(['success' => true, 'access' => 'granted']);
        }

        // Package gratis → granted
        if ($package->is_free || $package->price == 0) {
            return response()->json(['success' => true, 'access' => 'granted']);
        }

        // Package premium → cek token
        $user  = null;
        $token = $request->bearerToken();
        if ($token) {
            $tokenModel = \Laravel\Sanctum\PersonalAccessToken::findToken($token);
            if ($tokenModel) {
                $user = $tokenModel->tokenable;
            }
        }

        if (!$user) {
            return response()->json(['success' => true, 'access' => 'login_required']);
        }

        // Cek apakah sudah approved
        $approved = Payment::where('user_id', $user->id)
            ->where('package_id', $package->id)
            ->where('status', 'approved')
            ->exists();

        if ($approved) {
            return response()->json(['success' => true, 'access' => 'granted']);
        }

        // Cek apakah ada pending
        $pending = Payment::where('user_id', $user->id)
            ->where('package_id', $package->id)
            ->where('status', 'pending')
            ->first();

        if ($pending) {
            return response()->json([
                'success'    => true,
                'access'     => 'payment_pending',
                'payment_id' => $pending->id,
            ]);
        }

        return response()->json(['success' => true, 'access' => 'payment_required']);
    }

    // ── POST /api/payments ──────────────────────────────
    public function store(Request $request): JsonResponse
    {
        $request->validate([
            'package_id' => 'required|exists:packages,id',
            'method'     => 'required|in:bank_transfer,qr_code',
        ]);

        $user    = $request->user();
        $package = Package::findOrFail($request->package_id);

        // Paket gratis
        if ($package->is_free || $package->price == 0) {
            return response()->json([
                'success' => false,
                'message' => 'Paket ini gratis, tidak perlu pembayaran',
            ], 422);
        }

        // Cek sudah approved
        $approved = Payment::where('user_id', $user->id)
            ->where('package_id', $package->id)
            ->where('status', 'approved')
            ->exists();

        if ($approved) {
            return response()->json([
                'success' => false,
                'message' => 'Anda sudah memiliki akses ke paket ini',
            ], 422);
        }

        // Cek pending
        $existing = Payment::where('user_id', $user->id)
            ->where('package_id', $package->id)
            ->where('status', 'pending')
            ->first();

        if ($existing) {
            return response()->json([
                'success' => true,
                'message' => 'Pembayaran pending sudah ada',
                'data'    => $this->formatPayment($existing, $package, $request->method),
            ]);
        }

        // Buat payment baru
        $bankInfo = $request->method === 'bank_transfer'
            ? "BCA • 1234567890\na.n. MIPI English Learning"
            : null;

        $payment = Payment::create([
            'user_id'           => $user->id,
            'package_id'        => $package->id,
            'menu_name'         => $package->display_name,
            'amount'            => $package->price,
            'method'            => $request->method,
            'status'            => 'pending',
            'bank_account_info' => $bankInfo,
            'qr_code_url'       => null,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Pembayaran berhasil dibuat. Silakan lakukan pembayaran.',
            'data'    => $this->formatPayment($payment, $package, $request->method),
        ], 201);
    }

    // ── POST /api/payments/{id}/upload-proof ────────────
    public function uploadProof(Request $request, int $id): JsonResponse
    {
        $request->validate([
            'proof' => 'required|file|mimes:jpg,jpeg,png,pdf|max:5120',
        ]);

        $user    = $request->user();
        $payment = Payment::where('id', $id)->where('user_id', $user->id)->first();

        if (!$payment) {
            return response()->json(['success' => false, 'message' => 'Payment tidak ditemukan'], 404);
        }

        if ($payment->status !== 'pending') {
            return response()->json(['success' => false, 'message' => 'Pembayaran ini sudah diproses'], 422);
        }

        $path = $request->file('proof')->store('proofs', 'public');

        $payment->update(['proof' => $path]);

        return response()->json([
            'success' => true,
            'message' => 'Bukti pembayaran berhasil diupload. Menunggu persetujuan admin.',
            'data'    => [
                'payment_id' => $payment->id,
                'proof_url'  => asset('storage/' . $path),
                'status'     => $payment->status,
            ],
        ]);
    }

    // ── GET /api/payments/{id}/status ───────────────────
    public function status(Request $request, int $id): JsonResponse
    {
        $user    = $request->user();
        $payment = Payment::where('id', $id)->where('user_id', $user->id)->first();

        if (!$payment) {
            return response()->json(['success' => false, 'message' => 'Payment tidak ditemukan'], 404);
        }

        return response()->json([
            'success' => true,
            'data'    => $this->formatPaymentDetail($payment),
        ]);
    }

    // ── GET /api/my-payments ─────────────────────────────
    public function myPayments(Request $request): JsonResponse
    {
        $payments = Payment::where('user_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data'    => $payments->map(fn($p) => $this->formatPaymentDetail($p)),
        ]);
    }

    // ── Helper: format untuk response list/detail ────────
    private function formatPaymentDetail(Payment $p): array
    {
        return [
            'id'                => $p->id,
            'package_id'        => $p->package_id,
            'menu_name'         => $p->menu_name,
            'amount'            => (float) $p->amount,
            'method'            => $p->method,
            'status'            => $p->status,
            'proof_url'         => $p->proof ? asset('storage/' . $p->proof) : null,
            'bank_account_info' => $p->bank_account_info,
            'qr_code_url'       => $p->qr_code_url,
            'reject_reason'     => $p->reject_reason,
            'approved_at'       => $p->approved_at?->format('Y-m-d H:i:s'),
            'created_at'        => $p->created_at->format('Y-m-d H:i:s'),
        ];
    }

    // ── Helper: format untuk response setelah create ─────
    private function formatPayment(Payment $payment, Package $package, string $method): array
    {
        return [
            'payment_id'        => $payment->id,
            'package_id'        => $package->id,
            'menu_name'         => $payment->menu_name ?? $package->display_name,
            'amount'            => (float) ($payment->amount ?? $package->price),
            'method'            => $method,
            'status'            => $payment->status,
            'bank_account_info' => $payment->bank_account_info,
            'qr_code_url'       => $payment->qr_code_url,
        ];
    }
}
