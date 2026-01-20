<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Jadwalmatakuliah extends Model
{
    protected $table = 'jadwalmatakuliah';

    protected $fillable = [
        'kd_mtk',
        'nidn',
        'semester',
        'prodi'
    ];
}
