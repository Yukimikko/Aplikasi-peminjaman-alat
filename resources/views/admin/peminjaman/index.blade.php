@extends('layouts.app')

@section('title', 'Manajemen Peminjaman')

@section('content')
<div class="fade-in">
    <div class="flex justify-between items-center mb-8">
        <h1 class="text-3xl font-bold text-white">Manajemen Peminjaman</h1>
        <div class="flex space-x-4">
            <select class="glass-input px-4 py-2 rounded-lg text-white">
                <option value="">Semua Status</option>
                <option value="pending">Pending</option>
                <option value="disetujui">Disetujui</option>
                <option value="ditolak">Ditolak</option>
                <option value="dikembalikan">Dikembalikan</option>
            </select>
            <input type="text" placeholder="Cari peminjaman..." class="glass-input px-4 py-2 rounded-lg text-white placeholder-gray-400">
        </div>
    </div>
    
    <div class="glass-card rounded-lg overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full">
                <thead class="border-b border-white border-opacity-10">
                    <tr>
                        <th class="px-6 py-4 text-left text-white font-medium">ID</th>
                        <th class="px-6 py-4 text-left text-white font-medium">User</th>
                        <th class="px-6 py-4 text-left text-white font-medium">Alat</th>
                        <th class="px-6 py-4 text-left text-white font-medium">Tanggal Pinjam</th>
                        <th class="px-6 py-4 text-left text-white font-medium">Tanggal Kembali</th>
                        <th class="px-6 py-4 text-left text-white font-medium">Status</th>
                        <th class="px-6 py-4 text-left text-white font-medium">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($peminjaman as $pinjam)
                        <tr class="border-b border-white border-opacity-5 hover:bg-white hover:bg-opacity-5 transition-colors">
                            <td class="px-6 py-4 text-white">{{ $pinjam->id }}</td>
                            <td class="px-6 py-4 text-white">{{ $pinjam->user->name }}</td>
                            <td class="px-6 py-4 text-white">{{ $pinjam->alat->nama_alat }}</td>
                            <td class="px-6 py-4 text-white">{{ $pinjam->tanggal_pinjam->format('d M Y') }}</td>
                            <td class="px-6 py-4 text-white">{{ $pinjam->tanggal_kembali->format('d M Y') }}</td>
                            <td class="px-6 py-4">
                                <span class="status-badge status-{{ $pinjam->status }}">
                                    {{ ucfirst($pinjam->status) }}
                                </span>
                            </td>
                            <td class="px-6 py-4">
                                <div class="flex space-x-2">
                                    <a href="{{ route('admin.peminjaman.show', $pinjam->id) }}" class="glass-button px-3 py-1 rounded text-white text-sm hover:bg-white hover:bg-opacity-20">
                                        Detail
                                    </a>
                                    
                                    @if($pinjam->status === 'pending')
                                        <a href="{{ route('admin.peminjaman.approve', $pinjam->id) }}" class="glass-button px-3 py-1 rounded bg-green-500 bg-opacity-20 text-white text-sm hover:bg-green-500 hover:bg-opacity-30">
                                            Setujui
                                        </a>
                                        <a href="{{ route('admin.peminjaman.reject', $pinjam->id) }}" class="glass-button px-3 py-1 rounded bg-red-500 bg-opacity-20 text-white text-sm hover:bg-red-500 hover:bg-opacity-30">
                                            Tolak
                                        </a>
                                    @endif
                                    
                                    @if($pinjam->status === 'disetujui')
                                        <a href="{{ route('admin.pengembalian.create', $pinjam->id) }}" class="glass-button px-3 py-1 rounded bg-blue-500 bg-opacity-20 text-white text-sm hover:bg-blue-500 hover:bg-opacity-30">
                                            Input Pengembalian
                                        </a>
                                    @endif
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7" class="px-6 py-12 text-center text-gray-400">
                                <svg class="w-16 h-16 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
                                </svg>
                                <p>Belum ada data peminjaman</p>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
    
    @if($peminjaman->hasPages())
        <div class="mt-8 flex justify-center">
            <div class="glass-card rounded-lg p-2 flex space-x-2">
                {{ $peminjaman->links() }}
            </div>
        </div>
    @endif
</div>
@endsection
