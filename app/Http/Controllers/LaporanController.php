<?php

namespace App\Http\Controllers;

use App\Models\Peminjaman;
use App\Models\Pengembalian;
use App\Models\LogActivity;
use Illuminate\Http\Request;

class LaporanController extends Controller
{
    public function index()
    {
        return view('admin.laporan.index');
    }

    public function peminjaman(Request $request)
    {
        $startDate = $request->input('start_date');
        $endDate = $request->input('end_date');

        $query = Peminjaman::with(['user', 'alat']);

        if ($startDate) {
            $query->whereDate('tanggal_pinjam', '>=', $startDate);
        }

        if ($endDate) {
            $query->whereDate('tanggal_pinjam', '<=', $endDate);
        }

        $peminjaman = $query->orderBy('tanggal_pinjam', 'desc')->get();

        LogActivity::logActivity(auth()->id(), 'Mencetak laporan peminjaman');

        return view('admin.laporan.peminjaman', compact('peminjaman', 'startDate', 'endDate'));
    }

    public function pengembalian(Request $request)
    {
        $startDate = $request->input('start_date');
        $endDate = $request->input('end_date');

        $query = Pengembalian::with(['peminjaman.user', 'peminjaman.alat']);

        if ($startDate) {
            $query->whereDate('tanggal_dikembalikan', '>=', $startDate);
        }

        if ($endDate) {
            $query->whereDate('tanggal_dikembalikan', '<=', $endDate);
        }

        $pengembalian = $query->orderBy('tanggal_dikembalikan', 'desc')->get();

        LogActivity::logActivity(auth()->id(), 'Mencetak laporan pengembalian');

        return view('admin.laporan.pengembalian', compact('pengembalian', 'startDate', 'endDate'));
    }

    public function activity(Request $request)
    {
        $startDate = $request->input('start_date');
        $endDate = $request->input('end_date');

        $query = LogActivity::with('user');

        if ($startDate) {
            $query->whereDate('waktu', '>=', $startDate);
        }

        if ($endDate) {
            $query->whereDate('waktu', '<=', $endDate);
        }

        $activities = $query->orderBy('waktu', 'desc')->get();

        LogActivity::logActivity(auth()->id(), 'Melihat laporan log activity');

        return view('admin.laporan.activity', compact('activities', 'startDate', 'endDate'));
    }
}
