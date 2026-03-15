<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AprendicesController;
use App\Http\Controllers\AlternativaEtapaController;
use Illuminate\Support\Facades\Auth;



// Ruta inicial de la aplicacion
Route::get('/', function () {
    return view('home');
});

// Rutas de recursos
Route::resource('aprendices', AprendicesController::class);
Route::resource('centros', \App\Http\Controllers\CentrosController::class);
Route::resource('alternativas', AlternativaEtapaController::class);

// Ruta de prueba de vista
Route::get('/test-vista', function () {
    return view('alternativas.index', ['alternativas' => []]);
});

// Rutas de autenticación
Auth::routes();

// Dashboard
Route::get('/home', [App\Http\Controllers\HomeController::class, 'index'])->name('home');
