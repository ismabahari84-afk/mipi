@extends('layouts.admin')

@section('title', 'Upload Materi Speaking')
@section('page-title', 'Upload Materi Speaking')

@section('content')

<div style="max-width: 700px;">

    @if(session('success'))
        <div class="alert alert-success">
            ✅ {{ session('success') }}
        </div>
    @endif

    @if($errors->any())
        <div class="alert alert-danger">
            <div>
                ❌ <strong>Terjadi kesalahan:</strong>
                <ul style="margin-top:8px; padding-left:20px;">
                    @foreach($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        </div>
    @endif

    <div class="card">
        <div class="card-header">
            <h5>📤 Form Upload Materi</h5>
            <a href="{{ url('/admin/materials') }}" class="btn btn-secondary">
                ← Kembali ke Daftar
            </a>
        </div>
        <div class="card-body">
            <form method="POST" action="/admin/upload-speaking" enctype="multipart/form-data">
                @csrf

                <div class="form-group">
                    <label>Judul Materi <span style="color:red">*</span></label>
                    <input type="text" name="title" value="{{ old('title') }}"
                           placeholder="Contoh: Pengenalan Bahasa Inggris" required>
                </div>

                <div class="form-group">
                    <label>Deskripsi</label>
                    <textarea name="description" rows="4"
                              placeholder="Deskripsi singkat tentang materi ini...">{{ old('description') }}</textarea>
                </div>

                <div class="form-group">
                    <label>File Video <span style="color:red">*</span></label>
                    <input type="file" name="video" accept="video/mp4,video/mov,video/avi" required>
                    <small style="color:#aaa; font-size:12px;">Format: MP4, MOV, AVI</small>
                </div>

                <div class="form-group">
                    <label>File PDF <span style="color:#aaa">(opsional)</span></label>
                    <input type="file" name="pdf" accept="application/pdf">
                    <small style="color:#aaa; font-size:12px;">Format: PDF</small>
                </div>

                <div style="display:flex; gap:10px; margin-top:10px;">
                    <button type="submit" class="btn btn-primary">
                        📤 Upload Materi
                    </button>
                    <a href="{{ url('/admin/materials') }}" class="btn btn-secondary">
                        Batal
                    </a>
                </div>

            </form>
        </div>
    </div>

</div>

@endsection
