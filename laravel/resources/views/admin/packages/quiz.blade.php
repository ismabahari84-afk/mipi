@extends('layouts.admin')
@section('title', 'Quiz — ' . $package->display_name)
@section('page-title', 'Kelola Quiz')

@section('content')
<div class="mb-5 flex items-center gap-3">
    <a href="{{ route('admin.packages.index') }}" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
        ← Kembali ke Daftar Paket
    </a>
    <span class="text-gray-300">/</span>
    <span class="text-sm text-gray-500">{{ $package->display_name }}</span>
</div>

{{-- PACKAGE INFO --}}
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 mb-6 flex items-center gap-4">
    @if($package->thumbnail)
        <img src="{{ asset('storage/' . $package->thumbnail) }}"
             class="w-16 h-16 object-cover rounded-xl border border-gray-200">
    @else
        <div class="w-16 h-16 bg-gray-100 rounded-xl flex items-center justify-center text-3xl">📦</div>
    @endif
    <div>
        <h2 class="text-lg font-bold text-gray-800">{{ $package->display_name }}</h2>
        <p class="text-sm text-gray-500">{{ $package->description ?? 'Tidak ada deskripsi' }}</p>
        <div class="flex gap-2 mt-1">
            @if($package->kategori)
                <span class="bg-blue-100 text-blue-700 text-xs font-semibold px-2 py-0.5 rounded-full">
                    {{ $package->kategori }}
                </span>
            @endif
            @if($package->is_free)
                <span class="bg-green-100 text-green-700 text-xs font-semibold px-2 py-0.5 rounded-full">Gratis</span>
            @else
                <span class="bg-orange-100 text-orange-700 text-xs font-semibold px-2 py-0.5 rounded-full">
                    Rp {{ number_format($package->price, 0, ',', '.') }}
                </span>
            @endif
        </div>
    </div>
</div>

{{-- INFO --}}
<div class="bg-yellow-50 border border-yellow-200 rounded-2xl p-6 text-center">
    <p class="text-4xl mb-3">🚧</p>
    <p class="text-yellow-800 font-semibold text-base">Fitur Quiz Belum Tersedia</p>
    <p class="text-yellow-600 text-sm mt-1">Fitur quiz untuk paket ini akan diimplementasikan lebih lanjut.</p>
    <a href="{{ route('admin.packages.index') }}"
       class="inline-block mt-4 bg-yellow-500 hover:bg-yellow-600 text-white text-sm font-semibold px-5 py-2 rounded-xl transition">
        ← Kembali ke Daftar
    </a>
</div>

@endsection
