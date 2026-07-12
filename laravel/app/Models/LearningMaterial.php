<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LearningMaterial extends Model
{
    protected $fillable = [
        'title',
        'description',
        'kategori',
        'video',
        'audio',
        'pdf',
        'learning_guide',
        'package_id',
    ];

    public function progress()
    {
        return $this->hasMany(UserProgress::class, 'material_id');
    }

    public function package()
    {
        return $this->belongsTo(Package::class);
    }
}