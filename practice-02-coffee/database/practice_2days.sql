-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Дек 20 2026 г., 20:00
-- Версия сервера: 5.7.39
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `profi_tyumen_coffee`
--

-- --------------------------------------------------------

--
-- Структура таблицы `requests`
--

CREATE TABLE `requests` (
  `id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `master_id` int(11) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `status` enum('new','in_progress','completed','cancelled') COLLATE utf8mb4_unicode_ci DEFAULT 'new',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `requests`
--

INSERT INTO `requests` (`id`, `client_id`, `master_id`, `service_id`, `status`, `created_at`) VALUES
(1, 3, 1, 1, 'completed', '2026-12-20 16:11:28'),
(2, 4, 2, 5, 'completed', '2026-12-20 16:11:28'),
(3, 5, NULL, 1, 'new', '2026-12-20 16:59:06');

-- --------------------------------------------------------

--
-- Структура таблицы `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `master_id` int(11) DEFAULT NULL,
  `request_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `reviews`
--

INSERT INTO `reviews` (`id`, `client_id`, `master_id`, `request_id`, `rating`, `comment`, `created_at`) VALUES
(1, 3, 1, 1, 5, 'Мастер приехал вовремя, провёл полное обслуживание кофемашины. Всё объяснил, показал, как ухаживать. Рекомендую!', '2026-12-20 16:11:28'),
(2, 4, 2, 2, 5, 'Быстро откликнулся, приехал с инструментом. Диагностировал поломку и устранил на месте. Цена соответствует заявленной.', '2026-12-20 16:11:28');

-- --------------------------------------------------------

--
-- Структура таблицы `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `min_price` decimal(10,2) NOT NULL,
  `city` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Тюмень'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `services`
--

INSERT INTO `services` (`id`, `name`, `description`, `min_price`, `city`) VALUES
(1, 'Обслуживание кофемашин', 'Комплексное ТО', '2680.00', 'Тюмень'),
(2, 'Декальцинация кофемашин', 'Удаление накипи', '1540.00', 'Тюмень'),
(3, 'Обслуживание кофемашин Jura', 'Плановое ТО Jura', '2680.00', 'Тюмень'),
(4, 'Чистка кофемашины Nespresso', 'Чистка капсульных', '2680.00', 'Тюмень'),
(5, 'Ремонт кофемашины Delonghi', 'Ремонт бренда Delonghi', '2500.00', 'Тюмень'),
(6, 'Ремонт капсульных кофемашин', 'Ремонт капсульных моделей', '1130.00', 'Тюмень'),
(7, 'Ремонт кофемашины Jura', 'Ремонт бренда Jura', '2500.00', 'Тюмень'),
(8, 'Ремонт кофемашины Krups', 'Ремонт бренда Krups', '2500.00', 'Тюмень'),
(9, 'Ремонт кофемашины Saeco Minuto', 'Ремонт Saeco Minuto', '2500.00', 'Тюмень'),
(10, 'Плановое обслуживание, чистка кофемашины — устранение дефекта', 'Комплексная чистка и ремонт', '2500.00', 'Тюмень'),
(11, 'Ремонт встроенных кофемашин', 'Ремонт встраиваемых моделей', '2770.00', 'Тюмень');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('client','master','admin') COLLATE utf8mb4_unicode_ci DEFAULT 'client',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT '0.00',
  `reviews_count` int(11) DEFAULT '0',
  `passport_verified` tinyint(1) DEFAULT '0',
  `guarantee` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `name`, `role`, `phone`, `rating`, `reviews_count`, `passport_verified`, `guarantee`, `created_at`) VALUES
(1, 'Ильдар Б.', 'master', '+79001234567', '5.00', 25, 1, 1, '2026-12-20 16:11:28'),
(2, 'Александр Б.', 'master', '+79007654321', '4.96', 95, 1, 1, '2026-12-20 16:11:28'),
(3, 'Мария К.', 'client', '+79001112233', '0.00', 0, 0, 0, '2026-12-20 16:11:28'),
(4, 'Дмитрий С.', 'client', '+79004445566', '0.00', 0, 0, 0, '2026-12-20 16:11:28'),
(5, 'Мария', 'client', '+79129267109', '0.00', 0, 0, 0, '2026-12-20 16:59:06');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `requests`
--
ALTER TABLE `requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `master_id` (`master_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Индексы таблицы `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `master_id` (`master_id`),
  ADD KEY `request_id` (`request_id`);

--
-- Индексы таблицы `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `requests`
--
ALTER TABLE `requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `requests`
--
ALTER TABLE `requests`
  ADD CONSTRAINT `requests_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `requests_ibfk_2` FOREIGN KEY (`master_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `requests_ibfk_3` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE SET NULL;

--
-- Ограничения внешнего ключа таблицы `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`master_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`request_id`) REFERENCES `requests` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
