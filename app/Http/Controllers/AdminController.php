<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Book;
use App\Models\User;
use App\Models\Order;

class AdminController extends Controller
{
    public function index()
    {
        if (auth()->user()->role_id !== 1) {
            abort(403);
        }

        return view('admin.admin_panel');
    }
    public function books()
    {
        $books = Book::orderBy('id')->get();
        return view('admin.books.index', compact('books'));
    }

    public function users()
    {
        $users = User::orderBy('id')->get();
        return view('admin.users.index', compact('users'));
    }

    public function createBook()
    {
        return view('admin.books.create');
    }

    public function storeBook(Request $request)
    {
        $imageName = null;

        if ($request->hasFile('image')) {

            $file = $request->file('image');

            $imageName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME) . '_' . uniqid() . '.' . $file->getClientOriginalExtension();

            $file->move(public_path('images'), $imageName);
        }

        Book::create([
            'name' => $request->name,
            'author' => $request->author,
            'price' => $request->price,
            'image' => $imageName,
            'description' => $request->description ?? '',
            'pages' => $request->pages ?? 0,
            'publisher' => $request->publisher ?? '',
            'age' => $request->age ?? '',
            'genre' => $request->genre ?? '',
            'category' => $request->category ?? ''
        ]);

        return redirect('/admin/books')->with('success', 'Книга добавлена!');
    }

    public function editBook($id)
    {
        $book = Book::findOrFail($id);
        return view('admin.books.edit', compact('book'));
    }

    public function updateBook(Request $request, $id)
    {
        $book = Book::findOrFail($id);

        $book->update($request->only([
            'name','author','price','description','pages','age','genre','category','publisher'
        ]));

    
        if ($request->hasFile('image')) {

            if ($book->image && file_exists(public_path('images/' . $book->image))) {
                unlink(public_path('images/' . $book->image));
            }

            $file = $request->file('image');
            $imageName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME) . '_' . uniqid() . '.' . $file->getClientOriginalExtension();
            $file->move(public_path('images'), $imageName);
            $book->image = $imageName;
            $book->save();
        }

        return redirect('/admin/books')->with('success', 'Книга обновлена!');
    }

    public function deleteBook($id)
    {
        $book = Book::findOrFail($id);
        if ($book->image && file_exists(public_path('images/' . $book->image))) {
            unlink(public_path('images/' . $book->image));
        }
        $book->delete();

        return redirect('/admin/books')->with('success', 'Книга удалена!');
    }

    public function deleteUser($id)
    {
        $user = User::findOrFail($id);
        $user->delete();

        return redirect('/admin/users')->with('success', 'Удален!');
    }

    public function orders()
    {
        $orders = Order::with(['user', 'items.book'])
            ->orderBy('created_at', 'desc')
            ->get();

        return view('admin.orders.index', compact('orders'));
    }
}

