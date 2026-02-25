@extends('layouts.app')

@section('title', 'Daftar Pengembalian')

@section('content')
<div class="space-y-6">
    <!-- Header -->
    <div class="glass-card p-6 flex justify-between items-center">
        <div>
            <h2 class="text-2xl font-bold text-white mb-2">Daftar Pengembalian</h2>
            <p class="text-gray-400">Kelola data pengembalian alat</p>
        </div>
        <a href="{{ route('admin.pengembalian.create') }}" class="btn-primary">
            <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0v6m0 0v6m0-6h6m-6 0h6"></path>
            </svg>
            Tambah Pengembalian
        </a>
    </div>

    <!-- Search & Filter -->
    <div class="glass-card p-6">
        <form method="GET" action="{{ route('admin.pengembalian.index') }}" class="flex flex-wrap gap-4">
            <div class="flex-1 min-w-64">
                <input type="text" name="search" placeholder="Cari pengembalian..." 
                       class="glass-input w-full px-4 py-3 rounded-lg text-white placeholder-gray-400"
                       value="{{ request('search') }}">
            </div>
            <div class="flex gap-4">
                <select name="kondisi" class="glass-input px-4 py-3 rounded-lg text-white">
                    <option value="">Semua Kondisi</option>
                    <option value="baik" {{ request('kondisi') == 'baik' ? 'selected' : '' }}>Baik</option>
                    <option value="rusak_ringan" {{ request('kondisi') == 'rusak_ringan' ? 'selected' : '' }}>Rusak Ringan</option>
                    <option value="rusak_berat" {{ request('kondisi') == 'rusak_berat' ? 'selected' : '' }}>Rusak Berat</option>
                    <option value="hilang" {{ request('kondisi') == 'hilang' ? 'selected' : '' }}>Hilang</option>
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

    <!-- Pengembalian Table -->
    <div class="glass-card p-10">
        @if($pengembalian->count() > 0)
            <div class="overflow-x-auto">
                <table class="min-w-full">
                    <thead>
                        <tr class="border-b border-gray-900/50">
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">ID</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Peminjaman</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Peminjam</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Alat</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Tanggal Dikembalikan</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Kondisi</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Denda</th>
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">Aksi</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-700/30">
                        @forelse ($pengembalian as $kembali)
                            <tr class="hover:bg-white/10 transition-colors duration-200">
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $kembali->id }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200 font-medium">
                                    #{{ $kembali->peminjaman->id }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $kembali->peminjaman->user->name }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $kembali->peminjaman->alat->nama_alat }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    {{ $kembali->tanggal_dikembalikan->format('d M Y') }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    @if($kembali->kondisi_setelah == 'baik')
                                        <span class="status-badge status-approved">Baik</span>
                                    @elseif($kembali->kondisi_setelah == 'rusak_ringan')
                                        <span class="status-badge status-pending">Rusak Ringan</span>
                                    @elseif($kembali->kondisi_setelah == 'rusak_berat')
                                        <span class="status-badge status-rejected">Rusak Berat</span>
                                    @elseif($kembali->kondisi_setelah == 'hilang')
                                        <span class="status-badge status-rejected">Hilang</span>
                                    @endif
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    Rp {{ number_format($kembali->denda, 2, ',', '.') }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
                                    <div class="flex space-x-2">
                                        <!-- Icon Detail -->
                                        <a href="{{ route('admin.pengembalian.show', $kembali->id) }}" 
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
                                <td colspan="8" class="px-6 py-8 text-center text-gray-400">
                                    <svg class="w-12 h-12 mx-auto mb-4 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 012-2v1a3 3 0 013-3h4a3 3 0 013 3v1a3 3 0 01-3 3H9z"></path>
                                    </svg>
                                    <p class="text-lg font-medium">Belum ada data pengembalian</p>
                                    <p class="text-sm text-gray-500 mt-2">Belum ada pengembalian alat yang dicatat.</p>
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <!-- Pagination -->
            @if($pengembalian->hasPages())
                <div class="mt-8 flex justify-center">
                    <div class="glass-card rounded-lg p-2 flex space-x-2">
                        {{ $pengembalian->links() }}
                    </div>
                </div>
            @endif
        @else
            <div class="text-center py-12">
                <svg class="w-24 h-24 text-gray-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 012-2v1a3 3 0 013-3h4a3 3 0 013 3v1a3 3 0 01-3 3H9z"></path>
                </svg>
                <h3 class="text-xl font-semibold text-white mb-2">Tidak Ada Pengembalian</h3>
                <p class="text-gray-400 mb-6">Belum ada data pengembalian alat. Silakan tambah pengembalian terlebih dahulu.</p>
                <a href="{{ route('admin.pengembalian.create') }}" class="btn-primary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0v6m0 0v6m0-6h6m-6 0h6"></path>
                    </svg>
                    Tambah Pengembalian Pertama
                </a>
            </div>
        @endif
    </div>
</div>
@endsection
