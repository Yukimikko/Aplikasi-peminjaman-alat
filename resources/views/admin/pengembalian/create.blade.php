@extends('layouts.app')

@section('title', 'Tambah Pengembalian')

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
                    <h1 class="text-2xl font-bold text-white">Tambah Pengembalian</h1>
                    <p class="text-gray-400 text-sm">Catat pengembalian alat yang dipinjam</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Form -->
    <div class="glass-card p-6">
        <form method="POST" action="{{ route('admin.pengembalian.store', isset($peminjaman) ? $peminjaman->id : '') }}" class="space-y-6">
            @csrf
            
            <!-- Peminjaman Selection -->
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Pilih Peminjaman</label>
                <select name="peminjaman_id" required 
                        class="glass-input w-full px-4 py-3 rounded-lg text-white">
                    <option value="">-- Pilih Peminjaman --</option>
                    @foreach(\App\Models\Peminjaman::where('status', 'disetujui')->get() as $pinjam)
                        <option value="{{ $pinjam->id }}" 
                                {{ (isset($peminjaman) && $peminjaman->id == $pinjam->id) || old('peminjaman_id') == $pinjam->id ? 'selected' : '' }}>
                            #{{ $pinjam->id }} - {{ $pinjam->alat->nama_alat }} 
                            ({{ $pinjam->user->name }})
                        </option>
                    @endforeach
                </select>
                @error('peminjaman_id')
                    <p class="mt-2 text-sm text-red-400">{{ $message }}</p>
                @enderror
            </div>

            <!-- Tanggal Dikembalikan -->
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Tanggal Dikembalikan</label>
                <input type="date" name="tanggal_dikembalikan" required
                       value="{{ old('tanggal_dikembalikan', now()->format('Y-m-d')) }}"
                       class="glass-input w-full px-4 py-3 rounded-lg text-white">
                @error('tanggal_dikembalikan')
                    <p class="mt-2 text-sm text-red-400">{{ $message }}</p>
                @enderror
            </div>

            <!-- Kondisi Setelah -->
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Kondisi Alat Setelah Dipinjam</label>
                <select name="kondisi_setelah" required 
                        class="glass-input w-full px-4 py-3 rounded-lg text-white">
                    <option value="">-- Pilih Kondisi --</option>
                    <option value="baik" {{ old('kondisi_setelah') == 'baik' ? 'selected' : '' }}>Baik</option>
                    <option value="rusak_ringan" {{ old('kondisi_setelah') == 'rusak_ringan' ? 'selected' : '' }}>Rusak Ringan</option>
                    <option value="rusak_berat" {{ old('kondisi_setelah') == 'rusak_berat' ? 'selected' : '' }}>Rusak Berat</option>
                    <option value="hilang" {{ old('kondisi_setelah') == 'hilang' ? 'selected' : '' }}>Hilang</option>
                </select>
                @error('kondisi_setelah')
                    <p class="mt-2 text-sm text-red-400">{{ $message }}</p>
                @enderror
            </div>

            <!-- Denda -->
            <div>
                <label class="block text-sm font-medium text-gray-300 mb-2">Denda (Rp)</label>
                <input type="number" name="denda" step="0.01" min="0"
                       value="{{ old('denda', 0) }}"
                       placeholder="0.00"
                       class="glass-input w-full px-4 py-3 rounded-lg text-white">
                @error('denda')
                    <p class="mt-2 text-sm text-red-400">{{ $message }}</p>
                @enderror
            </div>

            <!-- Form Actions -->
            <div class="flex justify-end space-x-4">
                <a href="{{ route('admin.pengembalian.index') }}" 
                   class="px-6 py-2 rounded-lg bg-gray-800/50 hover:bg-gray-700/50 text-white text-sm font-medium transition-all duration-200">
                    Batal
                </a>
                <button type="submit" 
                        class="px-6 py-2 rounded-lg bg-blue-600/50 hover:bg-blue-500/50 text-white text-sm font-medium transition-all duration-200">
                    <svg class="w-4 h-4 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                    Simpan Pengembalian
                </button>
            </div>
        </form>
    </div>
</div>
@endsection
