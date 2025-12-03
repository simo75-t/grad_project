<?php

use Illuminate\Support\Facades\Route;

Route::get('/citizen-home', function () {
    return view('citizen.index');
});
Route::get('/citizen/objection', function () {
    return view('citizen.objection');
})->name('citizen.objection');

