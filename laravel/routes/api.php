<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\UserController;
use App\Http\Controllers\SpeakingController;
use App\Http\Controllers\LearningMaterialController;
use App\Http\Controllers\Api\SertifikasiController;
use App\Http\Controllers\PackageController;
use App\Http\Controllers\PaymentController;
use App\Http\Controllers\AuthController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');


Route::get('/sertifikasi', [SertifikasiController::class, 'index']);
Route::post('/sertifikasi', [SertifikasiController::class, 'store']);
// ==========================
// AUTH (untuk Flutter — menghasilkan Sanctum token)
// ==========================
Route::post('/auth/login',    [AuthController::class, 'login']);
Route::post('/auth/register', [AuthController::class, 'register']);
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/auth/logout', [AuthController::class, 'logout']);
    Route::get('/auth/me',      [AuthController::class, 'me']);
});

// ==========================
// USER (legacy)
// ==========================
Route::get('/users', [UserController::class, 'index']);
Route::post('/users', [UserController::class, 'store']);
Route::put('/users/{id}', [UserController::class, 'update']);
Route::delete('/users/{id}', [UserController::class, 'destroy']);
Route::post('/login', [UserController::class, 'login']);

// ==========================
// SPEAKING MATERIAL
// ==========================
Route::get('/speaking-materials', [SpeakingController::class, 'index']);
Route::post('/speaking-materials', [SpeakingController::class, 'store']);
Route::middleware('auth:sanctum')->post('/save-progress', [SpeakingController::class, 'saveProgress']);

// ==========================
// PACKAGES / MENU E-LEARNING
// ==========================
Route::get('/packages',                      [PackageController::class, 'index']);
Route::get('/packages/kategori/{kategori}',  function ($kategori) {
    $packages = \App\Models\Package::where('kategori', $kategori)
        ->orderBy('sort_order')->get();
    return response()->json(['success' => true, 'data' => $packages]);
});
Route::get('/packages/{id}',                 [PackageController::class, 'show']);

// ==========================
// LEARNING MATERIAL
// ==========================
Route::get('/learning-materials', [LearningMaterialController::class, 'index']);
Route::get('/learning-materials/{kategori}', [LearningMaterialController::class, 'byCategory']);
Route::post('/learning-materials', [LearningMaterialController::class, 'store']);
Route::middleware('auth:sanctum')->post('/learning-progress', [LearningMaterialController::class, 'saveProgress']);

// ==============================
// FILTER PER KATEGORI
// ==============================
Route::get('/speaking-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Speaking');
});

Route::get('/listening-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Listening');
});

Route::get('/reading-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Reading');
});

Route::get('/vocabulary-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Vocabulary');
});

Route::get('/grammar-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Grammar');
});

Route::get('/quiz-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Quiz');
});

Route::get('/daily-practice-materials', function () {
    return app(LearningMaterialController::class)->byCategory('Daily Practice');
});


// ── Check Access (tanpa auth — logic ada di controller) ──
Route::get('/check-access', [PaymentController::class, 'checkAccess']);

// ── Payments (butuh login) ────────────────────────────────
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/payments',                        [PaymentController::class, 'store']);
    Route::post('/payments/{id}/upload-proof',      [PaymentController::class, 'uploadProof']);
    Route::get('/payments/{id}/status',             [PaymentController::class, 'status']);
    Route::get('/my-payments',                      [PaymentController::class, 'myPayments']);
});
