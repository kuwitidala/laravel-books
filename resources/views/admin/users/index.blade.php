@extends('layouts.app')

@section('title', 'пользователи')

@section('content')

<section class="content">
    <div class="user-admin-list">
        <h2>Список пользователей</h2>
        <table border="1" cellpadding="5" cellspacing="0">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>email</th>
                    <th>имя</th>
                    <th>телефон</th>
                </tr>
            </thead>
            <tbody>
                @foreach($users as $user)
                <tr>
                    <td>{{ $user->id }}</td>
                    <td>{{ $user->email }}</td>
                    <td>{{ $user->name }}</td>
                    <td>{{ $user->phone }}</td>
                    <td>
                        <form action="{{ url('/admin/users/'.$user->id) }}" method="POST" style="display:inline">
                            @csrf
                            @method ('DELETE')
                            <button type="submit" onclick="return confirm('Удалить?')" class="cart-button">Удалить</button>
                        </form>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</section>
@endsection
