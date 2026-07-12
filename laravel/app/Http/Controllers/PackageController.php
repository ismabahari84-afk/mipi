<?php

namespace App\Http\Controllers;

use App\Models\Package;
use App\Models\LearningMaterial;
use Illuminate\Http\JsonResponse;

class PackageController extends Controller
{
    // ==========================
    // LIST SEMUA PACKAGE
    // ==========================
    public function index(): JsonResponse
    {
        $packages = Package::withCount('materials')
            ->orderBy('sort_order')
            ->get()
            ->map(function ($package) {
                return [
                    'id'              => $package->id,
                    'name'            => $package->name,
                    'display_name'    => $package->display_name,
                    'description'     => $package->description,
                    'price'           => (float) $package->price,
                    'is_free'         => $package->is_free,
                    'thumbnail'       => $package->thumbnail
                        ? asset('storage/' . $package->thumbnail)
                        : null,
                    'kategori'        => $package->kategori,
                    'sort_order'      => $package->sort_order,
                    'materials_count' => $package->materials_count,
                    'has_quiz'        => false,
                ];
            });

        return response()->json([
            'success' => true,
            'data'    => $packages,
        ]);
    }

    // ==========================
    // DETAIL PACKAGE + MATERIALS
    // ==========================
    public function show(int $id): JsonResponse
    {
        $package = Package::findOrFail($id);

        // Ambil materials by package_id, fallback ke kategori jika package_id NULL
        $materials = LearningMaterial::where(function ($q) use ($package) {
            $q->where('package_id', $package->id)
              ->orWhere(function ($q2) use ($package) {
                  $q2->whereNull('package_id')
                     ->where('kategori', $package->kategori);
              });
        })->get()->map(function ($item) {
            return [
                'id'          => $item->id,
                'title'       => $item->title,
                'description' => $item->description,
                'kategori'    => $item->kategori,
                'video'       => $item->video
                    ? asset('storage/' . $item->video)
                    : null,
                'pdf'         => $item->pdf
                    ? asset('storage/' . $item->pdf)
                    : null,
            ];
        });

        return response()->json([
            'success' => true,
            'data'    => [
                'id'           => $package->id,
                'name'         => $package->name,
                'display_name' => $package->display_name,
                'description'  => $package->description,
                'price'        => (float) $package->price,
                'is_free'      => $package->is_free,
                'thumbnail'    => $package->thumbnail
                    ? asset('storage/' . $package->thumbnail)
                    : null,
                'kategori'     => $package->kategori,
                'materials'    => $materials,
                'has_quiz'     => false,
                'quiz_title'   => null,
            ],
        ]);
    }
}
