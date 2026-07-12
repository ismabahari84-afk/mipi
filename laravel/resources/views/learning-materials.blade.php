@extends('layouts.admin')

@section('title', 'Learning Material')
@section('page-title', 'Learning Material')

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
$colorClasses = [
    'Speaking'       => ['bg' => 'bg-red-100',    'text' => 'text-red-700',    'border' => 'border-red-300'],
    'Listening'      => ['bg' => 'bg-blue-100',   'text' => 'text-blue-700',   'border' => 'border-blue-300'],
    'Reading'        => ['bg' => 'bg-green-100',  'text' => 'text-green-700',  'border' => 'border-green-300'],
    'Vocabulary'     => ['bg' => 'bg-purple-100', 'text' => 'text-purple-700', 'border' => 'border-purple-300'],
    'Grammar'        => ['bg' => 'bg-yellow-100', 'text' => 'text-yellow-700', 'border' => 'border-yellow-300'],
    'Quiz'           => ['bg' => 'bg-teal-100',   'text' => 'text-teal-700',   'border' => 'border-teal-300'],
    'Daily Practice' => ['bg' => 'bg-orange-100', 'text' => 'text-orange-700', 'border' => 'border-orange-300'],
];
@endphp

{{-- FILTER + UPLOAD BUTTON --}}
<div class="flex items-center gap-2 flex-wrap mb-6">
    <a href="{{ route('admin.learning.index') }}"
       class="px-4 py-2 rounded-xl text-sm font-semibold transition
              {{ $aktif === 'Semua' ? 'bg-gray-800 text-white' : 'bg-white text-gray-600 border border-gray-200 hover:bg-gray-50' }}">
        📋 Semua
    </a>
    @foreach($kategoriList as $kat)
    @php $cc = $colorClasses[$kat] ?? ['bg'=>'bg-gray-100','text'=>'text-gray-700','border'=>'border-gray-300']; @endphp
    <a href="{{ route('admin.learning.index') }}?kategori={{ urlencode($kat) }}"
       class="px-4 py-2 rounded-xl text-sm font-semibold transition border
              {{ $aktif === $kat
                  ? $cc['bg'] . ' ' . $cc['text'] . ' ' . $cc['border']
                  : 'bg-white text-gray-500 border-gray-200 hover:bg-gray-50' }}">
        {{ $icons[$kat] }} {{ $kat }}
    </a>
    @endforeach

    <a href="{{ route('admin.learning.create') }}"
       class="ml-auto bg-red-500 hover:bg-red-600 text-white font-semibold text-sm px-5 py-2 rounded-xl transition">
        ➕ Upload Materi
    </a>
</div>

{{-- DAFTAR MATERI --}}
<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="px-6 py-4 border-b border-gray-100">
        <h5 class="text-base font-bold text-gray-800">
            @if($aktif === 'Semua')
                📚 Semua Materi ({{ $materials->count() }})
            @else
                {{ $icons[$aktif] ?? '📌' }} {{ $aktif }} ({{ $materials->count() }})
            @endif
        </h5>
    </div>

    <div class="p-6">
        @if($materials->isEmpty())
            <div class="text-center py-16">
                <p class="text-5xl mb-4">📭</p>
                <p class="text-gray-400 mb-4">Belum ada materi untuk kategori ini.</p>
                <a href="{{ route('admin.learning.create') }}"
                   class="bg-red-500 text-white text-sm font-semibold px-5 py-2 rounded-xl hover:bg-red-600 transition">
                    Upload Sekarang
                </a>
            </div>
        @else
            <div class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
                @foreach($materials as $item)
                @php $cc = $colorClasses[$item->kategori] ?? ['bg'=>'bg-gray-100','text'=>'text-gray-700','border'=>'border-gray-300']; @endphp
                <div class="bg-white border border-gray-100 rounded-2xl overflow-hidden shadow-sm hover:shadow-md transition">
                    <video controls preload="metadata" class="w-full h-48 object-cover bg-black">
                        <source src="{{ asset('storage/' . $item->video) }}" type="video/mp4">
                        Browser tidak mendukung video.
                    </video>
                    <div class="p-4">
                        <span class="inline-block text-xs font-semibold px-2.5 py-1 rounded-full mb-2 {{ $cc['bg'] }} {{ $cc['text'] }}">
                            {{ $icons[$item->kategori] ?? '📌' }} {{ $item->kategori }}
                        </span>
                        <h3 class="font-bold text-gray-800 text-sm mb-1">{{ $item->title }}</h3>
                        @if($item->description)
                            <p class="text-xs text-gray-500 leading-relaxed">{{ Str::limit($item->description, 80) }}</p>
                        @endif
                    </div>
                    <div class="px-4 py-3 border-t border-gray-50 flex items-center justify-between">
                        <span class="text-xs text-gray-400">📅 {{ $item->created_at->format('d M Y') }}</span>
                        @if($item->pdf)
                            <a href="{{ asset('storage/' . $item->pdf) }}" target="_blank"
                               class="text-xs font-semibold text-red-500 hover:text-red-700 transition">
                                📄 Lihat PDF
                            </a>
                        @else
                            <span class="text-xs text-gray-300">Tidak ada PDF</span>
                        @endif
                    </div>
                </div>
                @endforeach
            </div>
        @endif
    </div>
</div>

@endsection
