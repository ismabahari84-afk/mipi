<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Admin Panel') — E-Learning</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="bg-gray-100 font-sans">

<div class="flex min-h-screen">

    {{-- SIDEBAR --}}
    <aside class="w-64 bg-gradient-to-b from-gray-900 via-gray-800 to-blue-900 text-white flex flex-col fixed h-screen z-50 shadow-xl">
        <div class="px-6 py-6 border-b border-white/10 text-center">
            <h3 class="text-lg font-bold text-red-400 tracking-widest">🎓 E-LEARNING</h3>
            <p class="text-xs text-white/40 mt-1">Admin Panel</p>
        </div>

        <nav class="flex-1 py-4 overflow-y-auto">
            <p class="text-xs uppercase tracking-widest text-white/30 px-5 pt-3 pb-1">Dashboard</p>
            <a href="{{ route('admin.dashboard') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>🏠</span> Dashboard
            </a>

            <p class="text-xs uppercase tracking-widest text-white/30 px-5 pt-5 pb-1">Video Pembelajaran</p>
            <a href="{{ route('admin.learning.index') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/learning-materials') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>📚</span> Daftar Materi
            </a>
            <a href="{{ route('admin.learning.create') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/upload-learning') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>📤</span> Upload Materi
            </a>

            <p class="text-xs uppercase tracking-widest text-white/30 px-5 pt-5 pb-1">Menu E-Learning</p>
            <a href="{{ route('admin.packages.index') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/packages') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>📦</span> Daftar Packages
            </a>


            {{-- SERTIFIKASI --}}
            <p class="text-xs uppercase tracking-widest text-white/30 px-5 pt-5 pb-1">Sertifikasi</p>
            <a href="{{ route('admin.sertifikasi.index') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/sertifikasi') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>🏆</span> Data Sertifikasi
            </a>
            <a href="{{ route('admin.sertifikasi.create') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/sertifikasi/create') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>➕</span> Tambah Sertifikasi
            </a>

            <p class="text-xs uppercase tracking-widest text-white/30 px-5 pt-5 pb-1">Pengguna</p>
            <a href="{{ route('admin.users.index') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/users*') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>👥</span> Data Pengguna
            </a>
            <a href="{{ route('admin.users.create') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/users/create') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>➕</span> Tambah Pengguna
            </a>

            <p class="text-xs uppercase tracking-widest text-white/30 px-5 pt-5 pb-1">Pembayaran</p>
            <a href="{{ route('admin.payments.index') }}"
               class="flex items-center gap-3 px-5 py-3 text-sm text-white/70 hover:bg-red-500/20 hover:text-white border-l-4 {{ request()->is('admin/payments*') ? 'border-red-400 bg-red-500/15 text-white' : 'border-transparent' }} transition">
                <span>💳</span> Manajemen Pembayaran
            </a>
        </nav>

        <div class="px-5 py-4 border-t border-white/10 text-xs text-white/30 text-center">
            &copy; {{ date('Y') }} E-Learning App
        </div>
    </aside>

    {{-- MAIN --}}
    <div class="ml-64 flex-1 flex flex-col min-h-screen">
        {{-- TOPBAR --}}
        <header class="bg-white shadow-sm sticky top-0 z-40 px-8 py-4 flex items-center justify-between">
            <h4 class="text-lg font-semibold text-gray-800">@yield('page-title', 'Dashboard')</h4>
            <div class="flex items-center gap-3">
                @if(session('success'))
                    <span class="text-sm text-green-600 font-medium">✅ {{ session('success') }}</span>
                @endif
                <span class="bg-red-500 text-white text-xs font-bold px-3 py-1 rounded-full">Admin</span>
            </div>
        </header>

        {{-- CONTENT --}}
        <main class="flex-1 p-8">
            @if($errors->any())
                <div class="mb-6 bg-red-50 border border-red-200 text-red-700 rounded-xl px-5 py-4">
                    <p class="font-semibold mb-1">❌ Terjadi kesalahan:</p>
                    <ul class="list-disc pl-5 text-sm space-y-1">
                        @foreach($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif
            @yield('content')
        </main>
    </div>

</div>

</body>
</html>
