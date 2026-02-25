<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Peminjaman;
use App\Models\Pengembalian;
use App\Models\Alat;
use App\Models\LogActivity;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class PengembalianController extends Controller
{
    public function index()
    {
        $pengembalian = Pengembalian::with(['peminjaman.user', 'peminjaman.alat'])->paginate(10);
        LogActivity::logActivity(auth()->id(), 'Melihat daftar pengembalian');
        return view('admin.pengembalian.index', compact('pengembalian'));
    }

    public function create($peminjamanId)
    {
        $peminjaman = Peminjaman::with(['user', 'alat'])->findOrFail($peminjamanId);
        return view('admin.pengembalian.create', compact('peminjaman'));
    }

    public function store(Request $request, $peminjamanId)
    {
        $peminjaman = Peminjaman::findOrFail($peminjamanId);

        if ($peminjaman->status !== 'disetujui') {
            return redirect()->back()->with('error', 'Peminjaman belum disetujui.');
        }

        $validator = Validator::make($request->all(), [
            'tanggal_dikembalikan' => 'required|date|after_or_equal:' . $peminjaman->tanggal_pinjam,
            'kondisi_setelah' => 'required|in:baik,rusak_ringan,rusak_berat',
            'denda' => 'nullable|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        $pengembalian = Pengembalian::create([
            'peminjaman_id' => $peminjamanId,
            'tanggal_dikembalikan' => $request->tanggal_dikembalikan,
            'kondisi_setelah' => $request->kondisi_setelah,
            'denda' => $request->denda,
        ]);

        $peminjaman->update(['status' => 'dikembalikan']);

        $alat = $peminjaman->alat;
        $alat->increment('stok');

        LogActivity::logActivity(auth()->id(), 'Menginput pengembalian: ' . $alat->nama_alat . ' oleh ' . $peminjaman->user->name);
        return redirect()->route('admin.pengembalian.index')->with('success', 'Pengembalian berhasil dicatat.');
    }

    public function show($id)
    {
        $pengembalian = Pengembalian::with(['peminjaman.user', 'peminjaman.alat'])->findOrFail($id);
        return view('admin.pengembalian.show', compact('pengembalian'));
    }
}
