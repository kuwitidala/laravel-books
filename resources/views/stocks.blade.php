@extends('layouts.app')

@section('title', 'Акции')

@section('content')
<section class="content">
        <main class="promotions-section">
            <h2 class="promotions-title">Акции</h2>
            <div class="promotions-row">
                @foreach ($stocks as $stock)
                <div class="promo-card">
                    <img src="{{$stock->img}}" alt="Акция 1">
                    <p class="promo-date">{{$stock->date}}</p>
                </div>
                @endforeach
            </div>
        </main>
    </section>
@endsection