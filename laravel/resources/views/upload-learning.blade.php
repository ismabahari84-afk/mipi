@extends('layouts.admin')

@section('title', 'Upload Learning Material')
@section('page-title', 'Upload Learning Material')

@section('content')

<div class="max-w-2xl">

    <div class="mb-5">
        <a href="{{ route('admin.learning.index') }}" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
            ← Kembali ke Daftar Materi
        </a>
    </div>

    @if(session('success'))
        <div class="mb-5 bg-green-50 border border-green-200 text-green-700 rounded-xl px-5 py-3 text-sm font-medium">
            ✅ {{ session('success') }}
        </div>
    @endif

    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
        <div class="px-6 py-4 border-b border-gray-100">
            <h5 class="text-base font-bold text-gray-800">📤 Form Upload Learning Material</h5>
        </div>

        <div class="p-6">
            <form method="POST" action="{{ route('admin.learning.store') }}" enctype="multipart/form-data">
                @csrf

                {{-- JUDUL --}}
                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        Judul Materi <span class="text-red-500">*</span>
                    </label>
                    <input type="text" name="title" value="{{ old('title') }}"
                           placeholder="Contoh: Pengenalan Bahasa Inggris"
                           class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-400 focus:border-red-400 outline-none text-sm"
                           required>
                    @error('title')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                {{-- KATEGORI --}}
                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        Kategori <span class="text-red-500">*</span>
                    </label>
                    <select name="kategori" required
                        class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-400 focus:border-red-400 outline-none text-sm bg-white">
                        <option value="">-- Pilih Kategori --</option>
                        <option value="Speaking"       {{ old('kategori') == 'Speaking'       ? 'selected' : '' }}>🗣️ Speaking</option>
                        <option value="Listening"      {{ old('kategori') == 'Listening'      ? 'selected' : '' }}>🎧 Listening</option>
                        <option value="Reading"        {{ old('kategori') == 'Reading'        ? 'selected' : '' }}>📖 Reading</option>
                        <option value="Vocabulary"     {{ old('kategori') == 'Vocabulary'     ? 'selected' : '' }}>📚 Vocabulary</option>
                        <option value="Grammar"        {{ old('kategori') == 'Grammar'        ? 'selected' : '' }}>📝 Grammar</option>
                        <option value="Quiz"           {{ old('kategori') == 'Quiz'           ? 'selected' : '' }}>❓ Quiz</option>
                        <option value="Daily Practice" {{ old('kategori') == 'Daily Practice' ? 'selected' : '' }}>📅 Daily Practice</option>
                    </select>
                    @error('kategori')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                {{-- DESKRIPSI --}}
                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">Deskripsi</label>
                    <textarea name="description" rows="3"
                        placeholder="Deskripsi singkat tentang materi ini..."
                        class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-400 outline-none text-sm">{{ old('description') }}</textarea>
                </div>

                {{-- VIDEO --}}
                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        File Video <span class="text-red-500">*</span>
                    </label>
                    <input type="file" name="video" accept="video/mp4,video/mov,video/avi" required
                        class="w-full px-4 py-2 border border-gray-300 rounded-lg text-sm outline-none bg-white">
                    <p class="mt-1 text-xs text-gray-400">Format: MP4, MOV, AVI</p>
                    @error('video')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                {{-- PDF --}}
                <div class="mb-6">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        File PDF <span class="text-gray-400 font-normal">(opsional)</span>
                    </label>
                    <input type="file" name="pdf" accept="application/pdf"
                        class="w-full px-4 py-2 border border-gray-300 rounded-lg text-sm outline-none bg-white">
                    <p class="mt-1 text-xs text-gray-400">Format: PDF</p>
                    @error('pdf')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                {{-- ACTIONS --}}
                <div class="flex items-center gap-3">
                    <button type="submit"
                        class="bg-red-500 hover:bg-red-600 text-white font-semibold py-2 px-6 rounded-xl transition text-sm">
                        📤 Upload Materi
                    </button>
                    <a href="{{ route('admin.learning.index') }}"
                        class="bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold py-2 px-6 rounded-xl transition text-sm">
                        Batal
                    </a>
                </div>

            </form>
        </div>
    </div>

</div>

@endsection
