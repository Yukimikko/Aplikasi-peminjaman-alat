<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Peminjaman;
use App\Models\LogActivity;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class PeminjamanController extends Controller
{
    /**
     * Display a listing of the resource.
     * 
     * Method ini menampilkan daftar semua peminjaman dari semua user
     * Admin dapat melihat status, menyetujui, menolak, dan memonitor peminjaman aktif
     * 
     * @return \Illuminate\View\View
     */
    public function index()
    {
        // Mengambil semua peminjaman dengan relasi user dan alat
        // Menggunakan pagination 10 data per halaman
        $peminjaman = Peminjaman::with(['user', 'alat'])->paginate(10);
        
        // Mencatat aktivitas admin melihat daftar peminjaman
        LogActivity::logActivity(auth()->id(), 'Melihat daftar peminjaman');
        
        return view('admin.peminjaman.index', compact('peminjaman'));
    }

    /**
     * Show the form for creating a new resource.
     * 
     * Method ini tidak digunakan karena admin tidak membuat peminjaman langsung
     * Peminjaman dibuat oleh user melalui form pengajuan
     * 
     * @return \Illuminate\Http\RedirectResponse
     */
    public function create()
    {
        // Admin tidak membuat peminjaman, redirect ke index
        return redirect()->route('admin.peminjaman.index');
    }

    /**
     * Store a newly created resource in storage.
     * 
     * Method ini tidak digunakan karena admin tidak membuat peminjaman langsung
     * Peminjaman dibuat oleh user melalui form pengajuan
     * 
     * @param \Illuminate\Http\Request $request
     * @return \Illuminate\Http\RedirectResponse
     */
    public function store(Request $request)
    {
        // Admin tidak membuat peminjaman, redirect ke index
        return redirect()->route('admin.peminjaman.index');
    }

    /**
     * Display the specified resource.
     * 
     * Method ini menampilkan detail peminjaman spesifik
     * Menampilkan informasi lengkap: user, alat, tanggal, status, dan data pengembalian
     * 
     * @param string $id
     * @return \Illuminate\View\View
     */
    public function show(string $id)
    {
        // Mengambil detail peminjaman dengan relasi user, alat, dan pengembalian
        $peminjaman = Peminjaman::with(['user', 'alat', 'pengembalian'])->findOrFail($id);
        return view('admin.peminjaman.show', compact('peminjaman'));
    }

    /**
     * Show the form for editing the specified resource.
     * 
     * Method ini tidak digunakan karena admin tidak edit peminjaman langsung
     * Admin hanya bisa menyetujui/menolak atau input pengembalian
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function edit(string $id)
    {
        // Redirect ke halaman detail karena edit tidak diizinkan
        return redirect()->route('admin.peminjaman.show', $id);
    }

    /**
     * Update the specified resource in storage.
     * 
     * Method ini tidak digunakan karena admin tidak edit peminjaman langsung
     * Status peminjaman diubah melalui approve/reject atau pengembalian
     * 
     * @param \Illuminate\Http\Request $request
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function update(Request $request, string $id)
    {
        // Redirect ke halaman detail karena update tidak diizinkan
        return redirect()->route('admin.peminjaman.show', $id);
    }

    /**
     * Remove the specified resource from storage.
     * 
     * Method ini tidak digunakan karena admin tidak menghapus peminjaman
     * Peminjaman yang selesai akan memiliki status 'dikembalikan'
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function destroy(string $id)
    {
        // Redirect ke halaman detail karena hapus tidak diizinkan
        return redirect()->route('admin.peminjaman.show', $id);
    }

    /**
     * Approve the specified peminjaman.
     * 
     * Method ini menyetujui pengajuan peminjaman
     * Status berubah dari 'pending' menjadi 'disetujui'
     * User akan menerima notifikasi dan dapat mulai meminjam alat
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function approve($id)
    {
        // Mencari peminjaman yang akan disetujui
        $peminjaman = Peminjaman::findOrFail($id);
        
        // Update status menjadi 'disetujui'
        $peminjaman->update(['status' => 'disetujui']);
        
        // Mencatat aktivitas persetujuan peminjaman
        LogActivity::logActivity(auth()->id(), 'Menyetujui peminjaman: ' . $peminjaman->alat->nama_alat . ' oleh ' . $peminjaman->user->name);
        
        return redirect()->back()->with('success', 'Peminjaman disetujui.');
    }

    /**
     * Reject the specified peminjaman.
     * 
     * Method ini menolak pengajuan peminjaman
     * Status berubah dari 'pending' menjadi 'ditolak'
     * User akan menerima notifikasi penolakan
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function reject($id)
    {
        // Mencari peminjaman yang akan ditolak
        $peminjaman = Peminjaman::findOrFail($id);
        
        // Update status menjadi 'ditolak'
        $peminjaman->update(['status' => 'ditolak']);
        
        // Mencatat aktivitas penolakan peminjaman
        LogActivity::logActivity(auth()->id(), 'Menolak peminjaman: ' . $peminjaman->alat->nama_alat . ' oleh ' . $peminjaman->user->name);
        
        return redirect()->back()->with('success', 'Peminjaman ditolak.');
    }
}
