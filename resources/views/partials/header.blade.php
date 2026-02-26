<div class="wrapper">
<header>
        <div class="address">
            <div class="your-address"><svg xmlns="http://www.w3.org/2000/svg" 
                width="24" height="24" viewBox="0 0 24 24" 
                class="header-location__icon">
                <path d="M11.975 4.32a5.96 5.96 0 0 1 4.224 1.76 6.03 6.03 0 0 1 1.75
                4.246c0 2.664-1.467 4.994-2.879 6.627a18.5 18.5 0 0 1-2.597 
                2.462l-.184.139-.05.036-.013.01-.004.002-.002.001a.43.43 0 
                0 1-.491 0h-.002l-.004-.004-.014-.01-.233-.174a18.5 18.5 0 0 1-2.598-2.462C7.466 
                15.32 6 12.99 6 10.326c0-1.59.628-3.117 1.75-4.246a5.96 5.96 0 0 1 4.225-1.76m-.001 
                1a5 5 0 0 0-1.675.292l-.229.088a5 5 0 0 0-1.612 1.083h.001A5.03 5.03 0 0 
                0 7 10.327l.015.43c.145 2.136 1.35 4.074 2.62 5.543a17.5 17.5 0 0 0 1.845 
                1.83l.343.286.15.119c.133-.104.302-.238.495-.403v-.001l.487-.432q.72-.662 
                1.36-1.4c1.354-1.566 2.633-3.666 2.633-5.972a5.02 5.02 0 0 0-1.458-3.541 
                5 5 0 0 0-1.388-.984l-.224-.101a5 5 0 0 0-1.904-.38m0 1.84a3.134 3.134 0 
                1 1 0 6.269 3.134 3.134 0 0 1 0-6.27m0 1a2.134 2.134 0 1 0 0 4.268 2.134 
                2.134 0 0 0 0-4.268"></path></svg><p>Ижевск, Россия</p>
            </div>
            <div class="header-info">
                <a class="a-header shop" href="{{ url('/address') }}">Наши магазины</a>
                <a class="a-header stock" href="{{ url('/stocks') }}">Акции</a>
            </div>
        </div>
        <div class="top-menu">
            <div class="logo" onclick="location.href='{{ route('index') }}'">
                <img src="{{ asset('images/logo.jpg') }}" alt="logo">
            </div>
            <button class="catalog-btn" onclick="location.href='{{ url('/catalog') }}'">Каталог</button>
            <form class="search-form" action="{{route('catalog')}}" method GET>
                <input type="text" value="{{request('q')}}" name="q" placeholder="Поиск книги..." class="search-input">
                <button class="index-search" type="submit"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" class="search-form__icon-search">
                    <path d="M11 4.998a6 6 0 1 0 0 12 6 6 0 0 0 0-12m-8 6a8 8 0 1 1 14.135 5.135l2.744 2.744a1 1 0 0 1-1.414 1.414l-2.796-2.796A8 8 0 0 1 3 10.998"></path>
                </svg></button>
            </form>
            <div class="icon-buttons">
                <div class="icon-btn" 
                onclick="location.href='{{ auth()->check() ? (auth()->user()->role_id == 1 ? route('admin.index') : route('profile.show')) : route('auth.show') }}'">
                <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 40 40" class="header-controls__icon"><path d="M34.45 17.348a.79.79 0 0 0-.73-.1l-1.95.7c-.12-3.61-.84-6.05-2.21-7.42-2.13-2.13-6.25-3.18-9.49-1.41-3.26-1.9-7.48-.84-9.64 1.32-1.37 1.37-2.09 3.85-2.21 7.51l-1.95-.7a.8.8 0 0 0-1.07.75v9c0 .44.36.8.8.8s.8-.36.8-.8v-7.86l12.4 4.43v8.44c0 .44.36.8.8.8s.8-.36.8-.8v-8.44l6.48-2.31 5.91-2.11v7.86c0 .44.36.8.8.8s.8-.36.8-.8v-9c0-.26-.13-.5-.34-.65zm-14.46 4.8-6.2-2.21v-2.72c.08-.11.25-.3.56-.5.17-.09.37-.2.57-.31.11-.05.22-.1.35-.15 1.24-.45 2.23.16 2.29.2a.798.798 0 0 0 .88-1.33c-.03-.02-.38-.24-.91-.41.99-.77 1.8-1.68 2.44-2.79.64 1.16 1.48 2.09 2.5 2.88-.54.17-.88.39-.91.41-.37.25-.47.74-.22 1.11s.74.47 1.11.22c0 0 1.03-.65 2.28-.19.13.05.24.09.35.14.21.12.41.23.58.32.31.21.47.39.55.49v2.64l-6.2 2.21zm-2-3.15c0 .55-.45 1-1 1s-1-.45-1-1 .45-1 1-1 1 .45 1 1m6 0c0 .55-.45 1-1 1s-1-.45-1-1 .45-1 1-1 1 .45 1 1"></path></svg>
                    <span>
                        @auth
                            {{ auth()->user()->role_id == 1 ? 'Администратор' : auth()->user()->name }}
                        @else
                            Войти
                        @endauth
                    </span>
                </div>
                <div class="icon-btn" onclick="location.href='{{ auth()->check() ? url('/order') : route('auth.show') }}'"><span><svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 40 40" class="header-controls__icon"><path d="m31.31 12.76-11-4.5a.8.8 0 0 0-.61 0l-11 4.5c-.3.12-.5.42-.5.74v13c0 .33.2.62.5.74l11 4.5q.15.06.3.06c.1 0 .21-.02.3-.06l11-4.5c.3-.12.5-.42.5-.74v-13c0-.32-.2-.62-.5-.74zm-11.3-2.9 8.98 3.67-3.25 1.48s-.06-.05-.1-.06l-8.56-3.89zm0 7.76-8.98-4.08 4.05-1.66s.06.06.1.07l8.65 3.93-3.82 1.73zm-10.2-2.88 9.4 4.27V29.8l-9.4-3.85V14.73zm11 15.07V19.02l3.7-1.68v3.67c0 .44.36.8.8.8s.8-.36.8-.8v-4.39l4.1-1.86v11.22l-9.4 3.85z"></path></svg></span><span>Заказы</span></div>
                <div class="icon-btn" onclick="location.href='{{ auth()->check() ? url('/cart') : route('auth.show') }}'"><span><svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 40 40" class="header-controls__icon"><path d="M27.65 14.878a.15.15 0 0 0-.15-.15h-2.4v1.241a.85.85 0 1 1-1.7 0v-1.24h-6.8v1.24a.85.85 0 1 1-1.7 0v-1.24h-2.4a.15.15 0 0 0-.15.15v14.727c0 .083.067.15.15.15h15a.15.15 0 0 0 .15-.15zm-4.25-3.09c0-1.824-1.51-3.333-3.4-3.333-1.887 0-3.4 1.505-3.4 3.332v1.242h6.8zm1.7 1.24h2.4a1.85 1.85 0 0 1 1.85 1.85v14.728a1.85 1.85 0 0 1-1.85 1.85h-15a1.85 1.85 0 0 1-1.85-1.85V14.878a1.85 1.85 0 0 1 1.85-1.85h2.4v-1.24c0-2.794 2.301-5.032 5.1-5.032 2.805 0 5.1 2.245 5.1 5.031z"></path></svg></span><span>Корзина</span></div>
            </div>
        </div>
    </header>