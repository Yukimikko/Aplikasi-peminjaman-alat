<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sistem Peminjaman Alat</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <style>
        body {
            background: linear-gradient(135deg, #000000 0%, #1a1a1a 50%, #2c2c2c 100%);
            min-height: 100vh;
            color: #ffffff;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }
        
        .glass-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(255, 255, 255, 0.1);
        }
        
        .glass-input {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }
        
        .glass-input:focus {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.4);
            outline: none;
        }
        
        .glass-button {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }
        
        .glass-button:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: scale(1.02);
        }
        
        .fade-in {
            animation: fadeIn 0.5s ease-in;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body class="font-sans antialiased flex items-center justify-center min-h-screen">
    <div class="w-full max-w-md mx-auto p-6">
        @if(session('status'))
            <div class="glass-card rounded-lg p-4 mb-6 border-green-500 border-opacity-30 fade-in">
                <p class="text-green-400">{{ session('status') }}</p>
            </div>
        @endif
        
        <div class="glass-card rounded-lg p-8 fade-in">
            <div class="text-center mb-8">
                <h1 class="text-3xl font-bold text-white mb-2">Sistem Peminjaman Alat</h1>
                <p class="text-gray-400">Silakan login untuk melanjutkan</p>
            </div>
            
            <form method="POST" action="{{ route('login') }}">
                @csrf
                
                <div class="mb-6">
                    <label class="block text-white text-sm font-medium mb-2">Email</label>
                    <input 
                        type="email" 
                        name="email" 
                        class="glass-input w-full px-4 py-3 rounded-lg text-white placeholder-gray-400" 
                        placeholder="Masukkan email"
                        value="{{ old('email') }}"
                        required 
                        autofocus 
                        autocomplete="username"
                    >
                    @error('email')
                        <p class="text-red-400 text-sm mt-1">{{ $message }}</p>
                    @enderror
                </div>
                
                <div class="mb-6">
                    <label class="block text-white text-sm font-medium mb-2">Password</label>
                    <input 
                        type="password" 
                        name="password" 
                        class="glass-input w-full px-4 py-3 rounded-lg text-white placeholder-gray-400" 
                        placeholder="Masukkan password"
                        required 
                        autocomplete="current-password"
                    >
                    @error('password')
                        <p class="text-red-400 text-sm mt-1">{{ $message }}</p>
                    @enderror
                </div>
                
                <div class="flex items-center justify-between mb-6">
                    <label class="flex items-center">
                        <input type="checkbox" name="remember" class="rounded border-gray-300 bg-transparent">
                        <span class="ml-2 text-sm text-gray-400">Ingat saya</span>
                    </label>
                    
                    @if (Route::has('password.request'))
                        <a href="{{ route('password.request') }}" class="text-sm text-blue-400 hover:text-blue-300">
                            Lupa password?
                        </a>
                    @endif
                </div>
                
                <button type="submit" class="glass-button w-full px-4 py-3 rounded-lg bg-blue-500 bg-opacity-20 text-white hover:bg-blue-500 hover:bg-opacity-30 font-medium">
                    Login
                </button>
            </form>
            
            <div class="mt-8 text-center">
                <p class="text-gray-400 text-sm mb-2">
                    🎯 Akun Demo Tersedia:
                </p>
                <div class="space-y-1 text-xs">
                    <div class="text-white">
                        <span class="text-blue-400">Admin:</span> admin@admin.com / password
                    </div>
                    <div class="text-white">
                        <span class="text-purple-400">Super Admin:</span> super@admin.com / password
                    </div>
                    <div class="text-white">
                        <span class="text-green-400">User:</span> user@user.com / password
                    </div>
                    <div class="text-white">
                        <span class="text-green-400">User:</span> john@user.com / password
                    </div>
                    <div class="text-white">
                        <span class="text-green-400">User:</span> jane@user.com / password
                    </div>
                    <div class="text-white">
                        <span class="text-green-400">User:</span> budi@user.com / password
                    </div>
                    <div class="text-white">
                        <span class="text-green-400">User:</span> siti@user.com / password
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
