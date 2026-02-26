@extends('layouts.app')

@section('title', 'Книжный дом')

@section('content')
    <section class="content">
        <div class="slider">
            <div class="slides">
                <img src="{{ asset('images/banner1.jpg') }}" alt="banner">
                <img src="{{ asset('images/banner2.png') }}" alt="banner">
            </div>
            <button class="btn prev">&#10094;</button>
            <button class="btn next">&#10095;</button>
        </div>
        <section>
            <div class="section-header">
                <h2>Новинки</h2>
                <a href="{{ route('category.show','Новинки') }}"><div class="view-all">Смотреть все</div></a>
            </div>

            <div class="books-row">
                @foreach($newBooks as $book)
                    <div class="book-card" >
                        <div class="book-info-catalog" onclick="location.href='{{ url('/book/'.$book->id) }}'">
                            <img src="{{ asset('images/' . $book->image) }}" alt="{{ $book->name }}">
                            <p class="book-price">{{ $book->price }} ₽</p>
                            <p class="book-title">{{ $book->name }}</p>
                            <p class="book-author">{{ $book->author }}</p>
                        </div>
                        <form action="{{ route('cart.add', $book->id) }}" method="POST">
                            @csrf
                            <button type="submit" class="buy-btn" onclick="return alert('книга доабвлена в корзину')">Купить</button>
                        </form>
                    </div>
                @endforeach
            </div>
        </section>
        <section>
            <div class="section-header">
                <h2>Распродажа</h2>
                <a href="{{ route('category.show','Распродажа') }}"><div class="view-all">Смотреть все</div></a>
            </div>

            <div class="books-row">
                @foreach($saleBooks as $book)
                    <div class="book-card" >
                        <div class="book-info-catalog" onclick="location.href='{{ url('/book/'.$book->id) }}'">
                            <img src="{{ asset('images/' . $book->image) }}" alt="{{ $book->name }}">
                            <p class="book-price">{{ $book->price }} ₽</p>
                            <p class="book-title">{{ $book->name }}</p>
                            <p class="book-author">{{ $book->author }}</p>
                        </div>
                        <form action="{{ route('cart.add', $book->id) }}" method="POST">
                            @csrf
                            <button type="submit" class="buy-btn" onclick="return alert('книга доабвлена в корзину')">Купить</button>
                        </form>
                    </div>
                @endforeach
            </div>
        </section>
    </section>
@endsection