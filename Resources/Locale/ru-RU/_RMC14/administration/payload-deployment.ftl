rmc-payload-deployment-button = Орбита / Десант
rmc-payload-deployment-title = Доставка груза
rmc-payload-deployment-type = Тип доставки
rmc-payload-deployment-manifest = Манифест
rmc-payload-deployment-add-manifest = Добавить манифест
rmc-payload-deployment-remove-manifest = Удалить манифест
rmc-payload-deployment-pop-out = Открепить
rmc-payload-deployment-manifest-name = Название манифеста
rmc-payload-deployment-manifest-name-placeholder = Название, если нужно...
rmc-payload-deployment-manifest-number = Манифест { $number }
rmc-payload-deployment-unknown-manifest = Неизвестный манифест
rmc-payload-deployment-all-manifests = все манифесты ({ $count })
rmc-payload-deployment-map-id = Карта { $id }
rmc-payload-deployment-orbital = Орбитальный сброс
rmc-payload-deployment-paradrop = Парашютный десант
rmc-payload-deployment-arrival-spacing = Интервал прибытия
rmc-payload-deployment-arrival-spacing-variation = Разброс интервала прибытия (±)
rmc-payload-deployment-launch-selected = Запустить выбранное
rmc-payload-deployment-launch-all = Запустить всё
rmc-payload-deployment-manifest-summary = { $manifest }: сущностей груза — { $payload } (всего { $total })
rmc-payload-deployment-result-success =
    Подготовлено { $manifests ->
        [one] { $manifests } манифест доставки
        [few] { $manifests } манифеста доставки
       *[other] { $manifests } манифестов доставки
    }.
rmc-payload-deployment-result-invalid-payload = В { $manifest } есть недопустимая или недоступная сущность груза.
rmc-payload-deployment-result-invalid-prototype = В { $manifest } есть прототип, недопустимый для этого типа доставки.
rmc-payload-deployment-result-invalid-settings = У { $manifest } недопустимые настройки доставки.
rmc-payload-deployment-result-invalid-target = У { $manifest } нет подходящего целевого грида.
rmc-payload-deployment-result-insufficient-tiles = { $manifest } смог назначить место посадки только { $assigned } из { $requested } доставок.
rmc-payload-deployment-result-preparation-failed = { $manifest } не смог подготовить орбитальные капсулы.
rmc-payload-deployment-result-failed = Не удалось подготовить доставку.
rmc-payload-deployment-result-empty = Добавьте груз в каждый запускаемый манифест и выберите подходящую карту.
rmc-payload-deployment-confirm-title = Подтвердите доставку груза
rmc-payload-deployment-confirm-text = Запустить сущности груза ({ $payload }) из «{ $selection }» способом «{ $type }»?
rmc-payload-deployment-confirm = Запустить
rmc-payload-deployment-cancel = Отмена
rmc-payload-deployment-cross-map-title = Добавить груз с другой карты
rmc-payload-deployment-cross-map-text = Часть выбранных ближайших сущностей записана на другой карте, не там, где вы сейчас. Всё равно добавить?
rmc-payload-deployment-add-anyway = Всё равно добавить
rmc-payload-deployment-payload-sources = Источники груза
rmc-payload-deployment-nearby-tab = Рядом
rmc-payload-deployment-player-tab = Под управлением игроков
rmc-payload-deployment-prototype-tab = Прототипы
rmc-payload-deployment-nearby-radius = Радиус поиска
rmc-payload-deployment-refresh = Обновить
rmc-payload-deployment-search-entities = Поиск сущностей рядом...
rmc-payload-deployment-search-player-controlled = Поиск сущностей под управлением игроков...
rmc-payload-deployment-search-prototypes = Поиск прототипов по имени, ID или суффиксу...
rmc-payload-deployment-select-all = Выбрать всё
rmc-payload-deployment-deselect-all = Снять выбор
rmc-payload-deployment-add-selected = Добавить выбранное
rmc-payload-deployment-quantity = Количество
rmc-payload-deployment-add-prototype = Добавить прототип
rmc-payload-deployment-payload-manifest = Манифест груза
rmc-payload-deployment-remove-selected = Удалить выбранное
rmc-payload-deployment-clear-manifest = Очистить манифест
rmc-payload-deployment-landing = Посадка
rmc-payload-deployment-map = Карта
rmc-payload-deployment-raw-coordinates = Сырые координаты карты
rmc-payload-deployment-raw-coordinates-tooltip = Брать координаты карты движка вместо координат дальномера. Нужно для карт без смещения планетарных координат.
rmc-payload-deployment-x = Координата X
rmc-payload-deployment-y = Координата Y
rmc-payload-deployment-use-current-position = Взять текущее положение
rmc-payload-deployment-landing-radius = Радиус зоны посадки
rmc-payload-deployment-landing-tiles =
    { $tiles ->
        [one] { $tiles } тайл
        [few] { $tiles } тайла
       *[other] { $tiles } тайлов
    }
rmc-payload-deployment-ignore-paradrop-restrictions = Игнорировать ограничения зон для десанта
rmc-payload-deployment-ignore-paradrop-restrictions-tooltip = Разрешить зоны под крышей и запретные зоны. Космос и физически перекрытые тайлы по-прежнему отклоняются.
rmc-orbital-drop-use-pods = Использовать капсулы
rmc-orbital-drop-use-pods-tooltip = Положить груз в десантные капсулы. Если выключено, каждая сущность груза сбрасывается напрямую.
rmc-orbital-drop-pod-count = Число капсул
rmc-payload-deployment-timing = Время
rmc-payload-deployment-arrival-delay = Задержка прибытия
rmc-payload-deployment-drop-duration = Время падения
rmc-orbital-drop-open-delay = Открыть после посадки через
rmc-payload-deployment-launch-interval = Интервал запуска
rmc-orbital-drop-use-parachute = Парашюты
rmc-orbital-drop-use-parachute-tooltip = Только для красоты.
rmc-orbital-drop-show-landing-warning = Предупреждать о посадке
