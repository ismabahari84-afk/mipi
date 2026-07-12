<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Package extends Model
{
    protected $fillable = [
        'name',
        'display_name',
        'description',
        'price',
        'is_free',
        'thumbnail',
        'kategori',
        'sort_order',
    ];

    protected $casts = [
        'is_free'    => 'boolean',
        'price'      => 'decimal:2',
        'sort_order' => 'integer',
    ];

    public function materials()
    {
        return $this->hasMany(LearningMaterial::class, 'package_id');
    }
}
