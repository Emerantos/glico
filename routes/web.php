<?php

use Illuminate\Support\Facades\Route;

use Inertia\Inertia;

Route::get('/', function () {
    return Inertia::render('Auth/Login');
});

require __DIR__.'/auth.php';

Route::get('/', function () {
    return view('welcome');
});
