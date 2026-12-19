# [ЛР-6] Хранилище и платформа: каталог модов Minecraft

## Что сделано

Домен — каталог модов Modrinth. Сетевой слой ЛР-3 сохранён, к нему добавлены локальное хранилище, избранное, экспорт и адаптивная раскладка.

**Состояние.** Остался `flutter_bloc` из ЛР-2: `ModListCubit`, `ModDetailCubit`, `FavoritesCubit`, `ThemeCubit`, `LocaleCubit`. Состояния экранов — `sealed`-классы (`ModListLoading/Loaded/Error`, `ModDetailLoading/Loaded/NotFound/Error`). Экраны только рисуют состояние и вызывают методы Cubit.

**Настройки.** `SettingsStorage` на `SharedPreferencesWithCache` с ключами `theme_mode` и `locale`. Хранилище создаётся в `main` после `WidgetsFlutterBinding.ensureInitialized()` и читается до `runApp`, поэтому тема и язык применяются с первого кадра. `ThemeCubit` и `LocaleCubit` пишут изменения в хранилище.

**Данные без сети.** Рядом с `NetworkModDataSource` появился `LocalModDataSource` на `SharedPreferencesAsync`. Успешно загруженная страница сразу сохраняется по ключу с запросом, смещением и размером. При `LoadNetworkException` или `LoadTimeoutException` репозиторий читает сохранённую страницу и передаёт `fromCache` в состояние; экран показывает плашку «Нет сети. Показаны сохранённые данные». Ошибки сервера и некорректный ответ кэшем не подменяются. Если сохранённого нет, остаётся ошибка с кнопкой «Повторить».

**Детали.** Открытая деталь сохраняется отдельно. Без сети она открывается из хранилища с той же плашкой. Если детали нет в кэше, показывается ошибка ЛР-3.

**Избранное.** Звезда на детали и в списке избранного, отдельный раздел «Избранное» в шапке каталога. Запись хранится целиком (`StoredModDto`, `json_serializable`, `.g.dart` в git), поэтому без сети видны название, автор, описание и иконка или её заглушка. Состоянием управляет `FavoritesCubit` в корне приложения; избранное восстанавливается после перезапуска.

**Формат хранения.** `StoredModDto` и `StoredModPageDto` с `fromJson`/`toJson`; маппер `stored_mod_mapper.dart` переводит доменную модель в DTO и обратно.

**Адаптив.** От 840 логических пикселей `AdaptiveShell` показывает список слева (420) и деталь справа. Выбор другой записи обновляет правую панель, список остаётся на месте. В узком окне одна колонка, деталь открывается через `push`, «назад» возвращает к списку. Раскладка определяется по ширине через `MediaQuery`, а не по платформе. Все экраны внутри одного `ShellRoute`, деталь получает `ValueKey` по id.

**Экспорт.** Кнопка на экране «Избранное» сохраняет JSON `minecraft_mods_favorites.json`. Реализации подключены условным экспортом: `package:web` в браузере, `path_provider` + `dart:io` на desktop. Результат описан `sealed`-классом `ExportResult`; на экране сообщение с путём (Windows) или подтверждение скачивания (web), а не тишина.

**Архитектура.** Цепочка ЛР-3 сохранена: API-клиент → датасорс → репозиторий → Cubit → экран. Cubit и виджеты не используют `SharedPreferences`, JSON и файловые API напрямую. Репозитории зарегистрированы в корне через `RepositoryProvider`, Cubit — через `BlocProvider`/`MultiBlocProvider`.

## Скриншоты

### Браузер

| Список без сети и плашка | Избранное без сети |
|---|---|
| ![Список без сети](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-list-offline.png) | ![Избранное без сети](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-favorites-offline.png) |

| Деталь без сети | Ошибка без сети и кэша |
|---|---|
| ![Деталь без сети](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-detail-offline.png) | ![Ошибка](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-no-cache-error.png) |

| Широкое окно: список и деталь | Узкое окно: список | Узкое окно: деталь |
|---|---|---|
| ![Широкое окно](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-detail-offline.png) | ![Узкий список](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-list-narrow.png) | ![Узкая деталь](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-detail-narrow.png) |

| Экспорт в браузере | Local Storage |
|---|---|
| ![Экспорт](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-export-web.png) | ![Local Storage](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-localstorage-panel.png) |

### Windows

| Приложение | Избранное после перезапуска | Экспорт |
|---|---|---|
| ![Windows](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-windows.png) | ![Избранное](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-windows-favorites-after-restart.png) | ![Экспорт](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-6_storage/docs/screenshots/lab6-windows-export.png) |

## Известные проблемы

- Кэшируются только страницы, которые уже открывали. Поиск без сети по новому запросу показывает ошибку с «Повторить».

## Вопросы

Нет.
