<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\LearningMaterialController;
use App\Http\Controllers\SertifikasiWebController;
use App\Http\Controllers\Admin\AdminWebPackageController;
use App\Http\Controllers\Admin\AdminPaymentController;
use App\Http\Controllers\Admin\AdminUserController;

Route::get('/', function () {
    return view('welcome');
});

// ==========================
// ADMIN ROUTES
// ==========================
Route::prefix('admin')->name('admin.')->group(function () {

    // Dashboard
    Route::get('/', [AdminController::class, 'dashboard'])->name('dashboard');

    // Learning Material
    Route::get('/learning-materials',  [LearningMaterialController::class, 'materials'])->name('learning.index');
    Route::get('/upload-learning',     [LearningMaterialController::class, 'create'])->name('learning.create');
    Route::post('/upload-learning',    [LearningMaterialController::class, 'storeWeb'])->name('learning.store');

    // Sertifikasi
    Route::get('/sertifikasi',         [SertifikasiWebController::class, 'index'])->name('sertifikasi.index');
    Route::get('/sertifikasi/create',  [SertifikasiWebController::class, 'create'])->name('sertifikasi.create');
    Route::post('/sertifikasi',        [SertifikasiWebController::class, 'store'])->name('sertifikasi.store');
    Route::delete('/sertifikasi/{id}', [SertifikasiWebController::class, 'destroy'])->name('sertifikasi.destroy');

    // Packages
    Route::get('/packages',                           [AdminWebPackageController::class, 'index'])->name('packages.index');
    Route::get('/packages/create',                    [AdminWebPackageController::class, 'create'])->name('packages.create');
    Route::post('/packages',                          [AdminWebPackageController::class, 'store'])->name('packages.store');
    Route::get('/packages/{id}/edit',                 [AdminWebPackageController::class, 'edit'])->name('packages.edit');
    Route::put('/packages/{id}',                      [AdminWebPackageController::class, 'update'])->name('packages.update');
    Route::delete('/packages/{id}',                   [AdminWebPackageController::class, 'destroy'])->name('packages.destroy');

    // Quiz
    Route::get('/packages/{id}/quiz',                 [AdminWebPackageController::class, 'quiz'])->name('packages.quiz');
    Route::post('/packages/{id}/quiz',                [AdminWebPackageController::class, 'storeQuiz'])->name('packages.quiz.store');
    Route::delete('/packages/{id}/quiz/{quizId}',     [AdminWebPackageController::class, 'destroyQuiz'])->name('packages.quiz.destroy');

    // Payments
    Route::get('/payments',                           [AdminPaymentController::class, 'index'])->name('payments.index');
    Route::get('/payments/{id}',                      [AdminPaymentController::class, 'show'])->name('payments.show');
    Route::patch('/payments/{id}/approve',            [AdminPaymentController::class, 'approve'])->name('payments.approve');
    Route::patch('/payments/{id}/reject',             [AdminPaymentController::class, 'reject'])->name('payments.reject');

    // Users
    Route::get('/users',                              [AdminUserController::class, 'index'])->name('users.index');
    Route::get('/users/create',                       [AdminUserController::class, 'create'])->name('users.create');
    Route::post('/users',                             [AdminUserController::class, 'store'])->name('users.store');
    Route::get('/users/{id}/edit',                    [AdminUserController::class, 'edit'])->name('users.edit');
    Route::put('/users/{id}',                         [AdminUserController::class, 'update'])->name('users.update');
    Route::delete('/users/{id}',                      [AdminUserController::class, 'destroy'])->name('users.destroy');

});

// ==========================
// ROUTE ALIAS (untuk backward compat)
// ==========================
// Dihapus karena bentrok dengan route group admin
