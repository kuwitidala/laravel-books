@extends('layouts.app')

@section('title', 'Адреса')

@section('content')
<section>
        <div class="map-container">
            <iframe src="https://yandex.ru/map-widget/v1/?um=constructor%3Aa47304ff81ebb75e7908249446424be70ced89290582ce4df29eb30c3ecb54a6&amp;source=constructor" width="100%" height="720" frameborder="0"></iframe>
        </div>
        <div class="city-list">
            <div class="city-group">
                <div class="letter">А</div>
                <ul>
                    <li>Астрахань</li>
                    <li>Архангельск</li>
                    <li>Анапа</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Б</div>
                <ul>
                    <li>Белгород</li>
                    <li>Барнаул</li>
                    <li>Брянск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">В</div>
                <ul>
                    <li>Воронеж</li>
                    <li>Волгоград</li>
                    <li>Владимир</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Г</div>
                <ul>
                    <li>Грозный</li>
                    <li>Геленджик</li>
                    <li>Гатчина</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Д</div>
                <ul>
                    <li>Дербент</li>
                    <li>Дзержинск</li>
                    <li>Домодедово</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Е</div>
                <ul>
                    <li>Екатеринбург</li>
                    <li>Елец</li>
                    <li>Ессентуки</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Ж</div>
                <ul>
                    <li>Жуковский</li>
                    <li>Железногорск</li>
                    <li>Жигулёвск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">З</div>
                <ul>
                    <li>Златоуст</li>
                    <li>Зеленоград</li>
                    <li>Зеленоградск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">И</div>
                <ul>
                    <li>Иваново</li>
                    <li>Ижевск</li>
                    <li>Иркутск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">К</div>
                <ul>
                    <li>Казань</li>
                    <li>Калуга</li>
                    <li>Кемерово</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Л</div>
                <ul>
                    <li>Липецк</li>
                    <li>Люберцы</li>
                    <li>Лабинск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">М</div>
                <ul>
                    <li>Москва</li>
                    <li>Магнитогорск</li>
                    <li>Мурманск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Н</div>
                <ul>
                    <li>Новосибирск</li>
                    <li>Нижний Новгород</li>
                    <li>Новороссийск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">О</div>
                <ul>
                    <li>Омск</li>
                    <li>Оренбург</li>
                    <li>Обнинск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">П</div>
                <ul>
                    <li>Пермь</li>
                    <li>Петрозаводск</li>
                    <li>Пятигорск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Р</div>
                <ul>
                    <li>Ростов-на-Дону</li>
                    <li>Рязань</li>
                    <li>Реутов</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">С</div>
                <ul>
                    <li>Санкт-Петербург</li>
                    <li>Самара</li>
                    <li>Саратов</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Т</div>
                <ul>
                    <li>Тюмень</li>
                    <li>Тула</li>
                    <li>Тверь</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">У</div>
                <ul>
                    <li>Уфа</li>
                    <li>Ульяновск</li>
                    <li>Ухта</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Ф</div>
                <ul>
                    <li>Феодосия</li>
                    <li>Фрязино</li>
                    <li>Фокино</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Х</div>
                <ul>
                    <li>Хабаровск</li>
                    <li>Химки</li>
                    <li>Холмск</li>
                </ul>
            </div>
            <div class="city-group">
                <div class="letter">Ц</div>
                <ul>
                    <li>Циолковский</li>
                    <li>Цимлянск</li>
                    <li>Цурупинск (Олешки)*</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Ч</div>
                <ul>
                    <li>Челябинск</li>
                    <li>Чита</li>
                    <li>Череповец</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Ш</div>
                <ul>
                    <li>Шахты</li>
                    <li>Шадринск</li>
                    <li>Шуя</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Щ</div>
                <ul>
                    <li>Щёлково</li>
                    <li>Щучье</li>
                    <li>Щигры</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Э</div>
                <ul>
                    <li>Элиста</li>
                    <li>Энгельс</li>
                    <li>Электросталь</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Ю</div>
                <ul>
                    <li>Юрга</li>
                    <li>Южно-Сахалинск</li>
                    <li>Южноуральск</li>
                </ul>
            </div>

            <div class="city-group">
                <div class="letter">Я</div>
                <ul>
                    <li>Ярославль</li>
                    <li>Якутск</li>
                    <li>Ялта</li>
                </ul>
            </div>

        </div>
    </section>
@endsection