@extends('layouts.admin')

@section('title', 'Data Sertifikasi')
@section('page-title', 'Data Sertifikasi')

@section('content')

@if(session('success'))
    <div class="mb-5 bg-green-50 border border-green-200 text-green-700 rounded-xl px-5 py-3 text-sm font-medium">
        ✅ {{ session('success') }}
    </div>
@endif

<div class="mb-6 flex items-center justify-between">
    <h2 class="text-xl font-bold text-gray-800">🏆 Daftar Sertifikasi ({{ $sertifikasi->count() }})</h2>
    <a href="{{ route('admin.sertifikasi.create') }}"
       class="bg-green-600 hover:bg-green-700 text-white font-semibold text-sm px-5 py-2 rounded-xl transition">
        ➕ Tambah Sertifikasi
    </a>
</div>

<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    @if($sertifikasi->isEmpty())
        <div class="text-center py-16">
            <p class="text-4xl mb-3">📭</p>
            <p class="text-gray-400 mb-4">Belum ada data sertifikasi.</p>
            <a href="{{ route('admin.sertifikasi.create') }}"
               class="bg-green-600 text-white text-sm font-semibold px-5 py-2 rounded-xl hover:bg-green-700 transition">
                Tambah Sekarang
            </a>
        </div>
    @else
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">#</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Foto</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Nama</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Jenis Kelamin</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Nomor Sertifikasi</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Tanggal</th>
                        <th class="px-5 py-3 text-center text-xs font-semibold text-gray-500 uppercase">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-50">
                    @foreach($sertifikasi as $item)
                    <tr class="hover:bg-gray-50 transition">
                        <td class="px-5 py-4 text-gray-400 text-xs">{{ $item->id }}</td>
                        <td class="px-5 py-4">
                            <img src="{{ asset('storage/' . $item->foto) }}"
                                 alt="{{ $item->nama }}"
                                 class="w-12 h-12 object-cover rounded-xl border border-gray-200">
                        </td>
                        <td class="px-5 py-4 font-semibold text-gray-800">{{ $item->nama }}</td>
                        <td class="px-5 py-4">
                            @if($item->jenis_kelamin === 'Laki-laki')
                                <span class="bg-blue-100 text-blue-700 text-xs font-semibold px-2.5 py-1 rounded-full">👨 Laki-laki</span>
                            @else
                                <span class="bg-pink-100 text-pink-700 text-xs font-semibold px-2.5 py-1 rounded-full">👩 Perempuan</span>
                            @endif
                        </td>
                        <td class="px-5 py-4 font-mono text-xs text-gray-700">{{ $item->nomor_sertifikasi }}</td>
                        <td class="px-5 py-4 text-gray-400 text-xs">{{ $item->created_at->format('d M Y') }}</td>
                        <td class="px-5 py-4 text-center">
                            <form method="POST" action="{{ route('admin.sertifikasi.destroy', $item->id) }}"
                                  onsubmit="return confirm('Yakin hapus data ini?')">
                                @csrf
                                @method('DELETE')
                                <button type="submit"
                                    class="bg-red-100 text-red-600 hover:bg-red-200 text-xs font-semibold px-3 py-1.5 rounded-lg transition">
                                    🗑️ Hapus
                                </button>
                            </form>
                        </td>
                    </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @endif
</div>

@endsection
