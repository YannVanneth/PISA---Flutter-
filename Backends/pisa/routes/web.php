<?php

use App\Http\Controllers\AuthController;
use Illuminate\Support\Facades\Route;


Route::post('/auth/google', [AuthController::class, 'handleGoogleLogin']);
Route::post('/auth/facebook', [AuthController::class, 'handleFacebookLogin']);

Route::prefix('api')->group(function () {
    Route::get('/greeting', function () {
        return 'Hello World';
    });
});



