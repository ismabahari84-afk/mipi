<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Package;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\View\View;

class AdminWebPackageController extends Controller
{
    // ==========================
    // DAFTAR PACKAGES
    // ==========================
    public function index(): View
    {
        $packages = Package::orderBy('sort_order')->latest()->get();
        return view('admin.packages.index', compact('packages'));
    }

    // ==========================
    // FORM TAMBAH
    // ==========================
    public function create(): View
    {
        return view('admin.packages.create');
    }

    // ==========================
    // SIMPAN PACKAGE BARU
    // ==========================
    public function store(Request $request): RedirectResponse
    {
        $request->validate([
            'name'         => 'required|string|max:255',
            'display_name' => 'required|string|max:255',
            'description'  => 'nullable|string',
            'price'        => 'nullable|numeric|min:0',
            'is_free'      => 'nullable',
            'kategori'     => 'nullable|string|max:100',
            'thumbnail'    => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
            'sort_order'   => 'nullable|integer|min:0',
        ]);

        $data               = $request->only(['name', 'display_name', 'description', 'kategori']);
        $data['is_free']    = $request->boolean('is_free');
        $data['price']      = $data['is_free'] ? 0 : $request->price;
        $data['sort_order'] = $request->input('sort_order', Package::max('sort_order') + 1);

        if ($request->hasFile('thumbnail')) {
            $data['thumbnail'] = $request->file('thumbnail')->store('thumbnails', 'public');
        }

        Package::create($data);

        return redirect()->route('admin.packages.index')->with('success', 'Paket berhasil ditambahkan.');
    }

    // ==========================
    // FORM EDIT
    // ==========================
    public function edit(int $id): View
    {
        $package = Package::findOrFail($id);
        return view('admin.packages.edit', compact('package'));
    }

    // ==========================
    // UPDATE PACKAGE
    // ==========================
    public function update(Request $request, int $id): RedirectResponse
    {
        $package = Package::findOrFail($id);

        $request->validate([
            'name'         => 'required|string|max:255',
            'display_name' => 'required|string|max:255',
            'description'  => 'nullable|string',
            'price'        => 'nullable|numeric|min:0',
            'is_free'      => 'nullable',
            'kategori'     => 'nullable|string|max:100',
            'thumbnail'    => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
            'sort_order'   => 'nullable|integer|min:0',
        ]);

        $data               = $request->only(['name', 'display_name', 'description', 'kategori']);
        $data['is_free']    = $request->boolean('is_free');
        $data['price']      = $data['is_free'] ? 0 : $request->price;
        $data['sort_order'] = $request->input('sort_order', $package->sort_order);

        if ($request->hasFile('thumbnail')) {
            if ($package->thumbnail) Storage::disk('public')->delete($package->thumbnail);
            $data['thumbnail'] = $request->file('thumbnail')->store('thumbnails', 'public');
        }

        $package->update($data);

        return redirect()->route('admin.packages.index')->with('success', 'Paket berhasil diperbarui.');
    }

    // ==========================
    // HAPUS PACKAGE
    // ==========================
    public function destroy(int $id): RedirectResponse
    {
        $package = Package::findOrFail($id);
        if ($package->thumbnail) Storage::disk('public')->delete($package->thumbnail);
        $package->delete();

        return redirect()->route('admin.packages.index')->with('success', 'Paket berhasil dihapus.');
    }

    // ==========================
    // HALAMAN QUIZ
    // ==========================
    public function quiz(int $id): View
    {
        $package = Package::findOrFail($id);
        return view('admin.packages.quiz', compact('package'));
    }

    // ==========================
    // HAPUS SOAL QUIZ (placeholder)
    // ==========================
    public function storeQuiz(Request $request, int $id): RedirectResponse
    {
        return redirect()->route('admin.packages.quiz', $id);
    }

    public function destroyQuiz(int $packageId, int $quizId): RedirectResponse
    {
        return redirect()->route('admin.packages.quiz', $packageId);
    }
}
