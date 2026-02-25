@extends('layouts.app')

@section('title', 'Laporan Peminjaman')

@section('content')
<div class="space-y-6">
    <!-- Header -->
    <div class="glass-card p-6">
        <div class="flex items-center justify-between">
            <div class="flex items-center space-x-4">
                <a href="{{ route('admin.laporan.index') }}" 
                   class="p-2 rounded-lg bg-gray-800/50 hover:bg-gray-700/50 transition-all duration-200">
                    <svg class="w-5 h-5 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                              d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                    </svg>
                </a>
                <div>
                    <h1 class="text-2xl font-bold text-white">Laporan Peminjaman</h1>
                    <p class="text-gray-400 text-sm">Data lengkap peminjaman alat</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter & Search -->
    <div class="glass-card p-6">
        <form method="GET" action="{{ route('admin.laporan.peminjaman') }}" class="flex flex-wrap gap-4">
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
                <select name="user_id" class="glass-input px-4 py-3 rounded-lg text-white">
                    <option value="">Semua User</option>
                    @foreach(\App\Models\User::all() as $user)
                        <option value="{{ $user->id }}" 
                                {{ request('user_id') == $user->id ? 'selected' : '' }}>
                            {{ $user->name }}
                        </option>
                    @endforeach
                </select>
                <input type="date" name="tanggal_mulai" 
                       value="{{ request('tanggal_mulai') }}"
                       class="glass-input px-4 py-3 rounded-lg text-white"
                       placeholder="Tanggal Mulai">
                <input type="date" name="tanggal_selesai" 
                       value="{{ request('tanggal_selesai') }}"
                       class="glass-input px-4 py-3 rounded-lg text-white"
                       placeholder="Tanggal Selesai">
                <button type="submit" class="btn-secondary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0m-6 6l6 6"></path>
                    </svg>
                    Filter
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
                            <th class="px-6 py-4 text-left text-xs font-medium text-gray-700 uppercase tracking-wider bg-gray-900/80">User</th>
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
                                    {{ $pinjam->user->name }}
                                </td>
                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-200">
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
                                        <!-- Icon Detail -->
                                        <a href="{{ route('admin.peminjaman.show', $pinjam->id) }}" 
                                           class="text-blue-400 hover:text-blue-300 transition-colors">
                                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <rect x="3" y="4" width="18" height="12" rx="2" ry="2" stroke-width="2"></rect>
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                                      d="M8 20h8M12 16v4"></path>
                                            </svg>
                                        </a>
                                        <!-- Icon Approve -->
                                        @if($pinjam->status == 'pending')
                                            <a href="{{ route('admin.peminjaman.approve', $pinjam->id) }}" 
                                               class="text-green-400 hover:text-green-300 transition-colors"
                                               title="Approve peminjaman">
                                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                                                </svg>
                                            </a>
                                        @endif
                                        <!-- Icon Reject -->
                                        @if($pinjam->status == 'pending')
                                            <a href="{{ route('admin.peminjaman.reject', $pinjam->id) }}" 
                                               class="text-red-400 hover:text-red-300 transition-colors"
                                               title="Reject peminjaman">
                                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                                                </svg>
                                            </a>
                                        @endif
                                    </div>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="7" class="px-6 py-8 text-center text-gray-400">
                                    <svg class="w-12 h-12 mx-auto mb-4 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 012-2v1a3 3 0 013-3h4a3 3 0 013 3v1a3 3 0 01-3 3H9z"></path>
                                    </svg>
                                    <p class="text-lg font-medium">Belum ada data peminjaman</p>
                                    <p class="text-sm text-gray-500 mt-2">Belum ada data peminjaman yang tersedia.</p>
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <!-- Pagination -->
            @if($peminjaman instanceof \Illuminate\Contracts\Pagination\Paginator)
                <div class="mt-8 flex justify-center">
                    <div class="glass-card rounded-lg p-2 flex space-x-2">
                        {{ $peminjaman->links() }}
                    </div>
                </div>
            @endif
        @else
            <div class="text-center py-12">
                <svg class="w-24 h-24 text-gray-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0V5a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 012-2v1a3 3 0 013-3h4a3 3 0 013 3v1a3 3 0 01-3 3H9z"></path>
                </svg>
                <h3 class="text-xl font-semibold text-white mb-2">Tidak Ada Data Peminjaman</h3>
                <p class="text-gray-400 mb-6">Belum ada data peminjaman. Silakan tambah peminjaman terlebih dahulu.</p>
                <a href="{{ route('admin.peminjaman.create') }}" class="btn-primary">
                    <svg class="w-5 h-5 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0v6m0 0v6m0-6h6m-6 0h6"></path>
                    </svg>
                    Tambah Peminjaman Pertama
                </a>
            </div>
        @endif
    </div>
</div>
@endsection
