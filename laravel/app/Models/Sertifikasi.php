<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Sertifikasi extends Model
{
    protected $fillable = [
        'nama',
        'jenis_kelamin',
        'nomor_sertifikasi',
        'foto'
    ];
}