@extends('layouts.app')

@section('title', 'Каталог')

@section('content')
    <section class="content">
            <div class="catalog-wrapper">
        <aside class="filters">

            <h3>Фильтры</h3>

            <div class="filter-block">
                <label>Поиск по автору</label>
                <form class="catalog-filter"  action ="{{route('catalog')}}" method = "GET" >
                    <input type="text" placeholder="Автор" name="author">
                    <button class="index-search" type="submit"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" class="search-form__icon-search">
                        <path d="M11 4.998a6 6 0 1 0 0 12 6 6 0 0 0 0-12m-8 6a8 8 0 1 1 14.135 5.135l2.744 2.744a1 1 0 0 1-1.414 1.414l-2.796-2.796A8 8 0 0 1 3 10.998"></path>
                    </svg></button>
                </form>
            </div>

            <div class="filter-block">
                <label>Поиск по издательству</label>
                <form class="catalog-filter" action ="{{route('catalog')}}" method = "GET">
                    <input type="text" placeholder="Издательство" name = "publisher">
                    <button class="index-search" type="submit"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" class="search-form__icon-search">
                        <path d="M11 4.998a6 6 0 1 0 0 12 6 6 0 0 0 0-12m-8 6a8 8 0 1 1 14.135 5.135l2.744 2.744a1 1 0 0 1-1.414 1.414l-2.796-2.796A8 8 0 0 1 3 10.998"></path>
                    </svg></button>
                </form>
            </div>
            <form action ="{{route('catalog')}}" method = "GET" >
            <div class="filter-block">
                <label>Возрастное ограничение</label>
                <div class="checkbox-list">
                    @foreach($ages as $a)
                    <label>
                        <input type="checkbox" name="age[]" value="{{ $a->age }}"
                            {{ in_array($a->age, (array)request('age')) ? 'checked' : '' }}>
                        {{ $a->age }}
                    </label>
                    @endforeach
                </div>
            </div>
            
            <div class="filter-block">
                <label>Жанры</label>
                <div class="checkbox-list scroll">
                    @foreach($genres as $g)
                        <label>
                            <input type="checkbox" name="genre[]" value="{{ $g->genre }}"
                                {{ in_array($g->genre, (array)request('genre')) ? 'checked' : '' }}>
                            {{ $g->genre }}
                        </label>
                    @endforeach
                </div>
            </div>

            <div class="filter-block">
                <label>Статус</label>
                <div class="checkbox-list">
                    @foreach($statuses as $s)
                        <label>
                            <input type="checkbox" name="status[]" value="{{ $s->status }}"
                                {{ in_array($s->status, (array)request('status')) ? 'checked' : '' }}>
                            {{ $s->status }}
                        </label>
                    @endforeach
                </div>
            </div>
            <button class="apply" type="submit">Применить</button>
            </form>
        </aside>
        <main class="catalog-content">

            <h2>
            Каталог книг
            @if($name) - результаты поиска по названию: "{{ $name }}" @endif
            @if($author) - результаты поиска по автору: "{{ $author }}" @endif
            @if($publisher) - результаты поиска по издательству: "{{ $publisher }}" @endif
            </h2>
            @if($books->isEmpty())
                <p>Книг не найдено</p>
            @else
            <div class="books-row">
                    @foreach($books as $book)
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

        </main>
    </div>
    </section>  
@endif
@endsection