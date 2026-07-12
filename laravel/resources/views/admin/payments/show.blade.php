@extends('layouts.admin')
@section('title', 'Detail Pembayaran #' . $payment->id)
@section('page-title', 'Detail Pembayaran')

@section('content')

<div class="mb-5">
    <a href="{{ route('admin.payments.index') }}" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
        ← Kembali ke daftar
    </a>
</div>

@if(session('success'))
    <div class="mb-5 bg-green-50 border border-green-200 text-green-700 rounded-xl px-5 py-3 text-sm font-medium">
        ✅ {{ session('success') }}
    </div>
@endif

<div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">

    {{-- INFO PEMBAYARAN --}}
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
        <h3 class="text-base font-bold text-gray-800 mb-5">💳 Informasi Pembayaran #{{ $payment->id }}</h3>

        <div class="space-y-0 text-sm divide-y divide-gray-50">
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Pengguna</span>
                <span class="font-semibold text-gray-800">{{ $payment->user?->name ?? '—' }}</span>
            </div>
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Email</span>
                <span class="font-semibold text-gray-800">{{ $payment->user?->email ?? '—' }}</span>
            </div>
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Menu / Paket</span>
                <span class="font-semibold text-gray-800">{{ $payment->menu_name ?? '—' }}</span>
            </div>
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Jumlah</span>
                <span class="font-bold text-gray-800 text-base">Rp {{ number_format($payment->amount, 0, ',', '.') }}</span>
            </div>
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Metode Pembayaran</span>
                <span class="font-semibold text-gray-800">
                    @if($payment->method === 'bank_transfer')
                        🏦 Transfer Bank
                    @else
                        📱 QRIS
                    @endif
                </span>
            </div>
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Status</span>
                <span>
                    @if($payment->status === 'pending')
                        <span class="bg-yellow-100 text-yellow-700 text-xs font-semibold px-2.5 py-1 rounded-full">⏳ Pending</span>
                    @elseif($payment->status === 'approved')
                        <span class="bg-green-100 text-green-700 text-xs font-semibold px-2.5 py-1 rounded-full">✅ Disetujui</span>
                    @else
                        <span class="bg-red-100 text-red-700 text-xs font-semibold px-2.5 py-1 rounded-full">❌ Ditolak</span>
                    @endif
                </span>
            </div>
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Tanggal Buat</span>
                <span class="font-semibold text-gray-800">{{ $payment->created_at->format('d M Y H:i') }}</span>
            </div>
            @if($payment->approved_at)
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Tanggal Disetujui</span>
                <span class="font-semibold text-green-700">{{ $payment->approved_at->format('d M Y H:i') }}</span>
            </div>
            @endif
            @if($payment->bank_account_info)
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Info Rekening</span>
                <span class="font-semibold text-gray-800 text-right text-xs whitespace-pre-line">{{ $payment->bank_account_info }}</span>
            </div>
            @endif
            @if($payment->reject_reason)
            <div class="flex justify-between py-3">
                <span class="text-gray-500">Alasan Penolakan</span>
                <span class="font-semibold text-red-600 text-right max-w-xs">{{ $payment->reject_reason }}</span>
            </div>
            @endif
        </div>
    </div>

    {{-- BUKTI PEMBAYARAN --}}
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
        <h3 class="text-base font-bold text-gray-800 mb-5">🧾 Bukti Pembayaran</h3>

        @if($payment->proof)
            @php
                $ext      = strtolower(pathinfo($payment->proof, PATHINFO_EXTENSION));
                $isPdf    = $ext === 'pdf';
                $proofUrl = str_starts_with($payment->proof, 'http')
                    ? $payment->proof
                    : asset('storage/' . ltrim($payment->proof, '/'));
            @endphp

            @if($isPdf)
                <div class="border-2 border-dashed border-gray-200 rounded-xl p-10 text-center">
                    <div class="w-16 h-16 bg-red-500 rounded-xl flex items-center justify-center mx-auto mb-4">
                        <svg class="w-8 h-8 text-white" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8l-6-6z"/>
                        </svg>
                    </div>
                    <p class="text-sm text-gray-500 mb-4">Bukti dalam format PDF</p>
                    <a href="{{ $proofUrl }}" target="_blank"
                       class="bg-green-500 hover:bg-green-600 text-white font-semibold text-sm px-6 py-2.5 rounded-xl transition">
                        📄 Lihat PDF
                    </a>
                </div>
            @else
                <div class="rounded-xl overflow-hidden border border-gray-200 mb-3">
                    <img src="{{ $proofUrl }}" alt="Bukti Pembayaran"
                         class="w-full max-h-80 object-contain bg-gray-50 cursor-pointer"
                         onclick="window.open('{{ $proofUrl }}', '_blank')">
                </div>
                <div class="text-center">
                    <a href="{{ $proofUrl }}" target="_blank"
                       class="bg-blue-500 hover:bg-blue-600 text-white font-semibold text-sm px-5 py-2 rounded-xl transition">
                        🔍 Lihat Gambar Penuh
                    </a>
                </div>
            @endif
        @else
            <div class="border-2 border-dashed border-gray-200 rounded-xl p-14 text-center">
                <p class="text-5xl mb-3">📎</p>
                <p class="text-gray-400 text-sm">Belum ada bukti pembayaran diupload.</p>
                <p class="text-xs text-gray-300 mt-1">Pengguna belum mengupload bukti transfer.</p>
            </div>
        @endif
    </div>
</div>

{{-- TINDAKAN --}}
@if($payment->status === 'pending')
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
    <h3 class="text-base font-bold text-gray-800 mb-5">⚡ Tindakan</h3>

    <div class="flex items-start gap-4 flex-wrap">

        {{-- SETUJUI --}}
        <form method="POST" action="{{ route('admin.payments.approve', $payment->id) }}"
              onsubmit="return confirm('Setujui pembayaran #{{ $payment->id }} dari {{ $payment->user?->name }}?')">
            @csrf
            @method('PATCH')
            <button type="submit"
                class="bg-green-500 hover:bg-green-600 text-white font-semibold text-sm px-8 py-3 rounded-xl transition shadow-sm">
                ✅ Setujui Pembayaran
            </button>
        </form>

        {{-- TOLAK --}}
        <form method="POST" action="{{ route('admin.payments.reject', $payment->id) }}"
              class="flex items-center gap-2 flex-1 min-w-64"
              onsubmit="return confirm('Tolak pembayaran ini?')">
            @csrf
            @method('PATCH')
            <input type="text" name="reject_reason"
                   placeholder="Tulis alasan penolakan..."
                   class="flex-1 px-4 py-3 border border-gray-300 rounded-xl text-sm focus:ring-2 focus:ring-red-400 focus:border-red-400 outline-none"
                   required>
            <button type="submit"
                class="bg-red-500 hover:bg-red-600 text-white font-semibold text-sm px-6 py-3 rounded-xl transition whitespace-nowrap shadow-sm">
                ❌ Tolak
            </button>
        </form>
    </div>
</div>

@elseif($payment->status === 'approved')
<div class="bg-green-50 rounded-2xl border border-green-200 p-5 flex items-center gap-3">
    <span class="text-2xl">✅</span>
    <div>
        <p class="font-bold text-green-800 text-sm">Pembayaran Telah Disetujui</p>
        @if($payment->approved_at)
            <p class="text-xs text-green-600">Disetujui pada {{ $payment->approved_at->format('d M Y H:i') }}</p>
        @endif
    </div>
</div>

@else
<div class="bg-red-50 rounded-2xl border border-red-200 p-5 flex items-center gap-3">
    <span class="text-2xl">❌</span>
    <div>
        <p class="font-bold text-red-800 text-sm">Pembayaran Ditolak</p>
        @if($payment->reject_reason)
            <p class="text-xs text-red-600 mt-0.5">Alasan: {{ $payment->reject_reason }}</p>
        @endif
    </div>
</div>
@endif

@endsection
