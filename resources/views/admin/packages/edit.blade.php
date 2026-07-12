@extends('layouts.admin')
@section('title', 'Edit Paket — ' . $package->display_name)
@section('page-title', 'Edit Paket')

@section('content')
<div class="mb-5">
    <a href="{{ route('admin.packages.index') }}" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
        ← Kembali ke Daftar Paket
    </a>
</div>

<div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 max-w-2xl">
    <h2 class="text-xl font-bold text-gray-800 mb-6">✏️ Edit Paket</h2>

    <form method="POST" action="{{ route('admin.packages.update', $package->id) }}" enctype="multipart/form-data">
        @csrf
        @method('PUT')

        {{-- NAME & DISPLAY NAME --}}
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">
                    Name (slug) <span class="text-red-500">*</span>
                </label>
                <input type="text" name="name" value="{{ old('name', $package->name) }}"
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
                <input type="text" name="display_name" value="{{ old('display_name', $package->display_name) }}"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 outline-none text-sm"
                    placeholder="contoh: Paket Basic" required>
                @error('display_name')
                    <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                @enderror
            </div>
        </div>

        {{-- DESCRIPTION --}}
        <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Deskripsi</label>
            <textarea name="description" rows="3"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 outline-none text-sm">{{ old('description', $package->description) }}</textarea>
            @error('description')
                <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
            @enderror
        </div>

        {{-- HARGA & KATEGORI --}}
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
            <div id="price-group" class="{{ old('is_free', $package->is_free) ? 'opacity-50' : '' }}">
                <label class="block text-sm font-medium text-gray-700 mb-1">
                    Harga (Rp) <span class="text-red-500">*</span>
                </label>
                <input type="number" name="price" id="price"
                    value="{{ old('price', $package->price) }}" min="0" step="1000"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 outline-none text-sm">
                @error('price')
                    <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                @enderror
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Kategori</label>
                <select name="kategori"
                    class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 outline-none text-sm bg-white">
                    <option value="">-- Pilih Kategori --</option>
                    @foreach(['Speaking','Listening','Reading','Vocabulary','Grammar','Quiz','Daily Practice'] as $kat)
                        <option value="{{ $kat }}" {{ old('kategori', $package->kategori) == $kat ? 'selected' : '' }}>
                            {{ $kat }}
                        </option>
                    @endforeach
                </select>
                @error('kategori')
                    <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
                @enderror
            </div>
        </div>

        {{-- SORT ORDER --}}
        <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Jumlah Materi</label>
            <input type="number" name="sort_order" value="{{ old('sort_order', $package->sort_order) }}" min="0"
                class="w-48 px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 outline-none text-sm">
        </div>

        {{-- IS FREE --}}
        <div class="mb-4">
            <label class="flex items-center gap-2 cursor-pointer">
                <input type="checkbox" name="is_free" id="is_free" value="1"
                    {{ old('is_free', $package->is_free) ? 'checked' : '' }}
                    onchange="togglePrice(this)"
                    class="w-4 h-4 text-green-600 border-gray-300 rounded">
                <span class="text-sm font-medium text-gray-700">Paket Gratis</span>
            </label>
        </div>

        {{-- THUMBNAIL --}}
        <div class="mb-6">
            <label class="block text-sm font-medium text-gray-700 mb-1">Thumbnail</label>
            @if($package->thumbnail)
                <div class="mb-3">
                    <img src="{{ asset('storage/' . $package->thumbnail) }}"
                         class="w-40 h-24 object-cover rounded-xl border-2 border-gray-200" alt="Thumbnail">
                    <p class="text-xs text-gray-400 mt-1">Thumbnail saat ini — upload baru untuk mengganti</p>
                </div>
            @endif
            <input type="file" name="thumbnail" accept=".jpg,.jpeg,.png"
                onchange="previewThumb(this)"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg text-sm outline-none">
            <p class="text-xs text-gray-400 mt-1">Format: JPG, PNG. Maks 2MB. Kosongkan jika tidak ingin mengubah.</p>
            <div id="thumb-preview" class="mt-3 hidden">
                <img id="thumb-img" src="" class="w-40 h-24 object-cover rounded-xl border-2 border-green-300">
                <p class="text-xs text-gray-400 mt-1">Preview thumbnail baru</p>
            </div>
            @error('thumbnail')
                <p class="mt-1 text-xs text-red-600">{{ $message }}</p>
            @enderror
        </div>

        {{-- ACTIONS --}}
        <div class="flex items-center gap-3">
            <button type="submit"
                class="bg-green-600 hover:bg-green-700 text-white font-semibold py-2 px-6 rounded-lg transition text-sm">
                💾 Update Paket
            </button>
            <a href="{{ route('admin.packages.index') }}"
                class="bg-gray-100 hover:bg-gray-200 text-gray-700 font-semibold py-2 px-6 rounded-lg transition text-sm">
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
// Init on load
window.addEventListener('DOMContentLoaded', () => {
    const cb = document.getElementById('is_free');
    if (cb) togglePrice(cb);
});
</script>
@endsection
