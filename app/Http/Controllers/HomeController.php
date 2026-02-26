<?php
namespace App\Http\Controllers;

use App\Models\Book;

class HomeController extends Controller
{
    public function index()
    {
        $newBooks = Book::where('category', 'Новинки')->take(5)->get();

        $saleBooks = Book::where('category', 'Распродажа')->take(5)->get();

        return view('index', compact('newBooks', 'saleBooks'));
    }
}