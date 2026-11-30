rmc-intel-suffix = { $baseName } ({ $number })
rmc-intel-unlocked = { $baseName } ({ $unlocked })
rmc-intel-label-name = { $baseName } { $label }
rmc-intel-label-name-parenthetical = { $baseName } ({ $label })
rmc-intel-serial-name = { $baseName } #{ $serial }
rmc-intel-serial-examine = Серийный номер: { $serial }.
rmc-intel-announcement = ТЕХНИЧЕСКИЙ ОТЧЁТ: доступно очков: { $points }.
rmc-intel-announcement-gain = ТЕХНИЧЕСКИЙ ОТЧЁТ: доступно очков: { $points } (+{ $change }).
rmc-intel-reports = Отчёты
rmc-intel-folders = Папки
rmc-intel-manuals = Руководства
rmc-intel-data = Данные
rmc-intel-retrieve = Доставка
rmc-intel-misc = Разное
rmc-intel-personal = Личные зацепки
rmc-intel-data-disk-uploaded = { $baseName } (загружен)
rmc-intel-color-red = [color=#eb4034]красная[/color]
rmc-intel-color-black = [color=#000000]чёрная[/color]
rmc-intel-color-blue = [color=#3449eb]синяя[/color]
rmc-intel-color-yellow = [color=#ebe534]жёлтая[/color]
rmc-intel-color-white = [color=#ffffff]белая[/color]
rmc-intel-color-grey = [color=#949494]серая[/color]
rmc-intel-color-green = [color=#5dbf36]зелёная[/color]
rmc-intel-color-cracked-blue = [color=#3449eb]треснувшая синяя[/color]
rmc-intel-color-bloodied-blue = [color=#3449eb]окровавленная синяя[/color]
rmc-intel-color-unknown = без пометок
rmc-intel-clue-found = Вы разбираете кое-что: { $clue }
rmc-intel-personal-clues-added = В ваши личные зацепки добавлены новые.
rmc-intel-clue-label-number = #{ $number }
rmc-intel-clue-label-serial = #{ $serial }
rmc-intel-clue-label-unmarked = без видимой метки
rmc-intel-clue-paper-scrap = обрывок бумаги { $label } — { $area }.
rmc-intel-clue-progress-report = отчёт о ходе работ { $label } — { $area }.
rmc-intel-clue-folder = папка { $label } ({ $color }) — { $area }.
rmc-intel-clue-technical-manual = техническое руководство { $label } — { $area }.
rmc-intel-clue-experimental-device = { $name } { $label } — { $area }.
rmc-intel-clue-data-disk = диск [bold]{ $label }[/bold] ({ $color }), ключ расшифровки [bold]{ $key }[/bold] — { $area }.
rmc-intel-clue-data-terminal = Загрузить данные с терминала [bold]{ $label }[/bold], пароль [bold]{ $password }[/bold] — { $area }.
rmc-intel-clue-safe = Вскрыть сейф { $label }, кодовый замок [bold]{ $code }[/bold] — { $area }.
rmc-intel-data-terminal-password-prompt = Введите пароль
rmc-intel-data-terminal-no-power = У терминала нет питания!
rmc-intel-data-terminal-no-comms = Терминал мигает ошибкой подключения к сети.
rmc-intel-data-terminal-wrong-password = Терминал не принимает пароль.
rmc-intel-data-terminal-started = Вы начинаете загрузку данных.
rmc-intel-data-terminal-uploading = Похоже, терминал уже загружает данные. Лучше проследить, чтобы ничто не помешало!
rmc-intel-data-terminal-finished = Терминал тихо пищит, завершая загрузку.
rmc-intel-data-terminal-complete = На экране сообщение, что загрузка данных успешно завершена.
rmc-intel-disk-reader-key-prompt = Введите ключ шифрования
rmc-intel-disk-reader-no-power = У терминала радиоразведки нет питания.
rmc-intel-disk-reader-occupied = В терминале радиоразведки уже есть диск, дождитесь окончания!
rmc-intel-disk-reader-empty = В терминал радиоразведки не вставлен диск.
rmc-intel-disk-reader-wrong-key = Считыватель жужжит и выплёвывает диск.
rmc-intel-disk-reader-insert-failed = Диск не вставить.
rmc-intel-disk-reader-started = Вы вставляете диск и вводите ключ расшифровки.
rmc-intel-disk-reader-finished = Терминал радиоразведки тихо пищит, завершает загрузку и выдаёт диск.
rmc-intel-disk-reader-power-lost = В зоне пропало питание: терминал радиоразведки отключается посреди работы и выдаёт диск.
rmc-intel-disk-reader-disk-complete = Считыватель сообщает, что этот диск уже прочитан, и не принимает его.
rmc-intel-safe-code-prompt = Введите код сейфа.
rmc-intel-safe-wrong-code = Сейф не открывается.
rmc-intel-safe-complete = Сейф открывается.
rmc-intel-reading-start = Вы начинаете читать: { $thing }.
rmc-intel-reading-cancelled = Вы отвлекаетесь и теряете мысль, придётся читать заново.
rmc-intel-reading-inactive = Ничего полезного вы не замечаете. Наверное, нужно найти инструкцию к этому на обрывке бумаги.
rmc-intel-reading-finished = Вы дочитали: { $thing }.
rmc-intel-console-typing-start = Вы начинаете вводить разведданные в компьютер...
rmc-intel-console-typing-no-new = Вы начинаете вводить разведданные в компьютер... но добавить вам нечего...
rmc-intel-console-typing-cancelled = Вы отвлекаетесь и теряете мысль, придётся вводить заново...
rmc-intel-console-submit-no-new = ...но добавить вам нечего...
rmc-intel-console-submit-done = ...готово! Загружено записей: { $amount }!
rmc-intel-survivor-pickup =
    { CAPITALIZE($thing) } мне ни к чему.
    Сначала нужно добраться до помощи.
rmc-intel-survivor-read =
    Читать { $thing } мне незачем.
    Сначала нужно добраться до помощи.
rmc-intel-survivor-xeno-pull =
    Если тащить с собой { $thing }, я только замедлюсь.
    Сначала нужно добраться до помощи.
rmc-intel-survivor-corpse-pull =
    { CAPITALIZE($thing) } уже не спасти, это только замедлит меня.
    Сначала нужно добраться до помощи.
rmc-ui-intel-title = Задачи технологического древа морпехов
rmc-ui-intel-header = [bold]Задачи технологического древа морпехов[/bold]
rmc-ui-intel-tech-points = [bold]Очки технологий[/bold]
rmc-ui-intel-tier = [bold]Уровень[/bold]
rmc-ui-intel-objectives = [bold]Задачи[/bold]
rmc-ui-intel-documents = [color=#5B88B0]Документы:[/color]
rmc-ui-intel-upload-data = [color=#5B88B0]Загрузка данных:[/color]
rmc-ui-intel-retrieve-items = [color=#5B88B0]Доставка предметов:[/color]
rmc-ui-intel-miscellaneous = [color=#5B88B0]Разное:[/color]
rmc-ui-intel-analyze-chemicals = [color=#5B88B0]Анализ химикатов:[/color]
rmc-ui-intel-rescue-survivors = [color=#5B88B0]Спасение выживших:[/color]
rmc-ui-intel-recover-corpses = [color=#5B88B0]Вывоз тел:[/color]
rmc-ui-intel-colony-comms = [color=#5B88B0]Связь колонии:[/color]
rmc-ui-intel-colony-power = [color=#5B88B0]Питание колонии:[/color]
rmc-ui-intel-clues = [bold]Зацепки[/bold]
rmc-ui-intel-search-placeholder = Поиск зацепок...
rmc-ui-intel-hide-areas = Скрыть зоны
rmc-ui-intel-show-areas = Показать зоны
rmc-ui-intel-clue-area-preposition = в
rmc-ui-intel-points-value = { $value }
rmc-ui-intel-tier-value = { $value }
rmc-ui-intel-total-credits = Всего заработано кредитов: { $value }
rmc-ui-intel-progress = { $current } / { $total }
rmc-ui-intel-infinite-progress = { $current } / ∞
rmc-ui-intel-colony-status =
    { $online ->
        [true] В сети.
       *[false] Не в сети.
    }
rmc-ui-tech-tier-header = [font size=14][bold]Уровень: { $tier }[/bold][/font]
rmc-ui-tech-points = [font size=14][bold]Очки: { $points }[/bold][/font]
rmc-ui-tech-points-value = Очки технологий: { $value }
rmc-ui-tech-repurchasable = Можно покупать повторно
rmc-ui-tech-incremental-price = Рост цены: +{ $increase } за покупку
rmc-ui-tech-purchase-button = Купить
rmc-ui-tech-information-header = [bold]Сведения[/bold]
rmc-ui-tech-name-label = [color=#5B88B0]Название:[/color]
rmc-ui-tech-description-label = [color=#5B88B0]Описание:[/color]
rmc-ui-tech-cost-label = [color=#5B88B0]Стоимость:[/color]
rmc-ui-tech-statistics-label = [color=#5B88B0]Характеристики:[/color]
rmc-intel-tech-unlock-tier-1-name = Открыть уровень 1
rmc-intel-tech-unlock-tier-2-name = Открыть уровень 2
rmc-intel-tech-unlock-tier-3-name = Открыть уровень 3
rmc-intel-tech-unlock-tier-4-name = Открыть уровень 4
rmc-intel-tech-unlock-tier-description = Переводит древо на другой уровень.
rmc-intel-tech-requisition-arc-name = Хамви ARC
rmc-intel-tech-requisition-arc-description = Открывает хамви в конфигурации ARC для поставки техники.
rmc-intel-tech-requisition-budget-name = Увеличение бюджета снабжения
rmc-intel-tech-requisition-budget-description = Выделяет снабжению ресурсы на закупки.
rmc-intel-tech-dropship-budget-name = Увеличение бюджета десантных кораблей
rmc-intel-tech-dropship-budget-description = Выделяет ресурсы фабрикатору десантных кораблей.
rmc-intel-tech-ob-he-name = Дополнительные снаряды ОБ — фугасные
rmc-intel-tech-ob-he-description = Фугасные снаряды для орбитальной бомбардировки, заряжаются в орбитальную пушку.
rmc-intel-tech-ob-incendiary-name = Дополнительные снаряды ОБ — зажигательные
rmc-intel-tech-ob-incendiary-description = Зажигательные снаряды для орбитальной бомбардировки, заряжаются в орбитальную пушку.
rmc-intel-tech-ob-cluster-name = Дополнительные снаряды ОБ — кассетные
rmc-intel-tech-ob-cluster-description = Осколочные кассетные снаряды для орбитальной бомбардировки, заряжаются в орбитальную пушку.
rmc-intel-tech-wake-troops-name = Разбудить дополнительные войска
rmc-intel-tech-wake-troops-description = Будит дополнительные войска для борьбы с любыми угрозами.
rmc-intel-tech-wake-specialist-name = Разбудить дополнительного специалиста
rmc-intel-tech-wake-specialist-description = Будит ещё одного специалиста для борьбы с любыми угрозами.
rmc-intel-tech-nuclear-device-name = Ядерное устройство
rmc-intel-tech-nuclear-device-description = Покупка ядерного устройства. Доступна только через 116 минут после начала операции. Это единственный способ быть уверенными.
rmc-intel-tech-announcement-special-assets-author = «АЛМАЙЕРУ» РАЗРЕШЕНЫ ОСОБЫЕ СРЕДСТВА
rmc-intel-tech-announcement-defcon-author = УРОВЕНЬ ГОТОВНОСТИ «АЛМАЙЕРА» ПОВЫШЕН
rmc-intel-tech-announcement-arc = Для этой операции разрешено развёртывание ARC.
rmc-intel-tech-announcement-requisition-budget = Для этой операции выделен дополнительный бюджет снабжения.
rmc-intel-tech-announcement-dropship-budget = Для этой операции выделены дополнительные очки фабрикатора деталей десантных кораблей.
rmc-intel-tech-announcement-tier-2 = УРОВЕНЬ УГРОЗЫ ПОВЫШЕН ДО 2. Для решения ситуации разрешены средства УРОВНЯ 2.
rmc-intel-tech-announcement-ob-he = Дополнительные боеголовки орбитальной бомбардировки (фугасные) доставлены в ASRS снабжения.
rmc-intel-tech-announcement-ob-incendiary = Дополнительные боеголовки орбитальной бомбардировки (зажигательные) доставлены в ASRS снабжения.
rmc-intel-tech-announcement-ob-cluster = Дополнительные боеголовки орбитальной бомбардировки (кассетные) доставлены в ASRS снабжения.
rmc-intel-tech-announcement-tier-3 = УРОВЕНЬ УГРОЗЫ ПОВЫШЕН ДО 3. Для решения ситуации разрешены средства УРОВНЯ 3.
rmc-intel-tech-announcement-wake-troops = Дополнительные войска выводятся из криосна.
rmc-intel-tech-announcement-wake-specialist = Ещё один специалист выводится из криосна.
rmc-intel-tech-announcement-tier-4 = УРОВЕНЬ УГРОЗЫ ПОВЫШЕН ДО 4. Для решения ситуации разрешены средства УРОВНЯ 4.
rmc-intel-tech-announcement-nuclear-device = Разрешено применение ядерного боеприпаса, он будет доставлен в отдел снабжения через ASRS.
rmc-intel-detector-not-on = Сначала включите детектор данных.
rmc-intel-detector-has-intel = Детектор данных обнаружил разведданные при вас.
rmc-intel-detector-no-intel = Детектор данных не реагирует.
rmc-intel-detector-cooldown = Детектору данных нужно остыть перед следующей самопроверкой.
rmc-intel-detector-self-check-examine = Используйте детектор данных на себе, чтобы проверить, нет ли при вас разведданных.
