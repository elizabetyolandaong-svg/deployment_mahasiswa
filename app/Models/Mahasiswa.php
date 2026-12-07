<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Mahasiswa extends Model
{
    protected $table = 'mahasiswaeliza';

    protected $fillable = [
        'nim',
        'nama',
        'prodi',
        'email'
    ];
}