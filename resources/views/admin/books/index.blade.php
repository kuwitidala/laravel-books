@extends('layouts.app')

@section('title', 'книги')

@section('content')

<section class="content">
    <div class="book-admin-list">
        <h2>Список книг</h2>

        <a href="{{ url('/admin/books/create') }}" class="add-book">Добавить книгу</a>

        <table border="1" cellpadding="5" cellspacing="0">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Название</th>
                    <th>Автор</th>
                    <th>Изображение</th>
                    <th>Цена</th>
                    <th>Действия</th>
                </tr>
            </thead>
            <tbody>
                @foreach($books as $book)
                <tr>
                    <td>{{ $book->id }}</td>
                    <td>{{ $book->name }}</td>
                    <td>{{ $book->author }}</td>
                    <td><img src="{{ asset('images/' . $book->image) }}" width="100"></td>
                    <td>{{ $book->price }}</td>
                    <td>
                        <a href="{{ url('/admin/books/edit/'.$book->id) }}" class="cart-button">Редактировать</a> |
                        <form action="{{ url('/admin/books/'.$book->id) }}" method="POST" style="display:inline">
                            @csrf
                            @method ('DELETE')
                            <button type="submit" onclick="return confirm('Удалить эту книгу?')" class="cart-button">Удалить</button>
                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</section>
@endsection
