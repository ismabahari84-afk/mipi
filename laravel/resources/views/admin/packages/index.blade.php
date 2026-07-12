@extends('layouts.admin')
@section('title', 'Paket E-Learning')
@section('page-title', 'Menu E-Learning — Packages')

@section('content')

@if(session('success'))
    <div class="mb-5 bg-green-50 border border-green-200 text-green-700 rounded-xl px-5 py-3 text-sm font-medium">
        ✅ {{ session('success') }}
    </div>
@endif

<div class="mb-6 flex items-center justify-between">
    <h2 class="text-xl font-bold text-gray-800">📦 Daftar Paket ({{ $packages->count() }})</h2>
    <a href="{{ route('admin.packages.create') }}"
        class="bg-green-600 hover:bg-green-700 text-white font-semibold py-2 px-5 rounded-xl transition text-sm">
        ➕ Tambah Paket
    </a>
</div>

<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    @if($packages->isEmpty())
        <div class="text-center py-20">
            <p class="text-5xl mb-4">📭</p>
            <p class="text-gray-400 mb-4">Belum ada paket.</p>
            <a href="{{ route('admin.packages.create') }}"
               class="bg-green-600 text-white text-sm font-semibold px-5 py-2 rounded-xl hover:bg-green-700 transition">
                Tambah Sekarang
            </a>
        </div>
    @else
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead class="bg-gray-50 border-b border-gray-100">
                    <tr>
                        <th class="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Paket</th>
                        <th class="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Kategori</th>
                        <th class="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Harga</th>
                        <th class="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Tipe</th>
                        <th class="px-6 py-3 text-left text-xs font-semibold text-gray-500 uppercase tracking-wider">Jumlah Halaman</th>
                        <th class="px-6 py-3 text-center text-xs font-semibold text-gray-500 uppercase tracking-wider">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-50">
                    @foreach($packages as $package)
                    <tr class="hover:bg-gray-50 transition">
                        <td class="px-6 py-4">
                            <div class="flex items-center gap-3">
                                @if($package->thumbnail)
                                    <img src="{{ asset('storage/' . $package->thumbnail) }}"
                                         class="w-12 h-12 rounded-xl object-cover border border-gray-200">
                                @else
                                    <div class="w-12 h-12 rounded-xl bg-gray-100 flex items-center justify-center text-xl">📦</div>
                                @endif
                                <div>
                                    <p class="font-semibold text-gray-800 text-sm">{{ $package->display_name }}</p>
                                    <p class="text-xs text-gray-400">{{ $package->name }}</p>
                                    @if($package->description)
                                        <p class="text-xs text-gray-500 mt-0.5">{{ Str::limit($package->description, 50) }}</p>
                                    @endif
                                </div>
                            </div>
                        </td>
                        <td class="px-6 py-4">
                            @if($package->kategori)
                                <span class="bg-blue-100 text-blue-700 text-xs font-semibold px-2.5 py-1 rounded-full">
                                    {{ $package->kategori }}
                                </span>
                            @else
                                <span class="text-gray-300 text-xs">—</span>
                            @endif
                        </td>
                        <td class="px-6 py-4 text-sm font-semibold text-gray-800">
                            @if($package->is_free)
                                <span class="text-green-600">Gratis</span>
                            @else
                                Rp {{ number_format($package->price, 0, ',', '.') }}
                            @endif
                        </td>
                        <td class="px-6 py-4">
                            @if($package->is_free)
                                <span class="bg-green-100 text-green-700 text-xs font-semibold px-2.5 py-1 rounded-full">🆓 Gratis</span>
                            @else
                                <span class="bg-orange-100 text-orange-700 text-xs font-semibold px-2.5 py-1 rounded-full">💰 Berbayar</span>
                            @endif
                        </td>
                        <td class="px-6 py-4 text-sm text-gray-500 text-center">
                            {{ $package->sort_order ?? '—' }}
                        </td>
                        <td class="px-6 py-4">
                            <div class="flex items-center justify-center gap-2">
                                <a href="{{ route('admin.packages.quiz', $package->id) }}"
                                   class="bg-purple-100 text-purple-700 hover:bg-purple-200 text-xs font-semibold px-3 py-1.5 rounded-lg transition">
                                    ❓ Quiz
                                </a>
                                <a href="{{ route('admin.packages.edit', $package->id) }}"
                                   class="bg-blue-100 text-blue-700 hover:bg-blue-200 text-xs font-semibold px-3 py-1.5 rounded-lg transition">
                                    ✏️ Edit
                                </a>
                                <form method="POST" action="{{ route('admin.packages.destroy', $package->id) }}" class="inline"
                                      onsubmit="return confirm('Yakin hapus paket {{ $package->display_name }}?')">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit"
                                        class="bg-red-100 text-red-600 hover:bg-red-200 text-xs font-semibold px-3 py-1.5 rounded-lg transition">
                                        🗑️ Hapus
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @endif
</div>
@endsection
