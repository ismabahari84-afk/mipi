<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Payment;
use Illuminate\Http\Request;

class AdminPaymentController extends Controller
{
    // Daftar semua pembayaran
    public function index(Request $request)
    {
        $filter = $request->get('status', 'all');

        $query = Payment::with('user', 'package')->latest();

        if ($filter !== 'all') {
            $query->where('status', $filter);
        }

        $payments      = $query->paginate(20);
        $totalPending  = Payment::where('status', 'pending')->count();
        $totalApproved = Payment::where('status', 'approved')->count();
        $totalRejected = Payment::where('status', 'rejected')->count();

        return view('admin.payments.index', compact(
            'payments', 'filter', 'totalPending', 'totalApproved', 'totalRejected'
        ));
    }

    // Detail pembayaran
    public function show(int $id)
    {
        $payment = Payment::with('user', 'package')->findOrFail($id);
        return view('admin.payments.show', compact('payment'));
    }

    // Setujui pembayaran
    public function approve(int $id)
    {
        $payment = Payment::findOrFail($id);
        $payment->update([
            'status'        => 'approved',
            'reject_reason' => null,
            'approved_at'   => now(),
        ]);

        return redirect()->route('admin.payments.show', $id)
            ->with('success', 'Pembayaran #' . $id . ' berhasil disetujui.');
    }

    // Tolak pembayaran
    public function reject(Request $request, int $id)
    {
        $request->validate([
            'reject_reason' => 'required|string|max:500',
        ]);

        $payment = Payment::findOrFail($id);
        $payment->update([
            'status'        => 'rejected',
            'reject_reason' => $request->reject_reason,
            'approved_at'   => null,
        ]);

        return redirect()->route('admin.payments.show', $id)
            ->with('success', 'Pembayaran #' . $id . ' berhasil ditolak.');
    }
}
