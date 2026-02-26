@extends('layouts.app')

@section('title', 'Заказы')

@section('content')

<section class="content">
    <div class="user-admin-list">
        <h2>Список заказов</h2>
        @foreach($orders as $order)
    <div style="border:1px solid #ccc; padding:15px; margin-bottom:20px;">

        <p><strong>Заказ №:</strong> {{ $order->id }}</p>
        <p><strong>Пользователь:</strong> {{ $order->user->name ?? 'Удалён' }}</p>
        <p><strong>Email:</strong> {{ $order->user->email ?? '-' }}</p>
        <p><strong>Адрес:</strong> {{ $order->address }}</p>
        <p><strong>Сумма:</strong> {{ $order->total }} ₽</p>
        <p><strong>Дата:</strong> {{ $order->created_at }}</p>

        <hr>

        <strong>Состав заказа:</strong>

        <ul>
            @foreach($order->items as $item)
                <li>
                    {{ $item->book->name ?? 'Книга удалена' }}
                    — {{ $item->quantity }} шт.
                    — {{ $item->price }} ₽
                </li>
            @endforeach
        </ul>

    </div>
@endforeach

@endsection
