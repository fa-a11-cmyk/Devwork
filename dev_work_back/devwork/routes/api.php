<?php

use Illuminate\Http\Request;
use App\Http\Controllers\Company;
use App\Http\Controllers\Notif;
use App\Http\Controllers\Admin;
use App\Http\Controllers\Offre;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\Condidat;
use App\Http\Controllers\API\PassportAuthController;
Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});
Route::prefix('Admin')
->controller(Admin::class)
->group(function () {
    Route::get('', 'index');
Route::post('', 'store');
   Route::get('{Id}', 'show');
    Route::put('{Id}', 'update');
   Route::delete('{Id}', 'destroy');
});
Route::prefix('Company')
->controller(Company::class)
->group(function () {
    Route::get('', 'index');
    Route::post('', 'store');
    Route::get('{Id}', 'show');
    Route::put('{Id}', 'update');
    Route::delete('{Id}', 'destroy');
});
Route::prefix('Condidat')
->controller(Condidat::class)
->group(function () {
    Route::get('', 'index');
    Route::post('', 'store');
    Route::get('{Id}', 'show');
    Route::put('{Id}', 'update');
    Route::delete('{Id}', 'destroy');
});
Route::prefix('Offre')
->controller(Offre::class)
->group(function () {
    Route::get('', 'index');
    Route::post('', 'store');
    Route::get('{Id}', 'show');
    Route::put('{Id}', 'update');
    Route::delete('{Id}', 'destroy');
});
Route::prefix('Notif')
->controller(Notif::class)
->group(function () {
    Route::get('', 'index');
    Route::post('', 'store');
    Route::get('{Id}', 'show');
    Route::put('{Id}', 'update');
    Route::delete('{Id}', 'destroy');
});
Route::post('register', [PassportAuthController::class, 'register']);
Route::post('login', [PassportAuthController::class, 'login']);
