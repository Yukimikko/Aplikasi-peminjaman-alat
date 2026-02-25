<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Pengembalian extends Model
{
    use HasFactory;

    protected $table = 'pengembalian'; // Sesuaikan dengan nama tabel di migration

    protected $fillable = [
        'peminjaman_id',
        'tanggal_dikembalikan',
        'kondisi_setelah',
        'denda',
    ];

    protected $casts = [
        'tanggal_dikembalikan' => 'date',
        'denda' => 'decimal:2',
    ];

    public function peminjaman()
    {
        return $this->belongsTo(Peminjaman::class);
    }
}
