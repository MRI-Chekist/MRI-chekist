cmd-hint-float = [float]
cmd-invalid-arg-number-error = Недопустимое число аргументов.
cmd-parse-failure-integer = { $arg } не является допустимым integer.
cmd-parse-failure-float = { $arg } не является допустимым float.
cmd-parse-failure-bool = { $arg } не является допустимым bool.
cmd-parse-failure-uid = { $arg } не является допустимым UID сущности.
cmd-parse-failure-mapid = { $arg } не является допустимым MapId.
cmd-parse-failure-enum = { $arg } не является { $enum } Enum.
cmd-parse-failure-grid = { $arg } не является допустимым гридом.
cmd-parse-failure-cultureinfo = "{ $arg }" не является допустимым CultureInfo.
cmd-parse-failure-entity-exist = UID { $arg } не соответствует существующей сущности.
cmd-parse-failure-session = Не существует сессии с именем пользователя: { $username }
cmd-error-file-not-found = Не удалось найти файл: { $file }.
cmd-error-dir-not-found = Не удалось найти директорию: { $dir }.
cmd-failure-no-attached-entity = Нет сущности привязанной к этой оболочке.
cmd-help-desc = Выводит общую справку или справку по определённой команде.
cmd-help-help =
    Использование: help [имя команды]
    Без имени команды выводит общую справку. С именем команды выводит справку по этой команде.
cmd-help-no-args = Чтобы получить справку по определённой команде, используйте 'help <command>'. Для получения списка всех доступных команд используйте 'list'. Для поиска по командам используйте 'list <filter>'.
cmd-help-unknown = Неизвестная команда: { $command }
cmd-help-top = { $command } — { $description }
cmd-help-invalid-args = Недопустимое количество аргументов.
cmd-help-arg-cmdname = [имя команды]
cmd-cvar-desc = Получает или устанавливает CVar.
cmd-cvar-help =
    Использование: cvar <name | ?> [значение]
    Если передано значение, оно разбирается и сохраняется как новое значение CVar.
    Если нет, выводится текущее значение CVar.
    'cvar ?' выводит список всех зарегистрированных CVar.
cmd-cvar-invalid-args = Должно быть представлено ровно один или два аргумента.
cmd-cvar-not-registered = CVar '{ $cvar }' не зарегистрирован. Используйте 'cvar ?' для получения списка всех зарегистрированных CVar-ов.
cmd-cvar-parse-error = Введённое значение имеет неправильный формат для типа { $type }
cmd-cvar-compl-list = Список доступных CVar-ов
cmd-cvar-arg-name = <имя | ?>
cmd-cvar-value-hidden = <value hidden>
cmd-cvar_subs-desc = Выводит список OnValueChanged на которые подписал CVar.
cmd-cvar_subs-help = Использование: cvar_subs <name>
cmd-cvar_subs-invalid-args = Должно быть представлено ровно один аргумент.
cmd-cvar_subs-arg-name = <имя>
cmd-list-desc = Выводит список доступных команд с опциональным поисковым фильтром.
cmd-list-help =
    Использование: list [фильтр]
    Выводит все доступные команды. Если передан аргумент, команды фильтруются по имени.
cmd-list-heading = SIDE NAME            DESC{ "\u000A" }-------------------------{ "\u000A" }
cmd-list-arg-filter = [фильтр]
cmd-remoteexec-desc = Выполняет команду на стороне сервера.
cmd-remoteexec-help =
    Использование: > <command> [arg] [arg] [arg...]
    Выполняет команду на стороне сервера. Это необходимо, если на клиенте имеется команда с таким же именем, так как при простом выполнении команды сначала будет запущена команда на клиенте.
cmd-gc-desc = Запускает GC (Garbage Collector, Сборка мусора)
cmd-gc-help =
    Использование: gc [поколение]
    Запускает сборщик мусора через GC.Collect().
    Если передан аргумент, он разбирается как номер поколения GC и вызывается GC.Collect(int).
    Команда 'gfc' выполняет полную сборку со сжатием LOH.
cmd-gc-failed-parse = Не удалось спарсить аргумент.
cmd-gc-arg-generation = [поколение]
cmd-gcf-desc = Запускает GC, полную, со сжатием 'кучи больших объектов' (LOH-compacting) и всего.
cmd-gcf-help =
    Использование: gcf
    Выполняет полный GC.Collect(2, GCCollectionMode.Forced, true, true) со сжатием LOH.
    Внимание: скорее всего, игра зависнет на сотни миллисекунд.
cmd-gc_mode-desc = Изменяет/отображает режим задержки GC
cmd-gc_mode-help =
    Использование: gc_mode [тип]
    Без аргумента выводит текущий режим задержки GC.
    С аргументом разбирает его как GCLatencyMode и устанавливает этот режим.
cmd-gc_mode-current = текущий режим задержки gc: { $prevMode }
cmd-gc_mode-possible = возможные режимы:
cmd-gc_mode-option = - { $mode }
cmd-gc_mode-unknown = неизвестный режим задержки gc: { $arg }
cmd-gc_mode-attempt = попытка изменения режима задержки gc: { $prevMode } -> { $mode }
cmd-gc_mode-result = полученный режим задержки gc: { $mode }
cmd-gc_mode-arg-type = [тип]
cmd-mem-desc = Выводит информацию об управляемой памяти.
cmd-mem-help = Использование: mem
cmd-mem-report =
    Размер кучи: { TOSTRING($heapSize, "N0") }
    Всего распределено: { TOSTRING($totalAllocated, "N0") }
cmd-physics-overlay = { $overlay } не является распознанным оверлеем
cmd-lsasm-desc = Выводит список загруженных сборок по контексту загрузки.
cmd-lsasm-help = Использование: lsasm
cmd-exec-desc = cmd-exec-desc = Исполняет скриптовый файл из записываемых пользовательских данных игры.
cmd-exec-help =
    Использование: exec <fileName>
    Каждая строка файла выполняется как отдельная команда, если не начинается с #
cmd-exec-arg-filename = <имя файла>
cmd-dump_net_comps-desc = Выводит таблицу сетевых компонентов.
cmd-dump_net_comps-help = Использование: dump_net-comps
cmd-dump_net_comps-error-writeable = Регистрация всё ещё доступна для записи, сетевые идентификаторы не были сгенерированы.
cmd-dump_net_comps-header = Регистрации сетевых компонентов:
cmd-dump_event_tables-desc = cmd-dump_event_tables-desc = Выводит таблицы направленных событий для сущности.
cmd-dump_event_tables-help = Использование: dump_event_tables <entityUid>
cmd-dump_event_tables-missing-arg-entity = Отсутствует аргумент сущности
cmd-dump_event_tables-error-entity = Недопустимая сущность
cmd-dump_event_tables-arg-entity = <entityUid>
cmd-monitor-desc = cmd-monitor-desc = Переключение отладочного монитора в меню F3.
cmd-monitor-help =
    Использование: monitor <name>
    Доступные мониторы: { $monitors }
    Особые значения "-all" и "+all" скрывают или показывают все мониторы.
cmd-monitor-arg-monitor = <monitor>
cmd-monitor-invalid-name = Недопустимое имя монитора
cmd-monitor-arg-count = Отсутствует аргумент монитора
cmd-monitor-minus-all-hint = Скрывает все мониторы
cmd-monitor-plus-all-hint = Показывает все мониторы
cmd-set-ambient-light-desc = Позволяет установить окружающее освещение для указанной карты, в формате SRGB.
cmd-set-ambient-light-help = Использование: setambientlight [mapid] [r g b a]
cmd-set-ambient-light-parse = Не удалось спарсить аргументы как байтовые значения цветов.
cmd-savemap-desc = Сохраняет карту на диск. Не будет сохранять карту после инициализации, если это не будет сделано принудительно.
cmd-savemap-help = Использование: savemap <MapID> <Path> [force]
cmd-savemap-not-exist = Целевая карта не существует.
cmd-savemap-init-warning = Попытка сохранить карту после инициализации без принудительного сохранения.
cmd-savemap-attempt = Попытка сохранить карту { $mapId } в { $path }.
cmd-savemap-success = Карта успешно сохранена.
cmd-savemap-error = Не удалось сохранить карту! См. серверные логи для деталей.
cmd-hint-savemap-id = <MapID>
cmd-hint-savemap-path = <Путь>
cmd-hint-savemap-force = [bool]
cmd-loadmap-desc = Loads a map from disk into the game.
cmd-loadmap-help = Использование: loadmap <MapID> <Path> [x] [y] [rotation] [consistentUids]
cmd-loadmap-nullspace = Вы не можеге загрузить в карту 0.
cmd-loadmap-exists = Карта { $mapId } уже существует.
cmd-loadmap-success = Карта { $mapId } была загружена из { $path }.
cmd-loadmap-error = При загрузке карты из { $path } произошла ошибка.
cmd-hint-loadmap-x-position = [позиция x]
cmd-hint-loadmap-y-position = [позиция y]
cmd-hint-loadmap-rotation = [вращение]
cmd-hint-loadmap-uids = [float]
cmd-hint-savebp-id = <Grid EntityID>
cmd-flushcookies-desc = Сброс хранилища CEF-cookie на диск.
cmd-flushcookies-help =
    Гарантирует сохранение cookie на диск на случай некорректного завершения.
    Сама операция выполняется асинхронно.
cmd-ldrsc-desc = Предварительно кэширует ресурс.
cmd-ldrsc-help = Использование: ldrsc <path> <type>
cmd-rldrsc-desc = Перезагружает ресурсы.
cmd-rldrsc-help = Использование: rldrsc <path> <type>
cmd-gridtc-desc = Получить количество плиток в гриде.
cmd-gridtc-help = Использование: gridtc <gridId>
# Client-side commands
cmd-guidump-desc = Дамп дерева интерфейса в /guidump.txt в данные пользователя.
cmd-guidump-help = Использование: guidump
cmd-uitest-desc = Открыть UI окно для тестирования.
cmd-uitest-help = Использование: uitest
cmd-uitest2-desc = Открывает UI контрольного тестирования ОС.
cmd-uitest2-help = Использование: uitest2 <tab>
cmd-uitest2-arg-tab = <tab>
cmd-uitest2-error-args = Ожидается не более одного аргумента
cmd-uitest2-error-tab = Недопустимая вкладка: '{ $value }'
cmd-uitest2-title = UITest2
cmd-setclipboard-desc = Устанавливает системный буфер обмена.
cmd-setclipboard-help = Использование: setclipboard <text>
cmd-getclipboard-desc = Получает системный буфер обмена.
cmd-getclipboard-help = Использование: Getclipboard
cmd-togglelight-desc = Переключает рендеринг света.
cmd-togglelight-help = Использование: togglelight
cmd-togglefov-desc = Переключает поле зрения клиента.
cmd-togglefov-help = Использование: togglefov
cmd-togglehardfov-desc = Включает жёсткое поле зрения клиента. (для отладки space-station-14#2353)
cmd-togglehardfov-help = Использование: togglehardfov
cmd-toggleshadows-desc = Переключение рендеринга теней.
cmd-toggleshadows-help = Использование: toggleshadows
cmd-togglelightbuf-desc = Переключение рендеринга освещения. Сюда входят тени, но не поле зрения.
cmd-togglelightbuf-help = Использование: togglelightbuf
cmd-chunkinfo-desc = Получает информацию о чанке под курсором мыши.
cmd-chunkinfo-help = Использование: chunkinfo
cmd-rldshader-desc = Перезагружает все шейдеры.
cmd-rldshader-help = Использование: rldshader
cmd-cldbglyr-desc = Переключение слоёв отладки поле зрения и освещения.
cmd-cldbglyr-help =
    Использование: cldbglyr <layer>: переключить слой <layer>
    cldbglyr: выключить все слои
cmd-key-info-desc = Информация о ключе для клавиши.
cmd-key-info-help = Использование: keyinfo <Key>
cmd-bind-desc = Привязывает комбинацию клавиш ввода с командой ввода.
cmd-bind-help =
    Использование: bind { cmd-bind-arg-key } { cmd-bind-arg-mode } { cmd-bind-arg-command }
    Привязки при этом НЕ сохраняются автоматически.
    Чтобы сохранить привязки, используйте команду 'svbind'.
cmd-bind-arg-key = <KeyName>
cmd-bind-arg-mode = <BindMode>
cmd-bind-arg-command = <InputCommand>
cmd-net-draw-interp-desc = Переключает отладочный рисунок сетевой интерполяции.
cmd-net-draw-interp-help = Использование: net_draw_interp
cmd-net-watch-ent-desc = Выводит на консоль все сетевые обновления для EntityId..
cmd-net-watch-ent-help = Использование: net_watchent <0|EntityUid>
cmd-net-refresh-desc = Запрашивает полное состояние сервера.
cmd-net-refresh-help = Использование: net_refresh
cmd-net-entity-report-desc = Переключает панель отчёта о сетевых сущностях.
cmd-net-entity-report-help = Использование: net_entityreport
cmd-fill-desc = Заполнить консоль для отладки.
cmd-fill-help = Заполняет консоль бессмыслицей для отладки.
cmd-cls-desc = Очищает консоль.
cmd-cls-help = Очищает отладочную консоль.
cmd-sendgarbage-desc = Отправляет мусор на сервер.
cmd-sendgarbage-help = Сервер ответит 'no u'
cmd-loadgrid-desc = Загружает грид из файла на существующую карту.
cmd-loadgrid-help = Использование: loadgrid <MapID> <Path> [x y] [rotation] [storeUids]
cmd-loc-desc = Выводит абсолютное местоположение сущности игрока в консоль.
cmd-loc-help = Использование: loc
cmd-tpgrid-desc = Телепортирует грид в новое место.
cmd-tpgrid-help = Использование: tpgrid <gridId> <X> <Y> [<MapId>]
cmd-rmgrid-desc = Удаляет грид с карты. Вы не можете удалить стандартный грид.
cmd-rmgrid-help = Использование: rmgrid <gridId>
cmd-mapinit-desc = Запускает инициализацию карты на карте.
cmd-mapinit-help = Использование: mapinit <mapID>
cmd-lsmap-desc = Перечисляет карты.
cmd-lsmap-help = Использование: lsmap
cmd-lsgrid-desc = Перечисляет гриды.
cmd-lsgrid-help = Использование: lsgrid
cmd-addmap-desc = Добавляет в раунд новую пустую карту. Если mapID уже существует, то команда ничего не сделает.
cmd-addmap-help = Использование: addmap <mapID> [pre-init]
cmd-rmmap-desc = Удаляет карту из мира. Вы не можете удалить nullspace.
cmd-rmmap-help = Использование: rmmap <mapId>
cmd-savegrid-desc = Сохраняет грид на диск.
cmd-savegrid-help = Использование: savegrid <gridID> <Path>
cmd-testbed-desc = Загружает физический испытательный стенд на указанной карте.
cmd-testbed-help = Использование: testbed <mapid> <test>
cmd-addcomp-desc = Добавляет компонент к сущности.
cmd-addcomp-help = Использование: addcomp <uid> <componentName>
cmd-addcompc-desc = Добавляет компонент к сущности на стороне клиента.
cmd-addcompc-help = Использование: addcompc <uid> <componentName>
cmd-rmcomp-desc = Удаляет компонент у сущности.
cmd-rmcomp-help = Использование: rmcomp <uid> <componentName>
cmd-rmcompc-desc = Удаляет компонент у сущности на стороне клиента.
cmd-rmcompc-help = Использование: rmcomp <uid> <componentName>
cmd-addview-desc = Позволяет подписаться на просмотр сущности в целях отладки.
cmd-addview-help = Использование: addview <entityUid>
cmd-addviewc-desc = Позволяет подписаться на просмотр сущности в целях отладки.
cmd-addviewc-help = Использование: addview <entityUid>
cmd-removeview-desc = Позволяет отписаться от просмотра сущности в целях отладки.
cmd-removeview-help = Использование: removeview <entityUid>
cmd-loglevel-desc = Изменяет уровень логирования для предоставленного sawmill.
cmd-loglevel-help =
    Использование: loglevel <sawmill> <level>
    sawmill: метка перед сообщениями журнала. Для неё и задаётся уровень.
    level: уровень журнала. Должен совпадать с одним из значений перечисления LogLevel.
cmd-testlog-desc = Записывает протокол тестов в sawmill.
cmd-testlog-help =
    Использование: testlog <sawmill> <level> <message>
    sawmill: метка перед сообщением журнала.
    level: уровень журнала. Должен совпадать с одним из значений перечисления LogLevel.
    message: текст сообщения. Если в нём есть пробелы, возьмите его в двойные кавычки.
cmd-vv-desc = Открывает просмотр переменных.
cmd-vv-help = Использование: vv <entity ID|IoC interface name|SIoC interface name>
cmd-showvelocities-desc = Отображает угловую и линейную скорости.
cmd-showvelocities-help = Использование: showvelocities
cmd-setinputcontext-desc = Устанавливает активный контекст ввода.
cmd-setinputcontext-help = Использование: setinputcontext <context>
cmd-forall-desc = Запускает команду для всех сущностей с данным компонентом.
cmd-forall-help = Использование: forall <bql query> do <command...>
cmd-delete-desc = Удаляет сущность с указанным ID.
cmd-delete-help = Использование: delete <entity UID>
# System commands
cmd-showtime-desc = Показывает время сервера.
cmd-showtime-help = Использование: showtime
cmd-restart-desc = Корректно перезапускает сервер (не только раунд).
cmd-restart-help = Использование: restart
cmd-shutdown-desc = Корректно выключает сервер.
cmd-shutdown-help = Использование: shutdown
cmd-saveconfig-desc = Сохраняет конфигурацию клиента в файл конфигурации.
cmd-saveconfig-help = Использование: saveconfig
cmd-netaudit-desc = Выводит информацию о безопасности NetMsg..
cmd-netaudit-help = Использование: netaudit
# Player commands
cmd-tp-desc = Телепортирует игрока в любую точку в раунде.
cmd-tp-help = Использование: tp <x> <y> [<mapID>]
cmd-tpto-desc = Телепортирует текущего игрока или указанных игроков/сущностей к местоположению первого игрока/сущности.
cmd-tpto-help = Использование: tpto <username|uid> [username|NetEntity]...
cmd-tpto-destination-hint = точка назначения (NetEntity или имя пользователя)
cmd-tpto-victim-hint = телепортируемая сущность (NetEntity или имя пользователя)
cmd-tpto-parse-error = Не удается разрешить сущность или игрока: { $str }
cmd-listplayers-desc = Перечисляет всех игроков, подключённых в данный момент.
cmd-listplayers-help = Использование: listplayers
cmd-kick-desc = Кикает подключённого игрока с сервера, отключая его.
cmd-kick-help = Использование: kick <PlayerIndex> [<Reason>]
# Spin command
cmd-spin-desc = Заставляет сущность вращаться. Сущность по умолчанию является надклассом прикреплённого игрока.
cmd-spin-help = Использование: spin velocity [drag] [entityUid]
# Localization command
cmd-rldloc-desc = Перезагружает локализацию (клиент и сервер).
cmd-rldloc-help = Использование: rldloc
# Debug entity controls
cmd-spawn-desc = Создаёт сущность определённого типа.
cmd-spawn-help = Использование: spawn <prototype> OR spawn <prototype> <relative entity ID> OR spawn <prototype> <x> <y>
cmd-cspawn-desc = Спавнит сущность определённого типа у ваших ног на стороне клиента.
cmd-cspawn-help = Использование: cspawn <entity type>
cmd-scale-desc = Грубо увеличивает или уменьшает размер сущности.
cmd-scale-help = Использование: scale <entityUid> <float>
cmd-dumpentities-desc = Дамп списка объектов.
cmd-dumpentities-help = Выводит список сущностей: UID и прототип.
cmd-getcomponentregistration-desc = Получает информацию о регистрации компонента.
cmd-getcomponentregistration-help = Использование: getcomponentregistration <componentName>
cmd-showrays-desc = Переключает отладку отображения физических лучей. Необходимо указать целое число для <продлжительности жизни луча>.
cmd-showrays-help = Использование: showrays <raylifetime>
cmd-disconnect-desc = Немедленно отключиться от сервера и вернуться в главное меню.
cmd-disconnect-help = Использование: disconnect
cmd-entfo-desc = Отображает подробную диагностику сущности.
cmd-entfo-help =
    Использование: entfo <entityuid>
    Перед UID сущности можно поставить 'c', чтобы перевести его в клиентский UID.
cmd-fuck-desc = Вызывает исключение.
cmd-fuck-help = Использование: fuck
cmd-showpos-desc = Включает отрисовку для всех позиций сущностей на экране.
cmd-showpos-help = Использование: showpos
cmd-showrot-desc = Включает отрисовку для всех вращений сущностей на экране.
cmd-showrot-help = Использование: showrot
cmd-showvel-desc = Включает отрисовку для всех ускорений сущностей на экране.
cmd-showvel-help = Использование: showvel
cmd-showangvel-desc = Включает отрисовку для всех угловых ускорений сущностей на экране.
cmd-showangvel-help = Использование: showangvel
cmd-sggcell-desc = Перечисляет сущности в ячейке сетки привязки..
cmd-sggcell-help = Использование: sggcell <gridID> <vector2i>\nПараметр vector2i имеет вид x<int>,y<int>.
cmd-overrideplayername-desc = Изменяет имя, используемое при попытке подключения к серверу.
cmd-overrideplayername-help = Использование: overrideplayername <name>
cmd-showanchored-desc = Показывает закреплённые объекты на определённой плитке.
cmd-showanchored-help = Использование: showanchored
cmd-dmetamem-desc = Выводит члены типа в формате, подходящем для файла конфигурации песочницы.
cmd-dmetamem-help = Использование: dmetamem <type>
cmd-launchauth-desc = Загрузить токены аутентификации из данных лаунчера, чтобы облегчить тестирование работающих серверов.
cmd-launchauth-help = Использование: launchauth <account name>
cmd-lightbb-desc = Переключить отображение световой ограничительной рамки.
cmd-lightbb-help = Использование: lightbb
cmd-monitorinfo-desc = Информация о мониторах.
cmd-monitorinfo-help = Использование: monitorinfo <id>
cmd-setmonitor-desc = Установить монитор.
cmd-setmonitor-help = Использование: setmonitor <id>
cmd-physics-desc = Показывает наложение отладочной физики. Аргумент определяет наложение.
cmd-physics-help = Использование: physics <aabbs / com / contactnormals / contactpoints / distance / joints / shapeinfo / shapes>
cmd-hardquit-desc = Мгновенно убивает игровой клиент.
cmd-hardquit-help = Мгновенно закрывает клиент, не оставляя следов. Сервер о выходе не узнает.
cmd-quit-desc = Корректное завершение работы клиента игры.
cmd-quit-help = Корректно закрывает клиент, уведомив подключённый сервер.
cmd-csi-desc = Открывает интерактивную консоль C#.
cmd-csi-help = Использование: csi
cmd-scsi-desc = Открывает интерактивную консоль C# на сервере.
cmd-scsi-help = Использование: scsi
cmd-watch-desc = Открывает окно просмотра переменных.
cmd-watch-help = Использование: watch
cmd-showspritebb-desc = Переключить отображение границ спрайта.
cmd-showspritebb-help = Использование: showspritebb
cmd-togglelookup-desc = Показывает/скрывает границы списка сущностей с помощью наложения.
cmd-togglelookup-help = Использование: togglelookup
cmd-net_entityreport-desc = Переключает панель отчёта о сетевых сущностях.
cmd-net_entityreport-help = Использование: net_entityreport
cmd-net_refresh-desc = Запрашивает полное состояние сервера.
cmd-net_refresh-help = Использование: net_refresh
cmd-net_graph-desc = Переключает панель статистики сети.
cmd-net_graph-help = Использование: net_graph
cmd-net_watchent-desc = Выводит в консоль все сетевые обновления для EntityId.
cmd-net_watchent-help = Использование: net_watchent <0|EntityUid>
cmd-net_draw_interp-desc = Переключает отладочную отрисовку сетевой интерполяции.
cmd-net_draw_interp-help = Использование: net_draw_interp <0|EntityUid>
cmd-vram-desc = Отображает статистику использования видеопамяти игрой.
cmd-vram-help = Использование: vram
cmd-showislands-desc = Показывает текущие физические тела, задействованные в каждом physics island.
cmd-showislands-help = Использование: showislands
cmd-showgridnodes-desc = Показывает узлы для разделения грида.
cmd-showgridnodes-help = Использование: showgridnodes
cmd-profsnap-desc = Сделать снимок профилирования.
cmd-profsnap-help = Использование: profsnap
cmd-devwindow-desc = Окно разработки.
cmd-devwindow-help = Использование: devwindow
cmd-scene-desc = Немедленно сменяет UI сцены/состояния..
cmd-scene-help = Использование: scene <className>
cmd-szr_stats-desc = Сообщить статистику сериализатора.
cmd-szr_stats-help = Использование: szr_stats
cmd-hwid-desc = Возвращает текущий HWID (HardWare ID).
cmd-hwid-help = Использование: hwid
cmd-vvread-desc = Получить значение пути с помощью VV (Просмотра переменных/View Variables).
cmd-vvread-help = Использование: vvread <path>
cmd-vvwrite-desc = зменить значение пути с помощью VV (Просмотра переменных/View Variables).
cmd-vvwrite-help = Использование: vvwrite <path>
cmd-vvinvoke-desc = Вызов/запуск пути с аргументами с помощью VV.
cmd-vvinvoke-help = Использование: vvinvoke <path> [arguments...]
cmd-dump_dependency_injectors-desc = Дамп кэша инжектора зависимостей IoCManager.
cmd-dump_dependency_injectors-help = Использование: dump_dependency_injectors
cmd-dump_dependency_injectors-total-count = Общее количество: { $total }
cmd-dump_netserializer_type_map-desc = Дамп карты типов NetSerializer и хеша сериализатора.
cmd-dump_netserializer_type_map-help = Использование: dump_netserializer_type_map
cmd-hub_advertise_now-desc = Немедленно разместить сервер в мастер хабе.
cmd-hub_advertise_now-help = Использование: hub_advertise_now
cmd-echo-desc = Вывести аргументы в обратно консоль.
cmd-echo-help = Использование: echo "<message>"
cmd-vfs_ls-desc = Перечислить содержимое каталогов в VFS.
cmd-vfs_ls-help =
    Использование: vfs_list <path>
    Пример:
    vfs_list /Assemblies
cmd-vfs_ls-err-args = Нужен ровно 1 аргумент.
cmd-vfs_ls-hint-path = <путь>
cmd-reloadtiletextures-desc = Перезагрузить атлас текстур плиток для разрешения быстрой перезагрузки спрайтов плиток.
cmd-reloadtiletextures-help = Использование: reloadtiletextures
cmd-audio_length-desc = Отобразить длинну аудиофайла
cmd-audio_length-help = Использование: audio_length { cmd-audio_length-arg-file-name }
cmd-audio_length-arg-file-name = <имя файла>
cmd-pvs-override-info-desc = Выводит информацию о любых перезаписях PVS связанных с сущностью.
cmd-pvs-override-info-empty = У сущности { $nuid } нет перезаписей PVS.
cmd-pvs-override-info-global = У сущности { $nuid } есть глобальная перезапись.
cmd-pvs-override-info-clients = У сущности { $nuid } есть сессионная перезапись для { $clients }.
cmd-localization_set_culture-desc = Установить DefaultCulture для клиентского LocalizationManager.
cmd-localization_set_culture-help = Использование: localization_set_culture <cultureName>
cmd-localization_set_culture-culture-name = <cultureName>
cmd-localization_set_culture-changed = Локализация изменена на { $code } ({ $nativeName } / { $englishName })
