<?php

namespace App\Console\Commands;

use App\Models\LearningMaterial;
use App\Models\Package;
use Illuminate\Console\Command;

class AssignPackageId extends Command
{
    protected $signature   = 'learning:assign-package-id';
    protected $description = 'Assign package_id to learning_materials based on kategori';

    public function handle(): void
    {
        $packages   = Package::all()->keyBy('kategori');
        $unassigned = LearningMaterial::whereNull('package_id')->get();

        if ($unassigned->isEmpty()) {
            $this->info('Semua material sudah memiliki package_id.');
            return;
        }

        $count = 0;
        foreach ($unassigned as $material) {
            if (isset($packages[$material->kategori])) {
                $material->package_id = $packages[$material->kategori]->id;
                $material->save();
                $count++;
            }
        }

        $this->info("Selesai. {$count} material diperbarui.");
    }
}
