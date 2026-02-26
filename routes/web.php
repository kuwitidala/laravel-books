<?php

use Illuminate\Support\Facades\Route;

Route::get('/index', function () {
    return view('index');
});
Route::get('/catalog', function () {
    return view('catalog');
});
Route::get('/address', function () {
    return view('address');
});

use App\Http\Controllers\StockController;

Route::get('/stocks', [StockController::class, 'stocks']);

Route::get('/book', function () {
    return view('book');
});
Route::get('/auth', function () {
    return view('auth');
});
Route::get('/feedback', function () {
    return view('feedback');
});

use App\Http\Controllers\ProfileController;

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'show'])->name('profile.show');
    Route::put('/profile/{id}', [ProfileController::class, 'update'])->name('user.update');
});

Route::get('/regist', function () {
    return view('regist');
});
Route::get('/new', function () {
    return view('new');
});

Route::get('/order', function () {
    return view('order');
});
Route::get('/', function () {
    return view('welcome');
});


use App\Http\Controllers\CatalogController;

Route::get('/catalog', [CatalogController::class, 'index'])->name('catalog');

Route::get('/book/{id}', [CatalogController::class, 'show'])->name('book.show');


use App\Http\Controllers\CategoryController;

Route::get('/category/{category}', [CategoryController::class, 'show'])->name('category.show');

use App\Http\Controllers\HomeController;

Route::get('/', [HomeController::class, 'index'])->name('index');

use App\Http\Controllers\Auth\RegisterController;

Route::get('/regist', [RegisterController::class, 'show'])->name('regist.show');
Route::post('/regist', [RegisterController::class, 'store'])->name('regist.store');

use App\Http\Controllers\Auth\LoginController;

Route::get('/auth', [LoginController::class, 'show'])->name('auth.show');
Route::post('auth', [LoginController::class, 'store'])->name('auth.store');
Route::post('/logout', [LoginController::class, 'logout'])->name('logout');

use App\Http\Controllers\FeedbackController;

Route::get('/feedback', [FeedbackController::class, 'showForm'])->name('feedback.show');
Route::post('/feedback', [FeedbackController::class, 'store'])->name('feedback.store');

use App\Http\Controllers\AdminController;

Route::middleware(['auth'])->group(function () {
    Route::get('/admin', [AdminController::class, 'index'])->name('admin.index');
});

Route::middleware(['auth'])->group(function () {
    Route::get('/admin/books', [AdminController::class, 'books'])->name('admin.books');

    Route::get('/admin/users', [AdminController::class, 'users'])->name('admin.users');

    Route::get('/admin/books/create', [AdminController::class, 'createBook'])->name('admin.books.create');

    Route::post('/admin/books', [AdminController::class, 'storeBook'])->name('admin.books.store');

    Route::get('/admin/books/edit/{id}', [AdminController::class, 'editBook'])->name('admin.books.edit');

    Route::put('/admin/books/{id}', [AdminController::class, 'updateBook'])->name('admin.books.update');

    Route::delete('/admin/books/{id}', [AdminController::class, 'deleteBook'])->name('admin.books.delete');

    Route::delete('/admin/users/{id}', [AdminController::class, 'deleteUser'])->name('admin.users.delete');
    Route::get('/admin/orders', [AdminController::class, 'orders'])->name('admin.orders');

});

use App\Http\Controllers\CartController;

Route::middleware('auth')->group(function() {
    Route::get('/cart', [CartController::class, 'index'])->name('cart.index');
    Route::post('/cart/add/{book}', [CartController::class, 'add'])->name('cart.add');
    Route::put('/cart/update/{item}', [CartController::class, 'update'])->name('cart.update');
    Route::delete('/cart/remove/{item}', [CartController::class, 'remove'])->name('cart.remove');
});

use App\Http\Controllers\OrderController;

Route::middleware('auth')->group(function () {
    Route::post('/orders', [OrderController::class, 'store'])->name('orders.store');
    Route::get('/order', [OrderController::class, 'index'])->name('orders.index');
});