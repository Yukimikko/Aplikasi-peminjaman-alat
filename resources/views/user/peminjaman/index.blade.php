@extends('layouts.app')

@section('title', 'Peminjaman Saya')

@section('content')
<div class="space-y-5">
    <!-- Header -->
    <div class="glass-card p-6 flex justify-between items-center">
        <div>
            <h2 class="text-2xl font-bold text-white mb-2">Peminjaman Saya</h2>
            <p class="text-gray-400">Kelola data peminjaman alat</p>
        </div>
        <a href="{{ route('user.peminjaman.create') }}" class="btn-primary">
            Ajukan Peminjaman
        </a>
    </div>

    <!-- Search & Filter -->
    <div class="glass-card p-6">
        <form method="GET" action="{{ route('user.peminjaman.index') }}" class="flex flex-wrap gap-2">
            <div class="flex-1 min-w-64">
                <input type="text" name="search" placeholder="Cari peminjaman..." 
                       class="glass-input w-full px-4 py-3 rounded-lg text-white placeholder-gray-400"
                       value="{{ request('search') }}">
            </div>
            <div class="flex gap-4">
                <select name="status" class="glass-input px-4 py-3 rounded-lg text-white">
                    <option value="">Semua Status</option>
                    <option value="pending" {{ request('status') == 'pending' ? 'selected' : '' }}>Pending</option>
                    <option value="disetujui" {{ request('status') == 'disetujui' ? 'selected' : '' }}>Disetujui</option>
                    <option value="dikembalikan" {{ request('status') == 'dikembalikan' ? 'selected' : '' }}>Dikembalikan</option>
                    <option value="ditolak" {{ request('status') == 'ditolak' ? 'selected' : '' }}>Ditolak</option>
                </select>
                <button type="submit" class="btn-secondary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0m-6 6l6 6"></path>
                    </svg>
                    Cari
                </button>
            </div>
        </form>
    </div>

    <!-- Peminjaman Table -->
    <div class="glass-card p-10">
        @if($peminjaman->count() > 0)
            <div class="overflow-x-auto">
                <table class="min-w-full">
                    <thead>
                        <tr class="border-b border-gray-900/50">
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">ID</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Alat</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Tanggal Pinjam</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Tanggal Kembali</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Status</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Aksi</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-700/30">
                        @forelse ($peminjaman as $pinjam)
                            <tr class="hover:bg-white/10 transition-colors duration-200">
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $pinjam->id }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200 font-medium">
                                    {{ $pinjam->alat->nama_alat }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $pinjam->tanggal_pinjam->format('d M Y') }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $pinjam->tanggal_kembali->format('d M Y') }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    @if($pinjam->status == 'pending')
                                        <span class="status-badge status-pending">Pending</span>
                                    @elseif($pinjam->status == 'disetujui')
                                        <span class="status-badge status-approved">Disetujui</span>
                                    @elseif($pinjam->status == 'dikembalikan')
                                        <span class="status-badge status-returned">Dikembalikan</span>
                                    @else
                                        <span class="status-badge status-rejected">Ditolak</span>
                                    @endif
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    <div class="flex space-x-2">
                                        <!-- Icon Papan Tulis -->
                                        <a href="{{ route('user.peminjaman.show', $pinjam->id) }}" 
                                           class="text-blue-400 hover:text-blue-300 transition-colors">
                                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <rect x="3" y="4" width="18" height="12" rx="2" ry="2" stroke-width="2"></rect>
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                                      d="M8 20h8M12 16v4"></path>
                                            </svg>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="6" class="px-6 py-8 text-center text-gray-400">
                                    <svg class="w-12 h-12 mx-auto mb-4 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 012-2v1a3 3 0 013-3h4a3 3 0 013 3v1a3 3 0 01-3 3H9z"></path>
                                    </svg>
                                    <p class="text-lg font-medium">Belum ada data peminjaman</p>
                                    <p class="text-sm text-gray-500 mt-2">Silakan ajukan peminjaman alat yang Anda butuhkan.</p>
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <!-- Pagination -->
            <div class="mt-6 flex justify-center">
                {{ $peminjaman->links() }}
            </div>
        @else
            <div class="text-center py-12">
                <svg class="w-16 h-16 mx-auto mb-4 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 012-2v1a3 3 0 013-3h4a3 3 0 013 3v1a3 3 0 01-3 3H9z"></path>
                </svg>
                <h3 class="text-xl font-semibold text-white mb-2">Belum Ada Peminjaman</h3>
                <p class="text-gray-400 mb-6">Anda belum memiliki data peminjaman. Silakan ajukan peminjaman alat yang Anda butuhkan.</p>
                <a href="{{ route('user.peminjaman.create') }}" class="btn-primary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0v6m0 0v6m0-6h6m-6 0h6"></path>
                    </svg>
                    Ajukan Peminjaman Pertama
                </a>
            </div>
        @endif
    </div>
</div>
@endsection
