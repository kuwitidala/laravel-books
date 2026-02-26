@extends('layouts.app')

@section('title', 'Книжный дом')

@section('content')
<section class="content">
        <main class="book-detail-page">
            <div class="book-detail-container">

                <div class="book-image">
                <img src="{{ asset('images/' . $book->image) }}" alt="{{ $book->title }}">
                </div>

                <div class="book-info">
                    <h2 class="book-title-detail">{{ $book->name }}</h2>
                    <p class="book-description">
                        {{ $book->description }}
                    </p>
                    <ul class="book-meta">
                        <li><strong>Количество страниц:</strong> {{ $book->pages }}</li>
                        <li><strong>Издательство:</strong> {{ $book->publisher }}</li>
                        <li><strong>Возрастное ограничение:</strong> {{ $book->age }}</li>
                        <li><strong>Автор:</strong> {{ $book->author }}</li>
                        <li><strong>Жанры:</strong> {{ $book->genre }}</li>
                    </ul>
                </div>

                <div class="book-buy">
                <div class="buy-box">
                    <p class="book-price-detail">{{ $book->price }} ₽</p>
                    <form action="{{ route('cart.add', $book->id) }}" method="POST">
                        @csrf
                        <button type="submit" class="buy-btn" onclick="return alert('книга доабвлена в корзину')">Купить</button>
                    </form>
                </div>
                </div>

            </div>
        </main>
    </section>
@endsection