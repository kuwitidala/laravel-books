<?php

namespace App\Http\Controllers;

use App\Models\Book;

class CategoryController extends Controller
{
    public function show($category)
    {
        $books = Book::where('category', $category)->get();
        return view('category', compact('books', 'category'));
    }
}