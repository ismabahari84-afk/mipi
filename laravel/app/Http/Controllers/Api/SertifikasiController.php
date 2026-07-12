<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Sertifikasi;
use Illuminate\Http\Request;

class SertifikasiController extends Controller
{
    // Menampilkan semua data
    public function index()
    {
        return response()->json(Sertifikasi::all());
    }

    // Menambah data
    public function store(Request $request)
    {
        $data = Sertifikasi::create([
            'nama' => $request->nama,
            'jenis_kelamin' => $request->jenis_kelamin,
            'nomor_sertifikasi' => $request->nomor_sertifikasi,
            'foto' => $request->foto,
        ]);

        return response()->json([
            'message' => 'Data berhasil ditambahkan',
            'data' => $data
        ]);
    }
}