<?php

namespace App\Http\Controllers;

use App\Models\Book;
use Illuminate\Http\Request;

class CatalogController extends Controller
{
    public function index(Request $request)
    {
        $name = $request->get('q');
        $author = $request->get('author');
        $publisher = $request->get('publisher');

        $books = Book::query();
        if ($name) {
            $books->where('name', 'LIKE', "%{$name}%");
        }
        if ($author) {
            $books->where('author', 'LIKE', "%{$author}%");
        }
        if ($publisher) {
            $books->where('publisher', 'LIKE', "%{$publisher}%");
        }
        if ($request->age) {
        $books->whereIn('age', $request->age);
        }

        if ($request->genre) {
            $books->whereIn('genre', $request->genre);
        }

        if ($request->status) {
            $books->whereIn('status', $request->status);
        }

        $books = $books->get();

        $genres = Book::select('genre')->distinct()->get();
        $ages = Book::select('age')->distinct()->get();
        $statuses = Book::select('status')->distinct()->get();

        return view('catalog', compact(
            'books', 'genres', 'ages', 'statuses', 'name', 'author', 'publisher'
        ));
        }
    public function show($id)
    {
        $book = Book::findOrFail($id);
        return view('book', compact('book'));
    }
}