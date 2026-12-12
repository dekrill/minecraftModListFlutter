## Что сделано

**Домен:** каталог модов Minecraft. Источник — публичный API Modrinth (`https://api.modrinth.com/v2`), без ключа, с CORS. Моки ЛР2 удалены из `lib/`.

- **Список** — `GET /search`, только `project_type:mod`, страницы по 20. Пустой запрос сортируется по загрузкам, поиск — по релевантности. При прокрутке подгружается следующая страница, уже загруженные моды повторно не добавляются (сверка по `id`). Смещение растёт только после успешного ответа.
- **Деталь** — свой запрос `GET /project/{id}` и свой индикатор. В ответе `/project` нет автора и зависимостей, поэтому дополнительно: автор из `GET /team/{id}/members` (`Owner` → `Project Lead` → первый участник), обязательные зависимости последней версии из `GET /version/{id}`; проекты зависимостей грузятся параллельно через `Future.wait`.
- **Ошибки** — `LoadException` по причине: нет связи, таймаут, 404, 429, 5xx, неожиданный ответ. Текст на языке интерфейса и кнопка «Повторить» на списке и детали. Для 404 деталь показывает «Мод не найден» без повтора.
- **Поиск** — на сервере, с задержкой 350 мс. Устаревшие ответы отбрасываются по номеру запроса. Запрос и результат сохраняются при переходе в деталь и назад: `ModListCubit` живёт в корне приложения.
- **Тема и язык** — как в ЛР2, новые подписи добавлены в оба ARB.
- **Разметка** — описание мода приходит в Markdown, поэтому заголовки, списки, жирный текст и ссылки отрисовываются, а не показываются символами `#` и `**`.

### Как устроен код

Цепочка: API-клиент → датасорс → репозиторий → Cubit → экран.

| Слой | Файл | Что делает |
| --- | --- | --- |
| Dio | `common/network/dio_client.dart` | создаётся один раз в `main`; базовый адрес, таймауты, `LogInterceptor` в debug |
| Ошибки | `common/network/load_exception.dart` | `sealed class LoadException` |
| API-клиент | `features/mod/data/api/mod_api.dart` | один метод на адрес, возвращает DTO |
| DTO | `data/dto/*.dart`, `*.g.dart` | `json_serializable`, `.g.dart` в git |
| Датасорс | `data/data_sources/network_mod_data_source.dart` | ловит `DioException` и ошибки разбора, бросает `LoadException`; собирает деталь из трёх адресов |
| Маппер | `data/mappers/mod_mapper.dart` | `toModel()` |
| Репозиторий | `data/mod_repository.dart` | DTO → `ModModel`, 404 → `null` |
| Cubit | `presentation/bloc/list`, `presentation/bloc/detail` | загрузка, данные или ошибка; `if (isClosed) return;` после каждого `await` |

`App` получает готовый `Dio` и собирает `ModRepository(NetworkModDataSource(ModApi(dio)))` через `RepositoryProvider<IModRepository>`.

### Что проверено

- `flutter analyze` — без замечаний.
- Web (release): индикатор и список; пагинация (запросы `offset=20,40,60`); поиск и «Ничего не найдено»; тема; язык; деталь с зависимостями; без сети — сообщение и «Повторить», после включения сети список появляется; мгновенный возврат с детали — в консоли нет ошибок.
- Windows (`flutter build windows --release`): приложение запускается и грузит список из сети.
- Скриншоты сняты в светлой теме на русском.

## Скриншоты

| Список | Деталь |
| --- | --- |
| ![Список](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-3_network/docs/screenshots/lab3-list.png) | ![Деталь](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-3_network/docs/screenshots/lab3-detail.png) |

| Список, узкое окно | Деталь, узкое окно |
| --- | --- |
| ![Список, узкое окно](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-3_network/docs/screenshots/lab3-list-narrow.png) | ![Деталь, узкое окно](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-3_network/docs/screenshots/lab3-detail-narrow.png) |

| Ошибка и «Повторить» | Второй таргет, Windows |
| --- | --- |
| ![Ошибка](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-3_network/docs/screenshots/lab3-error.png) | ![Windows](https://raw.githubusercontent.com/dekrill/minecraftModListFlutter/feature/lab-3_network/docs/screenshots/lab3-windows.png) |

Вкладка Network в F12 (запросы к `api.modrinth.com`: `/search`, `/project`, `/version`, `/team`) прилагается отдельным скриншотом.

## Известные проблемы

- Автор на детали берётся из команды проекта, потому что `/project` не отдаёт автора. В списке автор приходит из `/search`, поэтому в редких случаях имена могут отличаться.
- Зависимости берутся из последней версии проекта (последний элемент `versions`): Modrinth не отдаёт их в `/project`.
- Поиск выполняет сервер; локальной фильтрации загруженных страниц нет.

## Вопросы

Нет.
