<?php

use App\Http\Controllers\AdminController;

use Illuminate\Support\Facades\Route;

// ✅ صفحة تسجيل الدخول / الخروج
Route::get('/admin/login', [AdminController::class, 'showLogin'])->name('admin.login');
Route::post('/admin/login', [AdminController::class, 'login']);
Route::post('/admin/logout', [AdminController::class, 'logout'])->name('admin.logout');
Route::get('/admin', [AdminController::class, 'dashboard'])
    ->middleware('auth:admin')
    ->name('admin.dashboard');
// ✅ لوحة التحكم الرئيسية
Route::get('/admin', [AdminController::class, 'dashboard'])->name('admin.dashboard');
Route::delete('/{id}', [App\Http\Controllers\PoliceController::class, 'destroy'])->name('police.destroy');

// ✅ إدارة حسابات الشرطة




use App\Http\Controllers\PoliceController;

Route::prefix('admin/police')->group(function () {
    Route::get('/', [PoliceController::class, 'index'])->name('police.index');
    Route::get('/create', [PoliceController::class, 'create'])->name('police.create');
    Route::post('/', [PoliceController::class, 'store'])->name('police.store');
    Route::get('/{id}/edit', [PoliceController::class, 'edit'])->name('police.edit');
    Route::put('/{id}', [PoliceController::class, 'update'])->name('police.update');
    Route::delete('/{id}', [PoliceController::class, 'destroy'])->name('police.destroy');
    Route::patch('/{id}/toggle', [PoliceController::class, 'toggleStatus'])->name('police.toggle');
});



