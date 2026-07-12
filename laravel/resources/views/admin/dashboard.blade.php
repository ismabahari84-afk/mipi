@extends('layouts.admin')

@section('title', 'Dashboard')
@section('page-title', 'Dashboard')

@section('content')

@php
$icons = [
    'Speaking'       => '🗣️',
    'Listening'      => '🎧',
    'Reading'        => '📖',
    'Vocabulary'     => '📚',
    'Grammar'        => '📝',
    'Quiz'           => '❓',
    'Daily Practice' => '📅',
];
@endphp

{{-- STATS UTAMA --}}
<div class="grid grid-cols-2 lg:grid-cols-4 gap-5 mb-8">
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 flex items-center gap-4">
        <div class="w-12 h-12 bg-red-100 rounded-xl flex items-center justify-center text-2xl flex-shrink-0">📚</div>
        <div>
            <p class="text-2xl font-bold text-gray-800">{{ $totalMateri }}</p>
            <p class="text-xs text-gray-400 mt-0.5">Total Materi</p>
        </div>
    </div>
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 flex items-center gap-4">
        <div class="w-12 h-12 bg-blue-100 rounded-xl flex items-center justify-center text-2xl flex-shrink-0">📦</div>
        <div>
            <p class="text-2xl font-bold text-gray-800">{{ $totalPackages }}</p>
            <p class="text-xs text-gray-400 mt-0.5">Total Packages</p>
        </div>
    </div>
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 flex items-center gap-4">
        <div class="w-12 h-12 bg-purple-100 rounded-xl flex items-center justify-center text-2xl flex-shrink-0">👥</div>
        <div>
            <p class="text-2xl font-bold text-gray-800">{{ $totalUsers }}</p>
            <p class="text-xs text-gray-400 mt-0.5">Total Pengguna</p>
        </div>
    </div>
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 flex items-center gap-4">
        <div class="w-12 h-12 bg-green-100 rounded-xl flex items-center justify-center text-2xl flex-shrink-0">📄</div>
        <div>
            <p class="text-2xl font-bold text-gray-800">{{ $totalPdf }}</p>
            <p class="text-xs text-gray-400 mt-0.5">Materi dengan PDF</p>
        </div>
    </div>
</div>

{{-- QUICK ACTIONS --}}
<div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-8">
    <a href="{{ route('admin.learning.create') }}"
       class="bg-gradient-to-r from-red-500 to-red-600 hover:from-red-600 hover:to-red-700 text-white rounded-2xl p-5 flex items-center gap-4 transition shadow-sm">
        <span class="text-3xl">📤</span>
        <div>
            <p class="font-bold text-sm">Upload Materi</p>
            <p class="text-xs text-red-100">Tambah video & PDF baru</p>
        </div>
    </a>
    <a href="{{ route('admin.packages.create') }}"
       class="bg-gradient-to-r from-blue-500 to-blue-600 hover:from-blue-600 hover:to-blue-700 text-white rounded-2xl p-5 flex items-center gap-4 transition shadow-sm">
        <span class="text-3xl">➕</span>
        <div>
            <p class="font-bold text-sm">Tambah Package</p>
            <p class="text-xs text-blue-100">Buat paket belajar baru</p>
        </div>
    </a>
    <a href="{{ route('admin.sertifikasi.create') }}"
       class="bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 text-white rounded-2xl p-5 flex items-center gap-4 transition shadow-sm">
        <span class="text-3xl">🏆</span>
        <div>
            <p class="font-bold text-sm">Tambah Sertifikasi</p>
            <p class="text-xs text-green-100">Tambah data sertifikasi</p>
        </div>
    </a>
</div>

{{-- PAYMENT PENDING ALERT --}}
@if($totalPending > 0)
<div class="mb-8 bg-yellow-50 border border-yellow-200 rounded-2xl px-6 py-4 flex items-center justify-between">
    <div class="flex items-center gap-3">
        <span class="text-2xl">⚠️</span>
        <div>
            <p class="font-bold text-yellow-800 text-sm">{{ $totalPending }} Pembayaran Menunggu Konfirmasi</p>
            <p class="text-xs text-yellow-600">Segera tinjau dan konfirmasi pembayaran dari pengguna</p>
        </div>
    </div>
    <a href="{{ route('admin.payments.index') }}?status=pending"
       class="bg-yellow-500 hover:bg-yellow-600 text-white text-xs font-semibold px-4 py-2 rounded-xl transition whitespace-nowrap">
        Lihat Sekarang →
    </a>
</div>
@endif

{{-- STATS PER KATEGORI --}}
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden mb-8">
    <div class="px-6 py-4 border-b border-gray-100 flex items-center justify-between">
        <h5 class="text-base font-bold text-gray-800">📊 Materi per Kategori</h5>
        <a href="{{ route('admin.learning.index') }}"
           class="text-xs text-gray-400 hover:text-gray-600 font-medium">Lihat Semua →</a>
    </div>
    <div class="p-6">
        <div class="grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-7 gap-3">
            @foreach($statsByKategori as $kat => $jumlah)
            <a href="{{ route('admin.learning.index') }}?kategori={{ urlencode($kat) }}"
               class="block bg-gray-50 hover:bg-red-50 border-2 border-gray-100 hover:border-red-200 rounded-xl p-3 text-center transition">
                <div class="text-2xl mb-1">{{ $icons[$kat] ?? '📌' }}</div>
                <div class="text-lg font-bold text-gray-800">{{ $jumlah }}</div>
                <div class="text-xs text-gray-500 mt-0.5 leading-tight">{{ $kat }}</div>
            </a>
            @endforeach
        </div>
    </div>
</div>

{{-- MATERI TERBARU --}}
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="px-6 py-4 border-b border-gray-100 flex items-center justify-between">
        <h5 class="text-base font-bold text-gray-800">🕐 Materi Terbaru</h5>
        <a href="{{ route('admin.learning.index') }}"
           class="bg-gray-100 hover:bg-gray-200 text-gray-600 text-xs font-semibold px-4 py-2 rounded-lg transition">
            Lihat Semua
        </a>
    </div>
    <div class="p-6">
        @if($latestMateri->isEmpty())
            <div class="text-center py-12">
                <p class="text-4xl mb-3">📭</p>
                <p class="text-gray-400 mb-4">Belum ada materi. Upload sekarang!</p>
                <a href="{{ route('admin.learning.create') }}"
                   class="bg-red-500 text-white text-sm font-semibold px-5 py-2 rounded-xl hover:bg-red-600 transition">
                    Upload Materi
                </a>
            </div>
        @else
            <div class="overflow-x-auto">
                <table class="w-full text-sm">
                    <thead>
                        <tr class="bg-gray-50 rounded-xl">
                            <th class="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase">#</th>
                            <th class="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Judul</th>
                            <th class="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Kategori</th>
                            <th class="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase">PDF</th>
                            <th class="px-4 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Tanggal</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-50">
                        @foreach($latestMateri as $item)
                        <tr class="hover:bg-gray-50 transition">
                            <td class="px-4 py-3 text-gray-400 text-xs">{{ $item->id }}</td>
                            <td class="px-4 py-3 font-semibold text-gray-800">{{ $item->title }}</td>
                            <td class="px-4 py-3">
                                <span class="bg-red-100 text-red-700 text-xs font-semibold px-2.5 py-1 rounded-full">
                                    {{ $icons[$item->kategori] ?? '📌' }} {{ $item->kategori }}
                                </span>
                            </td>
                            <td class="px-4 py-3">
                                @if($item->pdf)
                                    <a href="{{ asset('storage/' . $item->pdf) }}" target="_blank"
                                       class="text-red-500 hover:text-red-700 font-semibold text-xs">📄 Buka</a>
                                @else
                                    <span class="text-gray-300 text-xs">—</span>
                                @endif
                            </td>
                            <td class="px-4 py-3 text-gray-400 text-xs">
                                {{ $item->created_at->format('d M Y') }}
                            </td>
                        </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @endif
    </div>
</div>

@endsection
