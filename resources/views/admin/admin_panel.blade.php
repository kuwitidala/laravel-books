@extends('layouts.app')

@section('title', 'Админ-панель')

@section('content')
<section class="content">
    <h1>Панель администратора</h1>
<form action="{{ route('logout') }}" method="POST">
                    @csrf
                    <button type="submit" class="logout-btn">Выйти</button>
                </form>
    <div class="admin-links">
        <a href="{{ route('admin.books') }}" class="admin-btn">Список книг</a>
        <a href="{{ route('admin.users') }}" class="admin-btn">Список пользователей</a>
        <a href="{{ route('admin.orders') }}" class="admin-btn">Список заказов</a>
        <a href="{{ route('admin.books.create') }}" class="admin-btn">Добавить новую книгу</a>
    </div>
</section>
@endsection