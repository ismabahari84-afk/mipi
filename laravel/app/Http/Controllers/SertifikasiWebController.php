<?php

namespace App\Http\Controllers;

use App\Models\Sertifikasi;
use Illuminate\Http\Request;

class SertifikasiWebController extends Controller
{
    // Daftar semua sertifikasi
    public function index()
    {
        $sertifikasi = Sertifikasi::latest()->get();
        return view('sertifikasi.index', compact('sertifikasi'));
    }

    // Form tambah
    public function create()
    {
        return view('sertifikasi.create');
    }

    // Simpan data
    public function store(Request $request)
    {
        $request->validate([
            'nama'              => 'required|string|max:255',
            'jenis_kelamin'     => 'required|in:Laki-laki,Perempuan',
            'nomor_sertifikasi' => 'required|string|max:255',
            'foto'              => 'required|image|mimes:jpg,jpeg,png|max:2048',
        ]);

        $foto = $request->file('foto')->store('sertifikasi', 'public');

        Sertifikasi::create([
            'nama'              => $request->nama,
            'jenis_kelamin'     => $request->jenis_kelamin,
            'nomor_sertifikasi' => $request->nomor_sertifikasi,
            'foto'              => $foto,
        ]);

        return redirect('/admin/sertifikasi')->with('success', 'Data sertifikasi berhasil ditambahkan');
    }

    // Hapus data
    public function destroy($id)
    {
        $item = Sertifikasi::findOrFail($id);

        // Hapus foto dari storage
        if ($item->foto && \Storage::disk('public')->exists($item->foto)) {
            \Storage::disk('public')->delete($item->foto);
        }

        $item->delete();

        return redirect('/admin/sertifikasi')->with('success', 'Data berhasil dihapus');
    }
}
