@extends('layouts.app')

@section('title', 'Ajukan Peminjaman')

@section('content')
<div class="fade-in">
    <div class="max-w-2xl mx-auto">
        <h1 class="text-3xl font-bold text-white mb-8">Ajukan Peminjaman</h1>
        
        <div class="glass-card rounded-lg p-8">
            <form method="POST" action="{{ route('user.peminjaman.store') }}">
                @csrf
                
                <div class="mb-6">
                    <label class="block text-white text-sm font-medium mb-2">Pilih Alat</label>
                    <select name="alat_id" class="glass-input w-full px-4 py-3 rounded-lg text-white" required>
                        <option value="">-- Pilih Alat --</option>
                        @foreach($alats as $alat)
                            <option value="{{ $alat->id }}" {{ request('alat_id') == $alat->id ? 'selected' : '' }}>
                                {{ $alat->nama_alat }} (Stok: {{ $alat->stok }})
                            </option>
                        @endforeach
                    </select>
                    @error('alat_id')
                        <p class="text-red-400 text-sm mt-1">{{ $message }}</p>
                    @enderror
                </div>
                
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                    <div>
                        <label class="block text-white text-sm font-medium mb-2">Tanggal Pinjam</label>
                        <input type="date" name="tanggal_pinjam" class="glass-input w-full px-4 py-3 rounded-lg text-white" required>
                        @error('tanggal_pinjam')
                            <p class="text-red-400 text-sm mt-1">{{ $message }}</p>
                        @enderror
                    </div>
                    
                    <div>
                        <label class="block text-white text-sm font-medium mb-2">Tanggal Kembali</label>
                        <input type="date" name="tanggal_kembali" class="glass-input w-full px-4 py-3 rounded-lg text-white" required>
                        @error('tanggal_kembali')
                            <p class="text-red-400 text-sm mt-1">{{ $message }}</p>
                        @enderror
                    </div>
                </div>
                
                <div class="glass-card rounded-lg p-4 mb-6 bg-blue-500 bg-opacity-10 border-blue-500 border-opacity-30">
                    <h3 class="text-white font-medium mb-2">Informasi Peminjaman</h3>
                    <ul class="text-gray-300 text-sm space-y-1">
                        <li>• Pastikan alat tersedia pada tanggal yang dipilih</li>
                        <li>• Peminjaman perlu disetujui oleh admin</li>
                        <li>• Kembalikan alat sesuai tanggal yang ditentukan</li>
                        <li>• Kerusakan atau keterlambatan dapat dikenakan denda</li>
                    </ul>
                </div>
                
                <div class="flex space-x-4">
                    <button type="submit" class="glass-button px-6 py-3 rounded-lg bg-green-500 bg-opacity-20 text-white hover:bg-green-500 hover:bg-opacity-30">
                        Ajukan Peminjaman
                    </button>
                    <a href="{{ route('user.peminjaman.index') }}" class="glass-button px-6 py-3 rounded-lg text-white hover:bg-white hover:bg-opacity-20">
                        Batal
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
