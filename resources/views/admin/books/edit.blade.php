@extends('layouts.app')

@section('title', 'Редактировать книгу')

@section('content')
<section class="content">
    <h1>Редактировать книгу</h1>

    <form action="{{ route('admin.books.update', $book->id) }}" method="POST" enctype="multipart/form-data" class="book-admin-edit">
        @csrf
        @method('PUT')

        <input type="text" name="name" placeholder="Название книги" value="{{ $book->name }}" required>
        <input type="text" name="author" placeholder="Автор" value="{{ $book->author }}" required>
        <input type="number" name="price" placeholder="Цена" value="{{ $book->price }}" required>
        <textarea name="description" placeholder="Описание">{{ $book->description }}</textarea>
        <input type="file" name="image" placeholder="Ссылка на изображение">
        <input type="text" name="publisher" placeholder="Издательство" value="{{ $book->publisher }}">
        <input type="number" name="pages" placeholder="Количество страниц" value="{{ $book->pages }}">
        <input type="text" name="age" placeholder="Возрастное ограничение" value="{{ $book->age }}">
        <input type="text" name="genre" placeholder="Жанр" value="{{ $book->genre }}">
        <input type="text" name="category" placeholder="Категория" value="{{ $book->category }}">

        <button type="submit" class="book-admin-edit-button" >Сохранить изменения</button>
    </form>
</section>
@endsection