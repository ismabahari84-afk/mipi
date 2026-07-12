<?php

namespace App\Http\Controllers;

use App\Models\LearningMaterial;
use App\Models\User;

class AdminController extends Controller
{
    public function dashboard()
    {
        $kategoriList = ['Speaking', 'Listening', 'Reading', 'Vocabulary', 'Grammar', 'Quiz', 'Daily Practice'];

        $statsByKategori = [];
        foreach ($kategoriList as $kat) {
            $statsByKategori[$kat] = LearningMaterial::where('kategori', $kat)->count();
        }

        return view('admin.dashboard', [
            'totalMateri'     => LearningMaterial::count(),
            'totalUsers'      => User::count(),
            'totalPdf'        => LearningMaterial::whereNotNull('pdf')->count(),
            'totalPackages'   => \App\Models\Package::count(),
            'totalPending'    => \App\Models\Payment::where('status', 'pending')->count(),
            'latestMateri'    => LearningMaterial::latest()->take(5)->get(),
            'statsByKategori' => $statsByKategori,
        ]);
    }
}
