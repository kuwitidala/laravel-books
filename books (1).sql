-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Фев 25 2026 г., 23:34
-- Версия сервера: 8.0.19
-- Версия PHP: 7.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `books`
--

-- --------------------------------------------------------

--
-- Структура таблицы `cart`
--

CREATE TABLE `cart` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `cart`
--

INSERT INTO `cart` (`id`, `user_id`, `book_id`, `quantity`, `created_at`, `updated_at`) VALUES
(22, 7, 16, 11, '2026-02-23 16:40:00', '2026-02-23 16:58:03'),
(23, 7, 3, 1, '2026-02-23 16:47:36', '2026-02-23 16:47:36'),
(25, 5, 1, 1, '2026-02-23 17:19:42', '2026-02-23 17:19:42');

-- --------------------------------------------------------

--
-- Структура таблицы `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `catalog`
--

CREATE TABLE `catalog` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `price` int NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `publisher` varchar(54) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pages` int DEFAULT NULL,
  `age` enum('0+','6+','12+','16+','18+') COLLATE utf8mb4_general_ci NOT NULL,
  `genre` varchar(54) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image` varchar(54) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `category` varchar(54) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('Эксклюзив','Предзаказ','Новинки') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `catalog`
--

INSERT INTO `catalog` (`id`, `name`, `author`, `price`, `description`, `publisher`, `pages`, `age`, `genre`, `image`, `category`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Перекресток Воронов', 'Анджей Сапковский', 799, 'Новая глава культовой саги «Ведьмак».\r\nРоман о молодых годах Геральта из Ривии.\r\nЦикл «Ведьмак» — классика жанра фэнтези.', 'АСТ', 320, '16+', 'Фэнтези', 'perekrestok-voronov.webp', 'Новинки', 'Новинки', NULL, NULL),
(2, 'Если все кошки в мире исчезнут', 'Гэнки Кавамура', 369, 'От какой вещи вы бы отказались, чтобы получить один день жизни? С таким вопросом сталкивается молодой почтальон из романа Гэнки Кавамуры. У героя обнаружили опухоль мозга четвёртой стадии, поэтому выбирать ему нужно прямо сейчас.', 'Эксмо', 224, '12+', 'История', 'esli-vse-koshki-ischeznut.webp', 'Распродажа', 'Эксклюзив', NULL, NULL),
(3, 'Атомные привычки', 'Джеймс Клир', 899, 'Может ли одна монетка сделать человека богатым? Конечно, нет, скажете вы. Но если добавить еще одну? И еще? И еще? В какой-то момент количество перейдет в качество. А теперь представьте, что одно крошечное изменение кардинально меняет всю жизнь. Звучит фантастически! Но, как и в случае с монетками, срабатывает эффект сложного процента. И вот уже маленькое, но регулярное действие привело к большим результатам. Атомные привычки – маленькие изменения, в которых скрыта огромная мощь! Вы давно пытаетесь измениться, но не получается. Не корите себя! Виноваты не вы, а система. Джеймс Клир развенчивает мифы о привычках, мотивации и силе воли. Опираясь на научные данные, результаты исследований, личный опыт и опыт успешных людей, он просто и понятно объясняет, как сделать хорошие привычки неизбежными, а вредные – невозможными. Без вариантов!', 'Питер', 304, '18+', ' Психология', 'atomnye-privycki.webp', 'Новинки', 'Новинки', NULL, NULL),
(4, 'Летний лагерь', 'Влад Райбер', 577, 'Новинка от Влада Райбера — мастера мистических и страшных рассказов для подростков и финалиста премии «Эксмо.Дебют». Его истории знакомы тысячам людей, а книги озвучивают на популярных ютуб-каналах, набирая миллионные просмотры!', 'Эксмо', 320, '16+', 'Фэнтези', 'letniy-lager.webp', 'Распродажа', 'Предзаказ', NULL, NULL),
(5, 'Если твоя память исчезнет', 'Гэнки Кавамура', 304, 'Если вы любите трогательные истории, которые наполняют смыслом и проливают свет на события нашей жизни, то книга от японского автора Гэнки Кавамуры не оставит вас равнодушными.\r\n', 'Эксмо', 384, '12+', 'Роман', 'esli-tvoya-pamyat-ischeznet.webp', 'Новинки', 'Предзаказ', NULL, NULL),
(6, 'Вечеринка в Хэллоуин', 'Агата Кристи', 329, 'Агата Кристи — самый публикуемый автор всех времен и народов после Шекспира. Тиражи ее книг уступают только тиражам его произведений и Библии. В мире продано больше миллиарда книг Кристи на английском языке и столько же — на других языках. Она автор восьмидесяти детективных романов и сборников рассказов, двадцати пьес, двух книг воспоминаний и шести психологических романов, написанных под псевдонимом Мэри Уэстмакотт. Ее персонажи Эркюль Пуаро и мисс Марпл навсегда стали образцовыми героями остросюжетного жанра.', 'Эксмо', 320, '16+', 'Детектив', 'vecherinka-v-halloween.webp', 'Распродажа', 'Новинки', NULL, NULL),
(7, 'Норвежский лес', 'Харуки Мураками', 371, 'Мураками собирался написать стопроцентный любовный роман. Но если это любовная история, то чья и с кем? Сюжет здесь тройной, но это не любовный треугольник. Ловушки и намеки, мистика и обыденность. Странная история, у каждого будет своя версия. Сколько читателей — столько и ответов.\r\n', 'Эксмо', 384, '16+', 'Роман', 'norvezhskiy-les.webp', 'Новинки', 'Предзаказ', NULL, NULL),
(8, 'Гарри Поттер и философский камень', 'Джоан Кэтлин Роулинг', 949, 'Книга, покорившая мир, эталон литературы для читателей всех возрастов, синоним успеха. Книга, сделавшая Джоан Роулинг самым читаемым писателем современности. Книга, ставшая культовой уже для нескольких поколений. «Гарри Поттер и Философский камень» - история начинается.', ' Махаон', 432, '6+', 'Фэнтези', 'harry-potter-i-filosofsky-kamen.webp', 'Распродажа', 'Новинки', NULL, NULL),
(9, 'Волейбол! Том 1', 'Харуити Фурудатэ', 874, 'Маленький рост не помеха большим мечтам! Невысокий юноша Сёё Хината одержим волейболом и грезит о том, чтобы играть на крупных соревнованиях. Но в первом же матче команда Хинаты с разгромным счетом проигрывает школе, за которую выступает Тобио Кагэяма — гениальный связующий, известный как Король Площадки.', 'Азбука', 392, '12+', 'Комедия', 'voleyball-tom1.webp', 'Новинки', 'Эксклюзив', NULL, NULL),
(10, 'Поднятие уровня в одиночку. Том 9', 'Чхугон , DUBU (Redice Studio), h-goon', 1403, 'Отсчёт Системы до открытия Врат, в которых скрывается двойное подземелье, завершён, и Сон Чину готов к схватке. Но то, что ждёт его внутри, намного сильнее и опаснее, чем он ожидал, и может снова изменить его жизнь и не дать ответов на терзающие его вопросы...\r\nТем временем над Токио нависают огромные Врата. Потеряв сильнейших охотников в рейде на корейском острове, Япония вынуждена обратиться за помощью к охотникам из других стран. Но из-за опасности и всё чаще возникающих по всему миру Врат лишь один охотник S-ранга принимает их предложение…', 'АСТ', 312, '18+', 'Фэнтези', 'solo-leveling-tom9.webp', 'Распродажа', 'Эксклюзив', NULL, NULL),
(11, 'Перекресток Воронов', 'Анджей Сапковский', 799, 'Новая глава культовой саги «Ведьмак».\r\nРоман о молодых годах Геральта из Ривии.\r\nЦикл «Ведьмак» — классика жанра фэнтези.', 'АСТ', 320, '16+', 'Фэнтези', 'perekrestok-voronov.webp', 'Новинки', 'Новинки', NULL, NULL),
(12, 'Если все кошки в мире исчезнут', 'Гэнки Кавамура', 369, 'От какой вещи вы бы отказались, чтобы получить один день жизни? С таким вопросом сталкивается молодой почтальон из романа Гэнки Кавамуры. У героя обнаружили опухоль мозга четвёртой стадии, поэтому выбирать ему нужно прямо сейчас.', 'Эксмо', 224, '12+', 'История', 'esli-vse-koshki-ischeznut.webp', 'Распродажа', 'Новинки', NULL, NULL),
(13, 'Атомные привычки', 'Джеймс Клир', 899, 'Может ли одна монетка сделать человека богатым? Конечно, нет, скажете вы. Но если добавить еще одну? И еще? И еще? В какой-то момент количество перейдет в качество. А теперь представьте, что одно крошечное изменение кардинально меняет всю жизнь. Звучит фантастически! Но, как и в случае с монетками, срабатывает эффект сложного процента. И вот уже маленькое, но регулярное действие привело к большим результатам. Атомные привычки – маленькие изменения, в которых скрыта огромная мощь! Вы давно пытаетесь измениться, но не получается. Не корите себя! Виноваты не вы, а система. Джеймс Клир развенчивает мифы о привычках, мотивации и силе воли. Опираясь на научные данные, результаты исследований, личный опыт и опыт успешных людей, он просто и понятно объясняет, как сделать хорошие привычки неизбежными, а вредные – невозможными. Без вариантов!', 'Питер', 304, '18+', ' Психология', 'atomnye-privycki.webp', 'Новинки', 'Эксклюзив', NULL, NULL),
(14, 'Летний лагерь', 'Влад Райбер', 577, 'Новинка от Влада Райбера — мастера мистических и страшных рассказов для подростков и финалиста премии «Эксмо.Дебют». Его истории знакомы тысячам людей, а книги озвучивают на популярных ютуб-каналах, набирая миллионные просмотры!', 'Эксмо', 320, '16+', 'Фэнтези', 'letniy-lager.webp', 'Распродажа', 'Новинки', NULL, NULL),
(15, 'Если твоя память исчезнет', 'Гэнки Кавамура', 304, 'Если вы любите трогательные истории, которые наполняют смыслом и проливают свет на события нашей жизни, то книга от японского автора Гэнки Кавамуры не оставит вас равнодушными.\r\n', 'Эксмо', 384, '12+', 'Роман', 'esli-tvoya-pamyat-ischeznet.webp', 'Новинки', 'Предзаказ', NULL, NULL),
(16, 'Вечеринка в Хэллоуин', 'Агата Кристи', 329, 'Агата Кристи — самый публикуемый автор всех времен и народов после Шекспира. Тиражи ее книг уступают только тиражам его произведений и Библии. В мире продано больше миллиарда книг Кристи на английском языке и столько же — на других языках. Она автор восьмидесяти детективных романов и сборников рассказов, двадцати пьес, двух книг воспоминаний и шести психологических романов, написанных под псевдонимом Мэри Уэстмакотт. Ее персонажи Эркюль Пуаро и мисс Марпл навсегда стали образцовыми героями остросюжетного жанра.', 'Эксмо', 320, '16+', 'Детектив', 'vecherinka-v-halloween.webp', 'Распродажа', 'Новинки', NULL, NULL),
(17, 'Норвежский лес', 'Харуки Мураками', 371, 'Мураками собирался написать стопроцентный любовный роман. Но если это любовная история, то чья и с кем? Сюжет здесь тройной, но это не любовный треугольник. Ловушки и намеки, мистика и обыденность. Странная история, у каждого будет своя версия. Сколько читателей — столько и ответов.\r\n', 'Эксмо', 384, '16+', 'Роман', 'norvezhskiy-les.webp', 'Новинки', 'Эксклюзив', NULL, NULL),
(18, 'Гарри Поттер и философский камень', 'Джоан Кэтлин Роулинг', 949, 'Книга, покорившая мир, эталон литературы для читателей всех возрастов, синоним успеха. Книга, сделавшая Джоан Роулинг самым читаемым писателем современности. Книга, ставшая культовой уже для нескольких поколений. «Гарри Поттер и Философский камень» - история начинается.', ' Махаон', 432, '6+', 'Фэнтези', 'harry-potter-i-filosofsky-kamen.webp', 'Распродажа', 'Предзаказ', NULL, NULL),
(19, 'Волейбол! Том 1', 'Харуити Фурудатэ', 874, 'Маленький рост не помеха большим мечтам! Невысокий юноша Сёё Хината одержим волейболом и грезит о том, чтобы играть на крупных соревнованиях. Но в первом же матче команда Хинаты с разгромным счетом проигрывает школе, за которую выступает Тобио Кагэяма — гениальный связующий, известный как Король Площадки.', 'Азбука', 392, '12+', 'Комедия', 'voleyball-tom1.webp', 'Новинки', 'Новинки', NULL, NULL),
(20, 'Поднятие уровня в одиночку. Том 9', 'Чхугон , DUBU (Redice Studio), h-goon', 1403, 'Отсчёт Системы до открытия Врат, в которых скрывается двойное подземелье, завершён, и Сон Чину готов к схватке. Но то, что ждёт его внутри, намного сильнее и опаснее, чем он ожидал, и может снова изменить его жизнь и не дать ответов на терзающие его вопросы...\r\nТем временем над Токио нависают огромные Врата. Потеряв сильнейших охотников в рейде на корейском острове, Япония вынуждена обратиться за помощью к охотникам из других стран. Но из-за опасности и всё чаще возникающих по всему миру Врат лишь один охотник S-ранга принимает их предложение…', 'АСТ', 312, '18+', 'Фэнтези', 'solo-leveling-tom9.webp', 'Распродажа', 'Предзаказ', NULL, NULL),
(21, 'Принцип 80/20', 'Ричард Джон Кох', 1499, '80% результатов проистекает из 20% причин. За 20% времени мы успеваем сделать 80% дел. 20% людей владеют 80% капитала. 20% сотрудников, товаров и услуг приносят компании 80% прибыли. Это золотое правило, которое, осознанно или нет, используют все богатые и успешные люди — и становятся еще богаче и успешнее.\r\nЗа 24 года с момента первой публикации книга «Принцип 80/20» стала классикой деловой литературы и мировым бестселлером. Ее автор, успешный бизнесмен и «ленивый предприниматель» (как называет себя сам Ричард Кох), рассказывает о том, как достичь большего — с намного меньшими затратами усилий, времени и ресурсов. Надо уметь сконцентрироваться на самых важных 20% вашей жизни. Поступая так, вы будете управлять событиями, а не наоборот — и получать во много раз более позитивные результаты, чем раньше.\r\n', 'Эксмо', 512, '16+', 'Саморазвитие', 'princip-80-20.webp', NULL, 'Новинки', NULL, NULL),
(22, 'Последнее отражение', 'Наталья Тимошенко', 579, 'Если ты приходишь в себя в заброшенном сарае, привязанная к стулу, у тебя определенно неприятности. И нельзя сказать, что ты их не ждала. Когда кто-то предлагает тебе решение твоих проблем взамен на небольшую, но не совсем законную услугу, ты, конечно, можешь согласиться, но... Хотя какие тут «но»? Тебе придется согласиться.\r\nИменно к такому выводу пришла воровка Лу, когда некий ученый-историк предложил ей украсть старинный дневник известного оккультиста. Выбора у нее не было, и она согласилась. В тот момент Лу еще не знала, что дневник окажется вовсе не пыльной тетрадью с пожелтевшими страницами, а ключом к куда более опасным и мрачным тайнам. За строчками оккультиста скрываются не только имена и даты, но и следы древнего артефакта, с которым лучше никогда не связываться.', 'Эксмо', 352, '16+', 'Мистика', 'poslednee-otrazhenie.webp', NULL, 'Новинки', NULL, NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `data_rows`
--

CREATE TABLE `data_rows` (
  `id` int UNSIGNED NOT NULL,
  `data_type_id` int UNSIGNED NOT NULL,
  `field` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `browse` tinyint(1) NOT NULL DEFAULT '1',
  `read` tinyint(1) NOT NULL DEFAULT '1',
  `edit` tinyint(1) NOT NULL DEFAULT '1',
  `add` tinyint(1) NOT NULL DEFAULT '1',
  `delete` tinyint(1) NOT NULL DEFAULT '1',
  `details` text COLLATE utf8mb4_unicode_ci,
  `order` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `data_rows`
--

INSERT INTO `data_rows` (`id`, `data_type_id`, `field`, `type`, `display_name`, `required`, `browse`, `read`, `edit`, `add`, `delete`, `details`, `order`) VALUES
(1, 1, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
(2, 1, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 2),
(3, 1, 'email', 'text', 'Email', 1, 1, 1, 1, 1, 1, NULL, 3),
(4, 1, 'password', 'password', 'Password', 1, 0, 0, 1, 1, 0, NULL, 4),
(5, 1, 'remember_token', 'text', 'Remember Token', 0, 0, 0, 0, 0, 0, NULL, 5),
(6, 1, 'created_at', 'timestamp', 'Created At', 0, 1, 1, 0, 0, 0, NULL, 6),
(7, 1, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 7),
(8, 1, 'avatar', 'image', 'Avatar', 0, 1, 1, 1, 1, 1, NULL, 8),
(9, 1, 'user_belongsto_role_relationship', 'relationship', 'Role', 0, 1, 1, 1, 1, 0, '{\"model\":\"TCG\\\\Voyager\\\\Models\\\\Role\",\"table\":\"roles\",\"type\":\"belongsTo\",\"column\":\"role_id\",\"key\":\"id\",\"label\":\"display_name\",\"pivot_table\":\"roles\",\"pivot\":0}', 10),
(10, 1, 'user_belongstomany_role_relationship', 'relationship', 'Roles', 0, 1, 1, 1, 1, 0, '{\"model\":\"TCG\\\\Voyager\\\\Models\\\\Role\",\"table\":\"roles\",\"type\":\"belongsToMany\",\"column\":\"id\",\"key\":\"id\",\"label\":\"display_name\",\"pivot_table\":\"user_roles\",\"pivot\":\"1\",\"taggable\":\"0\"}', 11),
(11, 1, 'settings', 'hidden', 'Settings', 0, 0, 0, 0, 0, 0, NULL, 12),
(12, 2, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
(13, 2, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 2),
(14, 2, 'created_at', 'timestamp', 'Created At', 0, 0, 0, 0, 0, 0, NULL, 3),
(15, 2, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 4),
(16, 3, 'id', 'number', 'ID', 1, 0, 0, 0, 0, 0, NULL, 1),
(17, 3, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, NULL, 2),
(18, 3, 'created_at', 'timestamp', 'Created At', 0, 0, 0, 0, 0, 0, NULL, 3),
(19, 3, 'updated_at', 'timestamp', 'Updated At', 0, 0, 0, 0, 0, 0, NULL, 4),
(20, 3, 'display_name', 'text', 'Display Name', 1, 1, 1, 1, 1, 1, NULL, 5),
(21, 1, 'role_id', 'text', 'Role', 1, 1, 1, 1, 1, 1, NULL, 9),
(22, 8, 'id', 'text', 'Id', 1, 0, 0, 0, 0, 0, '{}', 1),
(23, 8, 'name', 'text', 'Name', 1, 1, 1, 1, 1, 1, '{}', 2),
(24, 8, 'author', 'text', 'Author', 1, 1, 1, 1, 1, 1, '{}', 3),
(25, 8, 'price', 'text', 'Price', 1, 1, 1, 1, 1, 1, '{}', 4),
(26, 8, 'description', 'text', 'Description', 1, 1, 1, 1, 1, 1, '{}', 5),
(27, 8, 'publisher', 'text', 'Publisher', 1, 1, 1, 1, 1, 1, '{}', 6),
(28, 8, 'pages', 'text', 'Pages', 1, 1, 1, 1, 1, 1, '{}', 7),
(29, 8, 'age', 'text', 'Age', 1, 1, 1, 1, 1, 1, '{}', 8),
(30, 8, 'genre', 'text', 'Genre', 1, 1, 1, 1, 1, 1, '{}', 9),
(31, 8, 'image', 'text', 'Image', 1, 1, 1, 1, 1, 1, '{}', 10),
(32, 8, 'category', 'text', 'Category', 0, 1, 1, 1, 1, 1, '{}', 11),
(33, 8, 'status', 'text', 'Status', 0, 1, 1, 1, 1, 1, '{}', 12);

-- --------------------------------------------------------

--
-- Структура таблицы `data_types`
--

CREATE TABLE `data_types` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name_singular` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name_plural` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `policy_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `controller` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `generate_permissions` tinyint(1) NOT NULL DEFAULT '0',
  `server_side` tinyint NOT NULL DEFAULT '0',
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `data_types`
--

INSERT INTO `data_types` (`id`, `name`, `slug`, `display_name_singular`, `display_name_plural`, `icon`, `model_name`, `policy_name`, `controller`, `description`, `generate_permissions`, `server_side`, `details`, `created_at`, `updated_at`) VALUES
(1, 'users', 'users', 'User', 'Users', 'voyager-person', 'TCG\\Voyager\\Models\\User', 'TCG\\Voyager\\Policies\\UserPolicy', 'TCG\\Voyager\\Http\\Controllers\\VoyagerUserController', '', 1, 0, NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(2, 'menus', 'menus', 'Menu', 'Menus', 'voyager-list', 'TCG\\Voyager\\Models\\Menu', NULL, '', '', 1, 0, NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(3, 'roles', 'roles', 'Role', 'Roles', 'voyager-lock', 'TCG\\Voyager\\Models\\Role', NULL, 'TCG\\Voyager\\Http\\Controllers\\VoyagerRoleController', '', 1, 0, NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(8, 'catalog', 'catalog', 'Catalog', 'Catalogs', NULL, 'App\\Models\\Book', NULL, NULL, NULL, 1, 0, '{\"order_column\":null,\"order_display_column\":null,\"order_direction\":\"asc\",\"default_search_key\":null}', '2025-12-26 15:41:27', '2025-12-26 15:41:27');

-- --------------------------------------------------------

--
-- Структура таблицы `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `feedback`
--

CREATE TABLE `feedback` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `message`, `created_at`, `updated_at`) VALUES
(1, 'dwdw', 'name@mail.ru', 'dwdwd', '2025-12-21 17:52:49', '2025-12-21 17:52:49'),
(2, 'addada', 'kuwitidala@mail.ru', 'dadada', '2025-12-21 17:53:37', '2025-12-21 17:53:37');

-- --------------------------------------------------------

--
-- Структура таблицы `menus`
--

CREATE TABLE `menus` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `menus`
--

INSERT INTO `menus` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'admin', '2025-12-26 15:25:44', '2025-12-26 15:25:44');

-- --------------------------------------------------------

--
-- Структура таблицы `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int UNSIGNED NOT NULL,
  `menu_id` int UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `icon_class` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `order` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `route` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parameters` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `menu_items`
--

INSERT INTO `menu_items` (`id`, `menu_id`, `title`, `url`, `target`, `icon_class`, `color`, `parent_id`, `order`, `created_at`, `updated_at`, `route`, `parameters`) VALUES
(1, 1, 'Dashboard', '', '_self', 'voyager-boat', NULL, NULL, 1, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.dashboard', NULL),
(2, 1, 'Media', '', '_self', 'voyager-images', NULL, NULL, 5, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.media.index', NULL),
(3, 1, 'Users', '', '_self', 'voyager-person', NULL, NULL, 3, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.users.index', NULL),
(4, 1, 'Roles', '', '_self', 'voyager-lock', NULL, NULL, 2, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.roles.index', NULL),
(5, 1, 'Tools', '', '_self', 'voyager-tools', NULL, NULL, 9, '2025-12-26 15:25:44', '2025-12-26 15:25:44', NULL, NULL),
(6, 1, 'Menu Builder', '', '_self', 'voyager-list', NULL, 5, 10, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.menus.index', NULL),
(7, 1, 'Database', '', '_self', 'voyager-data', NULL, 5, 11, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.database.index', NULL),
(8, 1, 'Compass', '', '_self', 'voyager-compass', NULL, 5, 12, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.compass.index', NULL),
(9, 1, 'BREAD', '', '_self', 'voyager-bread', NULL, 5, 13, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.bread.index', NULL),
(10, 1, 'Settings', '', '_self', 'voyager-settings', NULL, NULL, 14, '2025-12-26 15:25:44', '2025-12-26 15:25:44', 'voyager.settings.index', NULL),
(11, 1, 'Catalogs', '', '_self', NULL, NULL, NULL, 15, '2025-12-26 15:41:27', '2025-12-26 15:41:27', 'voyager.catalog.index', NULL);

-- --------------------------------------------------------

--
-- Структура таблицы `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2016_01_01_000000_add_voyager_user_fields', 2),
(6, '2016_01_01_000000_create_data_types_table', 2),
(7, '2016_05_19_173453_create_menu_table', 2),
(8, '2016_10_21_190000_create_roles_table', 2),
(9, '2016_10_21_190000_create_settings_table', 2),
(10, '2016_11_30_135954_create_permission_table', 2),
(11, '2016_11_30_141208_create_permission_role_table', 2),
(12, '2016_12_26_201236_data_types__add__server_side', 2),
(13, '2017_01_13_000000_add_route_to_menu_items_table', 2),
(14, '2017_01_14_005015_create_translations_table', 2),
(15, '2017_01_15_000000_make_table_name_nullable_in_permissions_table', 2),
(16, '2017_03_06_000000_add_controller_to_data_types_table', 2),
(17, '2017_04_21_000000_add_order_to_data_rows_table', 2),
(18, '2017_07_05_210000_add_policyname_to_data_types_table', 2),
(19, '2017_08_05_000000_add_group_to_settings_table', 2),
(20, '2017_11_26_013050_add_user_role_relationship', 2),
(21, '2017_11_26_015000_create_user_roles_table', 2),
(22, '2018_03_11_000000_add_user_settings', 2),
(23, '2018_03_14_000000_add_details_to_data_types_table', 2),
(24, '2018_03_16_000000_make_settings_value_nullable', 2),
(25, '2026_02_11_204919_create_cart_items_table', 3),
(26, '2026_02_11_210557_create_cart_table', 4),
(27, '2026_02_11_215330_create_orders_table', 5),
(28, '2026_02_11_215404_create_order_items_table', 5);

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `total`, `address`, `created_at`, `updated_at`) VALUES
(3, 7, '2976.00', 'wewqeqw', '2026-02-11 18:17:49', '2026-02-11 18:17:49'),
(4, 7, '4039.00', '1234', '2026-02-11 18:24:48', '2026-02-11 18:24:48'),
(5, 7, '633.00', 'олррророро', '2026-02-11 18:33:37', '2026-02-11 18:33:37'),
(12, 7, '2622.00', 'wdwdwd', '2026-02-23 16:26:51', '2026-02-23 16:26:51'),
(13, 7, '369.00', 'erferere', '2026-02-23 16:38:53', '2026-02-23 16:38:53');

-- --------------------------------------------------------

--
-- Структура таблицы `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `book_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `book_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 3, '799.00', '2026-02-11 18:17:49', '2026-02-11 18:17:49'),
(2, 3, 22, 1, '579.00', '2026-02-11 18:17:49', '2026-02-11 18:17:49'),
(3, 4, 4, 7, '577.00', '2026-02-11 18:24:48', '2026-02-11 18:24:48'),
(4, 5, 5, 1, '304.00', '2026-02-11 18:33:37', '2026-02-11 18:33:37'),
(5, 5, 16, 1, '329.00', '2026-02-11 18:33:37', '2026-02-11 18:33:37'),
(12, 12, 9, 3, '874.00', '2026-02-23 16:26:51', '2026-02-23 16:26:51'),
(13, 13, 2, 1, '369.00', '2026-02-23 16:38:53', '2026-02-23 16:38:53');

-- --------------------------------------------------------

--
-- Структура таблицы `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `permissions`
--

INSERT INTO `permissions` (`id`, `key`, `table_name`, `created_at`, `updated_at`) VALUES
(1, 'browse_admin', NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(2, 'browse_bread', NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(3, 'browse_database', NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(4, 'browse_media', NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(5, 'browse_compass', NULL, '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(6, 'browse_menus', 'menus', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(7, 'read_menus', 'menus', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(8, 'edit_menus', 'menus', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(9, 'add_menus', 'menus', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(10, 'delete_menus', 'menus', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(11, 'browse_roles', 'roles', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(12, 'read_roles', 'roles', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(13, 'edit_roles', 'roles', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(14, 'add_roles', 'roles', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(15, 'delete_roles', 'roles', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(16, 'browse_users', 'users', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(17, 'read_users', 'users', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(18, 'edit_users', 'users', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(19, 'add_users', 'users', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(20, 'delete_users', 'users', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(21, 'browse_settings', 'settings', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(22, 'read_settings', 'settings', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(23, 'edit_settings', 'settings', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(24, 'add_settings', 'settings', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(25, 'delete_settings', 'settings', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(26, 'browse_catalog', 'catalog', '2025-12-26 15:41:27', '2025-12-26 15:41:27'),
(27, 'read_catalog', 'catalog', '2025-12-26 15:41:27', '2025-12-26 15:41:27'),
(28, 'edit_catalog', 'catalog', '2025-12-26 15:41:27', '2025-12-26 15:41:27'),
(29, 'add_catalog', 'catalog', '2025-12-26 15:41:27', '2025-12-26 15:41:27'),
(30, 'delete_catalog', 'catalog', '2025-12-26 15:41:27', '2025-12-26 15:41:27');

-- --------------------------------------------------------

--
-- Структура таблицы `permission_role`
--

CREATE TABLE `permission_role` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `permission_role`
--

INSERT INTO `permission_role` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `roles`
--

INSERT INTO `roles` (`id`, `name`, `display_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrator', '2025-12-26 15:25:44', '2025-12-26 15:25:44'),
(2, 'user', 'Normal User', '2025-12-26 15:25:44', '2025-12-26 15:25:44');

-- --------------------------------------------------------

--
-- Структура таблицы `settings`
--

CREATE TABLE `settings` (
  `id` int UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `details` text COLLATE utf8mb4_unicode_ci,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int NOT NULL DEFAULT '1',
  `group` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `settings`
--

INSERT INTO `settings` (`id`, `key`, `display_name`, `value`, `details`, `type`, `order`, `group`) VALUES
(1, 'site.title', 'Site Title', 'Site Title', '', 'text', 1, 'Site'),
(2, 'site.description', 'Site Description', 'Site Description', '', 'text', 2, 'Site'),
(3, 'site.logo', 'Site Logo', '', '', 'image', 3, 'Site'),
(4, 'site.google_analytics_tracking_id', 'Google Analytics Tracking ID', '', '', 'text', 4, 'Site'),
(5, 'admin.bg_image', 'Admin Background Image', '', '', 'image', 5, 'Admin'),
(6, 'admin.title', 'Admin Title', 'Voyager', '', 'text', 1, 'Admin'),
(7, 'admin.description', 'Admin Description', 'Welcome to Voyager. The Missing Admin for Laravel', '', 'text', 2, 'Admin'),
(8, 'admin.loader', 'Admin Loader', '', '', 'image', 3, 'Admin'),
(9, 'admin.icon_image', 'Admin Icon Image', '', '', 'image', 4, 'Admin'),
(10, 'admin.google_analytics_client_id', 'Google Analytics Client ID (used for admin dashboard)', '', '', 'text', 1, 'Admin');

-- --------------------------------------------------------

--
-- Структура таблицы `stocks`
--

CREATE TABLE `stocks` (
  `id` int NOT NULL,
  `img` varchar(54) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `date` varchar(54) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `stocks`
--

INSERT INTO `stocks` (`id`, `img`, `date`) VALUES
(1, 'images/stock1.webp', '01.12 - 31.12'),
(2, 'images/stock2.jpg', '15.11 - 30.12'),
(3, 'images/stock3.png', '25.12- 13.01'),
(4, 'images/stock4.png', '30.12 - 27.01'),
(5, 'images/stock5.png', '25.12 - 07.01');

-- --------------------------------------------------------

--
-- Структура таблицы `translations`
--

CREATE TABLE `translations` (
  `id` int UNSIGNED NOT NULL,
  `table_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `column_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foreign_key` int UNSIGNED NOT NULL,
  `locale` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'users/default.png',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `settings` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `role_id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `remember_token`, `settings`, `created_at`, `updated_at`, `phone`) VALUES
(1, 2, 'nina', 'nina@mail.ru', 'users/default.png', NULL, '$2y$10$hdUlPjQ8FYz9dsbn3AXq7OP8KTdsQHwdloKe0ITnC94k26DkW/xhq', NULL, NULL, '2025-12-21 17:00:00', '2025-12-21 17:00:00', 0),
(2, NULL, 'name', 'name@mail.ru', 'users/default.png', NULL, '$2y$10$cHsoUQK1RWX1mp9SXKepNuMjI2pMgrc4q2VY7SSJ.vNTBSg0xA2FC', NULL, NULL, '2025-12-21 17:44:36', '2025-12-21 17:44:36', 0),
(3, NULL, 'кукуекуеук', 'name1@mail.ru', 'users/default.png', NULL, '$2y$10$l2A26mI1xqqy2fFPFz3loOn6xvJCtzZzGFGzL8SGMnesbE0JPvj9W', NULL, NULL, '2025-12-26 14:41:25', '2025-12-26 14:41:25', 0),
(5, 1, 'admin', 'admin@mail.ru', 'users/default.png', NULL, '$2y$10$spkZcXEjR7BsnGPQid/5Aul.VFwn64QFbllr3SWwQn67dmT4HglJm', NULL, NULL, '2025-12-26 15:30:32', '2025-12-26 15:30:32', 0),
(6, 1, 'admin_name', 'adminname@mail.ru', 'users/default.png', NULL, '$2y$10$qsr6Ncitfy5E5CaoeobKuekxb1VE4D094hZiNNOam.Lbr58j0oimO', NULL, NULL, '2026-02-10 08:54:10', '2026-02-10 08:54:10', 0),
(7, 2, 'nina5', 'nina1@mail.ru', 'users/default.png', NULL, '$2y$10$l3HufJbnPapTOYrdgCPJHeDnsJuVPsgfQG36iOJYfrMZSfasBu7pG', NULL, NULL, '2026-02-10 16:47:11', '2026-02-11 16:23:18', 123456);

-- --------------------------------------------------------

--
-- Структура таблицы `user_roles`
--

CREATE TABLE `user_roles` (
  `user_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_user_id_foreign` (`user_id`),
  ADD KEY `cart_book_id_foreign` (`book_id`);

--
-- Индексы таблицы `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_user_id_foreign` (`user_id`);

--
-- Индексы таблицы `catalog`
--
ALTER TABLE `catalog`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `data_rows`
--
ALTER TABLE `data_rows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `data_rows_data_type_id_foreign` (`data_type_id`);

--
-- Индексы таблицы `data_types`
--
ALTER TABLE `data_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `data_types_name_unique` (`name`),
  ADD UNIQUE KEY `data_types_slug_unique` (`slug`);

--
-- Индексы таблицы `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Индексы таблицы `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menus_name_unique` (`name`);

--
-- Индексы таблицы `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_items_menu_id_foreign` (`menu_id`);

--
-- Индексы таблицы `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Индексы таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_book_id_foreign` (`book_id`);

--
-- Индексы таблицы `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Индексы таблицы `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `permissions_key_index` (`key`);

--
-- Индексы таблицы `permission_role`
--
ALTER TABLE `permission_role`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `permission_role_permission_id_index` (`permission_id`),
  ADD KEY `permission_role_role_id_index` (`role_id`);

--
-- Индексы таблицы `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Индексы таблицы `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Индексы таблицы `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Индексы таблицы `stocks`
--
ALTER TABLE `stocks`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `translations`
--
ALTER TABLE `translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `translations_table_name_column_name_foreign_key_locale_unique` (`table_name`,`column_name`,`foreign_key`,`locale`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- Индексы таблицы `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`),
  ADD KEY `user_roles_user_id_index` (`user_id`),
  ADD KEY `user_roles_role_id_index` (`role_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `cart`
--
ALTER TABLE `cart`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT для таблицы `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `catalog`
--
ALTER TABLE `catalog`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT для таблицы `data_rows`
--
ALTER TABLE `data_rows`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT для таблицы `data_types`
--
ALTER TABLE `data_types`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT для таблицы `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT для таблицы `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT для таблицы `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT для таблицы `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT для таблицы `stocks`
--
ALTER TABLE `stocks`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `translations`
--
ALTER TABLE `translations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `catalog` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `data_rows`
--
ALTER TABLE `data_rows`
  ADD CONSTRAINT `data_rows_data_type_id_foreign` FOREIGN KEY (`data_type_id`) REFERENCES `data_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `catalog` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `permission_role`
--
ALTER TABLE `permission_role`
  ADD CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Ограничения внешнего ключа таблицы `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
