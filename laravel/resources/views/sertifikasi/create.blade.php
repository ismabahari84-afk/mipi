@extends('layouts.admin')

@section('title', 'Tambah Sertifikasi')
@section('page-title', 'Tambah Sertifikasi')

@section('content')

<div class="max-w-xl">
    <div class="mb-5">
        <a href="{{ route('admin.sertifikasi.index') }}" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
            ← Kembali ke Daftar
        </a>
    </div>

    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
        <div class="px-6 py-4 border-b border-gray-100">
            <h5 class="text-base font-bold text-gray-800">🏆 Form Tambah Sertifikasi</h5>
        </div>
        <div class="p-6">
            <form method="POST" action="{{ route('admin.sertifikasi.store') }}" enctype="multipart/form-data">
                @csrf

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        Nama <span class="text-red-500">*</span>
                    </label>
                    <input type="text" name="nama" value="{{ old('nama') }}"
                           placeholder="Nama lengkap"
                           class="w-full px-4 py-2 border border-gray-300 rounded-xl text-sm focus:ring-2 focus:ring-green-400 focus:border-green-400 outline-none"
                           required>
                    @error('nama')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        Jenis Kelamin <span class="text-red-500">*</span>
                    </label>
                    <select name="jenis_kelamin" required
                        class="w-full px-4 py-2 border border-gray-300 rounded-xl text-sm focus:ring-2 focus:ring-green-400 outline-none bg-white">
                        <option value="">-- Pilih --</option>
                        <option value="Laki-laki"  {{ old('jenis_kelamin') === 'Laki-laki'  ? 'selected' : '' }}>👨 Laki-laki</option>
                        <option value="Perempuan"  {{ old('jenis_kelamin') === 'Perempuan'  ? 'selected' : '' }}>👩 Perempuan</option>
                    </select>
                    @error('jenis_kelamin')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        Nomor Sertifikasi <span class="text-red-500">*</span>
                    </label>
                    <input type="text" name="nomor_sertifikasi" value="{{ old('nomor_sertifikasi') }}"
                           placeholder="Contoh: SERT-2024-001"
                           class="w-full px-4 py-2 border border-gray-300 rounded-xl text-sm focus:ring-2 focus:ring-green-400 outline-none"
                           required>
                    @error('nomor_sertifikasi')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                <div class="mb-6">
                    <label class="block text-sm font-medium text-gray-700 mb-1">
                        Foto <span class="text-red-500">*</span>
                    </label>
                    <input type="file" name="foto" accept="image/jpg,image/jpeg,image/png" required
                           onchange="previewFoto(this)"
                           class="w-full px-4 py-2 border border-gray-300 rounded-xl text-sm outline-none">
                    <p class="text-xs text-gray-400 mt-1">Format: JPG, PNG. Maks 2MB</p>
                    <div id="preview" class="mt-3 hidden">
                        <img id="preview-img" src=""
                             class="w-24 h-24 object-cover rounded-xl border-2 border-green-300">
                    </div>
                    @error('foto')
                        <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                    @enderror
                </div>

                <div class="flex gap-3">
                    <button type="submit"
                        class="bg-green-600 hover:bg-green-700 text-white font-semibold text-sm px-6 py-2.5 rounded-xl transition">
                        💾 Simpan
                    </button>
                    <a href="{{ route('admin.sertifikasi.index') }}"
                       class="bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold text-sm px-6 py-2.5 rounded-xl transition">
                        Batal
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function previewFoto(input) {
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = e => {
            document.getElementById('preview-img').src = e.target.result;
            document.getElementById('preview').classList.remove('hidden');
        };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>

@endsection
