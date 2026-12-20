# Учебная практика ПМ.09 УП.09.01
## «Реальные сайты бизнеса в Тюмени»

**Группа:** ИСИП-23-9-1  
**ФИО студента:** Павлюкова Мария Игоревна
**Тема:** Ремонт кофемашин

## Выбранный сайт-образец
- **Компания:** Profi.ru 
- **URL:** https://profi.ru/geo-tyumen/remont/obsluzhivanie-kofemashin/
- **Регион:** Тюмень

## Что в репозитории
| Файл | Описание | Пункт задания |
|---|---|---|
| `index.html` | Адаптивный прототип посадочной страницы (360px–десктоп) | 4.1.a, 4.1.b |
| `submit.php` | Обработка формы через PDO с подготовленными запросами | 4.1.c |
| `database/practice_2days.sql` | Дамп БД (4 таблицы: users, services, requests, reviews) | 3.a, 3.b |
| `audit/seo-audit.md` | Технический и SEO-аудит, семантика, карта релевантности | 1, 2 |
| `screenshots/` | Lighthouse до/после, ab-тест, Wordstat | 4.2.b, 4.3.b |

## Как запустить локально
1. Установить OpenServer / XAMPP / Denwer.
2. Положить папку в `www/`.
3. Импортировать `database/practice_2days.sql` через phpMyAdmin.
4. Открыть `http://localhost/practice-09-coffee/index.html`.
5. Тест нагрузки: `ab -n 100 -c 10 http://localhost/practice-09-coffee/index.html`.