<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\Peminjaman;
use App\Models\Alat;
use App\Models\LogActivity;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class PeminjamanController extends Controller
{
    /**
     * Display a listing of the resource.
     * 
     * Method ini menampilkan daftar peminjaman yang dilakukan oleh user yang sedang login
     * Menampilkan status peminjaman dan informasi pengembalian jika ada
     * 
     * @return \Illuminate\View\View
     */
    public function index()
    {
        // Mengambil semua peminjaman user yang sedang login dengan relasi alat dan pengembalian
        // Menggunakan pagination 10 data per halaman
        $peminjaman = Peminjaman::with(['alat', 'pengembalian'])
            ->where('user_id', auth()->id())
            ->paginate(10);
        
        // Mencatat aktivitas user melihat daftar peminjaman
        LogActivity::logActivity(auth()->id(), 'Melihat daftar peminjaman saya');
        
        return view('user.peminjaman.index', compact('peminjaman'));
    }

    /**
     * Show the form for creating a new resource.
     * 
     * Method ini menampilkan form pengajuan peminjaman
     * Menampilkan daftar alat yang tersedia (stok > 0)
     * 
     * @return \Illuminate\View\View
     */
    public function create()
    {
        // Mengambil semua alat yang tersedia (stok lebih dari 0)
        $alats = Alat::where('stok', '>', 0)->get();
        return view('user.peminjaman.create', compact('alats'));
    }

    /**
     * Store a newly created resource in storage.
     * 
     * Method ini memproses pengajuan peminjaman baru
     * Melakukan validasi: alat harus ada, tanggal tidak boleh kemarin, tanggal kembali > tanggal pinjam
     * Status otomatis 'pending' dan menunggu persetujuan admin
     * 
     * @param \Illuminate\Http\Request $request
     * @return \Illuminate\Http\RedirectResponse
     */
    public function store(Request $request)
    {
        // Validasi input form pengajuan
        $validator = Validator::make($request->all(), [
            'alat_id' => 'required|exists:alats,id',
            'tanggal_pinjam' => 'required|date|after_or_equal:today',
            'tanggal_kembali' => 'required|date|after:tanggal_pinjam',
        ]);

        // Jika validasi gagal, kembali ke form dengan error
        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // Cek ketersediaan alat
        $alat = Alat::findOrFail($request->alat_id);
        if ($alat->stok <= 0) {
            return redirect()->back()->with('error', 'Alat tidak tersedia.');
        }

        // Membuat peminjaman baru dengan status pending
        Peminjaman::create([
            'user_id' => auth()->id(),
            'alat_id' => $request->alat_id,
            'tanggal_pinjam' => $request->tanggal_pinjam,
            'tanggal_kembali' => $request->tanggal_kembali,
            'status' => 'pending',
        ]);

        // Mencatat aktivitas pengajuan peminjaman
        LogActivity::logActivity(auth()->id(), 'Mengajukan peminjaman: ' . $alat->nama_alat);
        
        // Redirect ke halaman daftar peminjaman dengan pesan sukses
        return redirect()->route('user.peminjaman.index')->with('success', 'Pengajuan peminjaman berhasil dikirim.');
    }

    /**
     * Display the specified resource.
     * 
     * Method ini menampilkan detail peminjaman spesifik
     * Menampilkan informasi lengkap: alat, tanggal, status, dan data pengembalian jika ada
     * 
     * @param string $id
     * @return \Illuminate\View\View
     */
    public function show(string $id)
    {
        // Mengambil detail peminjaman dengan relasi alat dan pengembalian
        // Hanya user yang pemilik peminjaman yang bisa melihat
        $peminjaman = Peminjaman::with(['alat', 'pengembalian'])
            ->where('user_id', auth()->id())
            ->findOrFail($id);
        return view('user.peminjaman.show', compact('peminjaman'));
    }

    /**
     * Show the form for editing the specified resource.
     * 
     * Method ini tidak mengizinkan edit peminjaman
     * User hanya bisa membatalkan peminjaman yang masih pending
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function edit(string $id)
    {
        // Redirect ke halaman detail karena edit tidak diizinkan
        return redirect()->route('user.peminjaman.show', $id);
    }

    /**
     * Update the specified resource in storage.
     * 
     * Method ini tidak mengizinkan update peminjaman
     * User hanya bisa membatalkan peminjaman yang masih pending
     * 
     * @param \Illuminate\Http\Request $request
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function update(Request $request, string $id)
    {
        // Redirect ke halaman detail karena update tidak diizinkan
        return redirect()->route('user.peminjaman.show', $id);
    }

    /**
     * Remove the specified resource from storage.
     * 
     * Method ini membatalkan pengajuan peminjaman
     * Hanya peminjaman dengan status 'pending' yang bisa dibatalkan
     * Setelah dibatalkan, user bisa mengajukan kembali
     * 
     * @param string $id
     * @return \Illuminate\Http\RedirectResponse
     */
    public function destroy(string $id)
    {
        // Mencari peminjaman yang akan dibatalkan
        $peminjaman = Peminjaman::where('user_id', auth()->id())
            ->where('status', 'pending')
            ->findOrFail($id);
        
        // Menghapus peminjaman (soft delete)
        $peminjaman->delete();
        
        // Mencatat aktivitas pembatalan peminjaman
        LogActivity::logActivity(auth()->id(), 'Membatalkan pengajuan peminjaman');
        
        // Redirect ke halaman daftar peminjaman dengan pesan sukses
        return redirect()->route('user.peminjaman.index')->with('success', 'Pengajuan peminjaman dibatalkan.');
    }
}
