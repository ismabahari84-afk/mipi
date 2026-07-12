@extends('layouts.admin')

@section('title', 'Daftar Materi Speaking')
@section('page-title', 'Video Pembelajaran')

@section('content')

{{-- STATS --}}
<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-icon red">🎬</div>
        <div class="stat-info">
            <h3>{{ $materials->count() }}</h3>
            <p>Total Materi</p>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon blue">📄</div>
        <div class="stat-info">
            <h3>{{ $materials->whereNotNull('pdf')->count() }}</h3>
            <p>Materi dengan PDF</p>
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-icon green">🎥</div>
        <div class="stat-info">
            <h3>{{ $materials->whereNotNull('video')->count() }}</h3>
            <p>Materi dengan Video</p>
        </div>
    </div>
</div>

{{-- HEADER CARD --}}
<div class="card">
    <div class="card-header">
        <h5>🎬 Daftar Materi Speaking</h5>
        <a href="{{ url('/admin/upload-speaking') }}" class="btn btn-primary">
            ➕ Upload Materi Baru
        </a>
    </div>
    <div class="card-body">

        @if($materials->isEmpty())
            <div class="no-data">
                <div class="icon">📭</div>
                <p>Belum ada materi yang diupload.</p>
                <br>
                <a href="{{ url('/admin/upload-speaking') }}" class="btn btn-primary">Upload Sekarang</a>
            </div>
        @else
            <div class="video-grid">
                @foreach($materials as $item)
                <div class="video-card">
                    <video controls preload="metadata">
                        <source src="{{ asset('storage/' . $item->video) }}" type="video/mp4">
                        Browser Anda tidak mendukung video.
                    </video>
                    <div class="video-card-body">
                        <h3>{{ $item->title }}</h3>
                        @if($item->description)
                            <p>{{ $item->description }}</p>
                        @endif
                    </div>
                    <div class="video-card-footer">
                        <span style="font-size:12px; color:#aaa;">
                            📅 {{ $item->created_at->format('d M Y') }}
                        </span>
                        @if($item->pdf)
                            <a href="{{ asset('storage/' . $item->pdf) }}" target="_blank" class="pdf-link">
                                📄 Lihat PDF
                            </a>
                        @else
                            <span style="font-size:12px; color:#ccc;">Tidak ada PDF</span>
                        @endif
                    </div>
                </div>
                @endforeach
            </div>
        @endif

    </div>
</div>

@endsection
