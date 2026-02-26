@extends('layouts.app')

@section('title', 'Добавить книгу')

@section('content')
<section class="content">
            <h1>Добавить книгу</h1>

            @if(session('success'))
                <p style="color:green">{{ session('success') }}</p>
            @endif

            <form action="{{ route('admin.books.store') }}" method="POST" enctype="multipart/form-data" class="book-admin-edit">
            @csrf
            <input type="text" name="name" placeholder="Название книги" required>
            <input type="text" name="author" placeholder="Автор" required>
            <input type="number" name="price" placeholder="Цена" required>
            <textarea name="description" placeholder="Описание"></textarea>
            <input type="file" name="image" placeholder="Ссылка на изображение">
            <input type="text" name="publisher" placeholder="издательство">
            <input type="number" name="pages" placeholder="Количество страниц">
            <input type="text" name="age" placeholder="Возрастное ограничение">
            <input type="text" name="genre" placeholder="Жанр">
            <input type="text" name="category" placeholder="Категория">
            <button type="submit" class="book-admin-edit-button">Добавить книгу</button>
        </form>
</section>
@endsection