@extends('layouts.admin')
@section('title', 'Data Pengguna')
@section('page-title', 'Data Pengguna')

@section('content')

@if(session('success'))
    <div class="mb-5 bg-green-50 border border-green-200 text-green-700 rounded-xl px-5 py-3 text-sm font-medium">
        ✅ {{ session('success') }}
    </div>
@endif

<div class="mb-6 flex items-center justify-between gap-4 flex-wrap">
    {{-- SEARCH --}}
    <form method="GET" action="{{ route('admin.users.index') }}" class="flex gap-2">
        <input type="text" name="search" value="{{ $search }}"
               placeholder="Cari nama atau email..."
               class="px-4 py-2 border border-gray-300 rounded-xl text-sm focus:ring-2 focus:ring-blue-400 outline-none w-64">
        <button type="submit"
            class="bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold text-sm px-4 py-2 rounded-xl transition">
            🔍 Cari
        </button>
        @if($search)
        <a href="{{ route('admin.users.index') }}"
           class="bg-gray-100 hover:bg-gray-200 text-gray-500 text-sm px-4 py-2 rounded-xl transition">
            ✕ Reset
        </a>
        @endif
    </form>

    <a href="{{ route('admin.users.create') }}"
       class="bg-blue-600 hover:bg-blue-700 text-white font-semibold text-sm px-5 py-2 rounded-xl transition">
        ➕ Tambah Pengguna
    </a>
</div>

<div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
    <div class="px-6 py-4 border-b border-gray-100">
        <h5 class="text-base font-bold text-gray-800">👥 Daftar Pengguna ({{ $users->count() }})</h5>
    </div>

    @if($users->isEmpty())
        <div class="text-center py-16">
            <p class="text-4xl mb-3">👤</p>
            <p class="text-gray-400 mb-4">
                @if($search) Tidak ada pengguna dengan kata kunci "{{ $search }}"
                @else Belum ada pengguna. @endif
            </p>
            <a href="{{ route('admin.users.create') }}"
               class="bg-blue-600 text-white text-sm font-semibold px-5 py-2 rounded-xl hover:bg-blue-700 transition">
                Tambah Pengguna
            </a>
        </div>
    @else
        <div class="overflow-x-auto">
            <table class="w-full text-sm">
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">#</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Nama</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Email</th>
                        <th class="px-5 py-3 text-left text-xs font-semibold text-gray-500 uppercase">Bergabung</th>
                        <th class="px-5 py-3 text-center text-xs font-semibold text-gray-500 uppercase">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-50">
                    @foreach($users as $user)
                    <tr class="hover:bg-gray-50 transition">
                        <td class="px-5 py-4 text-gray-400 text-xs">{{ $user->id }}</td>
                        <td class="px-5 py-4">
                            <div class="flex items-center gap-3">
                                <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center text-sm font-bold text-blue-600 flex-shrink-0">
                                    {{ strtoupper(substr($user->name, 0, 1)) }}
                                </div>
                                <span class="font-semibold text-gray-800">{{ $user->name }}</span>
                            </div>
                        </td>
                        <td class="px-5 py-4 text-gray-600">{{ $user->email }}</td>
                        <td class="px-5 py-4 text-gray-400 text-xs">
                            {{ $user->created_at->format('d M Y') }}
                        </td>
                        <td class="px-5 py-4">
                            <div class="flex items-center justify-center gap-2">
                                <a href="{{ route('admin.users.edit', $user->id) }}"
                                   class="bg-blue-100 text-blue-700 hover:bg-blue-200 text-xs font-semibold px-3 py-1.5 rounded-lg transition">
                                    ✏️ Edit
                                </a>
                                <form method="POST" action="{{ route('admin.users.destroy', $user->id) }}"
                                      onsubmit="return confirm('Yakin hapus pengguna {{ $user->name }}?')">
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
