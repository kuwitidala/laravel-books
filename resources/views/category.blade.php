@extends('layouts.app')

@section('title', $category)

@section('content')
 <section class="content">
        <div class="catalog-wrapper">
        <main class="catalog-content">
            <h2>{{ucfirst($category)}}</h2>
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
@endsection