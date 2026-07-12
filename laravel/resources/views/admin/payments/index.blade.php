@extends('layouts.admin')
@section('title', 'Manajemen Pembayaran')
@section('page-title', 'Manajemen Pembayaran')

@section('content')

@if(session('success'))
    <div class="mb-5 bg-green-50 border border-green-200 text-green-700 rounded-xl px-5 py-3 text-sm font-medium">
        ✅ {{ session('success') }}
    </div>
@endif

{{-- STATS --}}
<div class="grid grid-cols-3 gap-4 mb-6">
    <div class="bg-white rounded-2xl border border-gray-100 shadow-sm p-4 flex items-center gap-3">
        <div class="w-10 h-10 bg-yellow-100 rounded-xl flex items-center justify-center text-lg flex-shrink-0">⏳</div>
        <div>
            <p class="text-xl font-bold text-gray-800">{{ $totalPending }}</p>
            <p class="text-xs text-gray-400">Pending</p>
        </div>
    </div>
    <div class="bg-white rounded-2xl border border-gray-100 shadow-sm p-4 flex items-center gap-3">
        <div class="w-10 h-10 bg-green-100 rounded-xl flex items-center justify-center text-lg flex-shrink-0">✅</div>
        <div>
            <p class="text-xl font-bold text-gray-800">{{ $totalApproved }}</p>
            <p class="text-xs text-gray-400">Disetujui</p>
        </div>
    </div>
    <div class="bg-white rounded-2xl border border-gray-100 shadow-sm p-4 flex items-center gap-3">
        <div class="w-10 h-10 bg-red-100 rounded-xl flex items-center justify-center text-lg flex-shrink-0">❌</div>
        <div>
            <p class="text-xl font-bold text-gray-800">{{ $totalRejected }}</p>
            <p class="text-xs text-gray-400">Ditolak</p>
        </div>
    </div>
</div>

{{-- TABLE --}}
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="px-6 py-4 border-b border-gray-100">
        <h5 class="text-base font-bold text-gray-800 mb-3">💳 Daftar Pembayaran</h5>

        {{-- FILTER TABS --}}
        <div class="flex gap-2 flex-wrap">
            @foreach(['all' => 'Semua', 'pending' => 'Pending', 'approved' => 'Disetujui', 'rejected' => 'Ditolak'] as $val => $label)
            <a href="{{ route('admin.payments.index') }}?status={{ $val }}"
               class="px-4 py-1.5 rounded-lg text-sm font-semibold transition
                      {{ $filter === $val ? 'bg-blue-600 text-white' : 'bg-gray-100 text-gray-600 hover:bg-gray-200' }}">
                {{ $label }}
                @if($val === 'pending' && $totalPending > 0)
                    <span class="ml-1 bg-yellow-400 text-white text-xs px-1.5 py-0.5 rounded-full">{{ $totalPending }}</span>
                @endif
            </a>
            @endforeach
        </div>
    </div>

    @if($payments->isEmpty())
        <div class="text-center py-16">
            <p class="text-4xl mb-3">📭</p>
            <p class="text-gray-400">Tidak ada data pembayaran.</p>
        </div>
    @else
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">ID</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Pengguna</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Menu</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Jumlah</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Metode</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Status</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Tanggal</th>
                        <th class="px-5 py-3 text-center text-xs font-semibold text-gray-500 uppercase">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-50">
                    @foreach($payments as $p)
                    <tr class="hover:bg-gray-50 transition">
                        <td class="px-5 py-4 text-gray-400 font-mono text-xs">#{{ $p->id }}</td>
                        <td class="px-5 py-4">
                            <div>
                                <p class="font-semibold text-gray-800">{{ $p->user?->name ?? '—' }}</p>
                                <p class="text-xs text-gray-400">{{ $p->user?->email ?? '' }}</p>
                            </div>
                        </td>
                        <td class="px-5 py-4 text-gray-700">{{ $p->menu_name ?? '—' }}</td>
                        <td class="px-5 py-4 font-semibold text-gray-800">
                            Rp {{ number_format($p->amount, 0, ',', '.') }}
                        </td>
                        <td class="px-5 py-4 text-gray-500 text-xs">{{ $p->method }}</td>
                        <td class="px-5 py-4">
                            @if($p->status === 'pending')
                                <span class="bg-yellow-100 text-yellow-700 text-xs font-semibold px-2.5 py-1 rounded-full">⏳ Pending</span>
                            @elseif($p->status === 'approved')
                                <span class="bg-green-100 text-green-700 text-xs font-semibold px-2.5 py-1 rounded-full">✅ Disetujui</span>
                            @else
                                <span class="bg-red-100 text-red-700 text-xs font-semibold px-2.5 py-1 rounded-full">❌ Ditolak</span>
                            @endif
                        </td>
                        <td class="px-5 py-4 text-gray-400 text-xs">
                            {{ $p->created_at->format('d M Y') }}
                        </td>
                        <td class="px-5 py-4 text-center">
                            <a href="{{ route('admin.payments.show', $p->id) }}"
                               class="bg-blue-100 text-blue-700 hover:bg-blue-200 text-xs font-semibold px-3 py-1.5 rounded-lg transition">
                                Detail
                            </a>
                        </td>
                    </tr>
                    @endforeach
                </tbody>
            </table>
        </div>

        {{-- PAGINATION --}}
        @if($payments->hasPages())
        <div class="px-6 py-4 border-t border-gray-100">
            {{ $payments->appends(['status' => $filter])->links() }}
        </div>
        @endif
    @endif
</div>

@endsection
