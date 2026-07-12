@extends('layouts.admin')
@section('title', 'Tambah Paket')
@section('page-title', 'Tambah Paket Baru')

@section('content')
<div class="mb-5">
    <a href="{{ route('admin.packages.index') }}" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
        ← Kembali ke Daftar Paket
    </a>
</div>

<div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 max-w-2xl">
    <h2 class="text-xl font-bold text-gray-800 mb-6">➕ Tambah Paket Baru</h2>

    <form method="POST" action="{{ route('admin.packages.store') }}" enctype="multipart/form-data">
        @csrf

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">
                    Name (slug) <span class="text-red-500">*</span>
                </label>
                <input type="text" name="name" value="{{ old('name') }}"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 outline-none text-sm"
                    placeholder="contoh: paket-basic" required>
                @error('name')
                    <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                @enderror
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">
                    Nama Tampilan <span class="text-red-500">*</span>
                </label>
                <input type="text" name="display_name" value="{{ old('display_name') }}"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 outline-none text-sm"
                    placeholder="contoh: Paket Basic" required>
                @error('display_name')
                    <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                @enderror
            </div>
        </div>

        <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Deskripsi</label>
            <textarea name="description" rows="3"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none text-sm"
                placeholder="Deskripsi singkat paket ini...">{{ old('description') }}</textarea>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
            <div id="price-group">
                <label class="block text-sm font-medium text-gray-700 mb-1">
                    Harga (Rp) <span class="text-red-500">*</span>
                </label>
                <input type="number" name="price" id="price" value="{{ old('price', 0) }}" min="0" step="1000"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none text-sm">
                @error('price')
                    <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                @enderror
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Kategori</label>
                <select name="kategori"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none text-sm bg-white">
                    <option value="">-- Pilih Kategori --</option>
                    @foreach(['Speaking','Listening','Reading','Vocabulary','Grammar','Quiz','Daily Practice'] as $kat)
                        <option value="{{ $kat }}" {{ old('kategori') == $kat ? 'selected' : '' }}>{{ $kat }}</option>
                    @endforeach
                </select>
            </div>
        </div>

        <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Urutan Tampil</label>
            <input type="number" name="sort_order" value="{{ old('sort_order', 0) }}" min="0"
                class="w-32 px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none text-sm">
        </div>

        <div class="mb-4">
            <label class="flex items-center gap-2 cursor-pointer">
                <input type="checkbox" name="is_free" id="is_free" value="1"
                    {{ old('is_free') ? 'checked' : '' }}
                    onchange="togglePrice(this)"
                    class="w-4 h-4 text-green-600 border-gray-300 rounded">
                <span class="text-sm font-medium text-gray-700">Paket Gratis</span>
            </label>
        </div>

        <div class="mb-6">
            <label class="block text-sm font-medium text-gray-700 mb-1">Thumbnail</label>
            <input type="file" name="thumbnail" accept=".jpg,.jpeg,.png"
                onchange="previewThumb(this)"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg text-sm outline-none">
            <p class="text-xs text-gray-400 mt-1">Format: JPG, PNG. Maks 2MB</p>
            <div id="thumb-preview" class="mt-3 hidden">
                <img id="thumb-img" src="" class="w-40 h-24 object-cover rounded-xl border-2 border-green-300">
            </div>
            @error('thumbnail')
                <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
            @enderror
        </div>

        <div class="flex gap-3">
            <button type="submit"
                class="bg-green-600 hover:bg-green-700 text-white font-semibold py-2 px-6 rounded-xl transition text-sm">
                💾 Simpan Paket
            </button>
            <a href="{{ route('admin.packages.index') }}"
                class="bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold py-2 px-6 rounded-xl transition text-sm">
                Batal
            </a>
        </div>
    </form>
</div>

<script>
function togglePrice(cb) {
    const priceGroup = document.getElementById('price-group');
    const priceInput = document.getElementById('price');
    if (cb.checked) {
        priceGroup.classList.add('opacity-50');
        priceInput.value = 0;
        priceInput.readOnly = true;
    } else {
        priceGroup.classList.remove('opacity-50');
        priceInput.readOnly = false;
    }
}
function previewThumb(input) {
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = e => {
            document.getElementById('thumb-img').src = e.target.result;
            document.getElementById('thumb-preview').classList.remove('hidden');
        };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>
@endsection
