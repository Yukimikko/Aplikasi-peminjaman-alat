@extends('layouts.app')

@section('title', 'Edit Peminjaman')

@section('content')
<div class="space-y-6">
    <!-- Header -->
    <div class="glass-card p-6">
        <div class="flex items-center mb-6">
            <a href="{{ route('user.peminjaman.index') }}" class="text-gray-400 hover:text-white mr-4 transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
                </svg>
            </a>
            <div>
                <h2 class="text-2xl font-bold text-white mb-2">Edit Peminjaman</h2>
                <p class="text-gray-400">Perbarui data peminjaman alat</p>
            </div>
        </div>

        @if($errors->any())
            <div class="glass-card p-4 border-red-500 border-opacity-30 mb-6">
                <div class="flex items-center mb-2">
                    <svg class="w-5 h-5 text-red-400 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                    </svg>
                    <span class="text-red-400 font-medium">Terjadi kesalahan:</span>
                </div>
                <ul class="text-red-400 text-sm space-y-1">
                    @foreach($errors->all() as $error)
                        <li>• {{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <form action="{{ route('user.peminjaman.update', $peminjaman->id) }}" method="POST" class="space-y-6">
            @csrf
            @method('PUT')
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                    <label for="alat_id" class="block text-sm font-medium text-gray-300 mb-2">
                        Alat <span class="text-red-400">*</span>
                    </label>
                    <select id="alat_id" name="alat_id" 
                            class="glass-input w-full px-4 py-3 rounded-lg text-white" required>
                        <option value="">Pilih Alat</option>
                        @foreach($alats as $alat)
                            <option value="{{ $alat->id }}" {{ $peminjaman->alat_id == $alat->id ? 'selected' : '' }}>
                                {{ $alat->nama_alat }} (Stok: {{ $alat->stok }})
                            </option>
                        @endforeach
                    </select>
                </div>
                <div>
                    <label for="tanggal_kembali" class="block text-sm font-medium text-gray-300 mb-2">
                        Tanggal Kembali <span class="text-red-400">*</span>
                    </label>
                    <input type="date" id="tanggal_kembali" name="tanggal_kembali" 
                           class="glass-input w-full px-4 py-3 rounded-lg text-white" 
                           value="{{ old('tanggal_kembali', $peminjaman->tanggal_kembali->format('Y-m-d')) }}" 
                           min="{{ $peminjaman->tanggal_pinjam->format('Y-m-d') }}" required>
                </div>
            </div>

            <div class="flex justify-end space-x-4">
                <a href="{{ route('user.peminjaman.index') }}" class="btn-secondary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
                    </svg>
                    Batal
                </a>
                <button type="submit" class="btn-primary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                    Update Peminjaman
                </button>
            </div>
        </form>
    </div>
</div>
@endsection
