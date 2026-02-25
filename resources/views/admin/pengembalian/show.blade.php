@extends('layouts.app')

@section('title', 'Detail Pengembalian')

@section('content')
<div class="max-w-4xl mx-auto space-y-6">
    <!-- Header -->
    <div class="glass-card p-6">
        <div class="flex items-center justify-between">
            <div class="flex items-center space-x-4">
                <a href="{{ route('admin.pengembalian.index') }}" 
                   class="p-2 rounded-lg bg-gray-800/50 hover:bg-gray-700/50 transition-all duration-200">
                    <svg class="w-5 h-5 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                              d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                    </svg>
                </a>
                <div>
                    <h1 class="text-2xl font-bold text-white">Detail Pengembalian</h1>
                    <p class="text-gray-400 text-sm">Informasi lengkap data pengembalian alat</p>
                </div>
            </div>

            <!-- Status Badge -->
            <span class="px-3 py-1 text-sm rounded-full bg-green-500/20 text-green-400 font-medium">
                Selesai
            </span>
        </div>
    </div>

    <!-- Content Grid -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <!-- Informasi Pengembalian -->
        <div class="glass-card p-6">
            <h3 class="text-lg font-semibold text-white mb-6">Informasi Pengembalian</h3>

            <div class="space-y-4">
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">ID Pengembalian</span>
                    <span class="text-white font-medium">#{{ $pengembalian->id }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">ID Peminjaman</span>
                    <span class="text-white font-medium">#{{ $pengembalian->peminjaman->id }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Tanggal Dikembalikan</span>
                    <span class="text-white">{{ $pengembalian->tanggal_dikembalikan->format('d M Y') }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Kondisi Setelah</span>
                    <span class="text-white font-medium">
                        @if($pengembalian->kondisi_setelah == 'baik')
                            <span class="status-badge status-approved">Baik</span>
                        @elseif($pengembalian->kondisi_setelah == 'rusak_ringan')
                            <span class="status-badge status-pending">Rusak Ringan</span>
                        @elseif($pengembalian->kondisi_setelah == 'rusak_berat')
                            <span class="status-badge status-rejected">Rusak Berat</span>
                        @elseif($pengembalian->kondisi_setelah == 'hilang')
                            <span class="status-badge status-rejected">Hilang</span>
                        @endif
                    </span>
                </div>
                <div class="flex justify-between items-center py-3">
                    <span class="text-gray-400 text-sm">Denda</span>
                    <span class="text-white font-medium">Rp {{ number_format($pengembalian->denda, 2, ',', '.') }}</span>
                </div>
            </div>
        </div>

        <!-- Informasi Peminjaman & Alat -->
        <div class="glass-card p-6">
            <h3 class="text-lg font-semibold text-white mb-6">Informasi Peminjaman</h3>

            <div class="space-y-4">
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Peminjam</span>
                    <span class="text-white font-medium">{{ $pengembalian->peminjaman->user->name }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Tanggal Pinjam</span>
                    <span class="text-white">{{ $pengembalian->peminjaman->tanggal_pinjam->format('d M Y') }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Tanggal Kembali</span>
                    <span class="text-white">{{ $pengembalian->peminjaman->tanggal_kembali->format('d M Y') }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Nama Alat</span>
                    <span class="text-white font-medium">{{ $pengembalian->peminjaman->alat->nama_alat }}</span>
                </div>
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Kategori</span>
                    <span class="text-white">{{ $pengembalian->peminjaman->alat->kategori->nama_kategori }}</span>
                </div>
                <div class="flex justify-between items-center py-3">
                    <span class="text-gray-400 text-sm">Kondisi Awal</span>
                    <span class="text-white font-medium">{{ ucfirst($pengembalian->peminjaman->alat->kondisi) }}</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Additional Info -->
    <div class="glass-card p-6">
        <h3 class="text-lg font-semibold text-white mb-6">Informasi Tambahan</h3>
        
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="space-y-4">
                <div class="flex justify-between items-center py-3 border-b border-gray-700/50">
                    <span class="text-gray-400 text-sm">Dibuat</span>
                    <span class="text-white font-medium">{{ $pengembalian->created_at->format('d M Y H:i') }}</span>
                </div>
                <div class="flex justify-between items-center py-3">
                    <span class="text-gray-400 text-sm">Terakhir Diupdate</span>
                    <span class="text-white font-medium">{{ $pengembalian->updated_at->format('d M Y H:i') }}</span>
                </div>
            </div>
            
            <div class="flex justify-end">
                <a href="{{ route('admin.pengembalian.index') }}" 
                   class="px-6 py-2 rounded-lg bg-gray-800/50 hover:bg-gray-700/50 text-white text-sm font-medium transition-all duration-200">
                    <svg class="w-4 h-4 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
                    </svg>
                    Kembali ke Daftar
                </a>
            </div>
        </div>
    </div>
</div>
@endsection
