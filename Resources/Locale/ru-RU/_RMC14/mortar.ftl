rmc-mortar-deploy-start = Вы начинаете устанавливать { $mortar }.
rmc-mortar-deploy-end-not-planet = Вы устанавливаете переносной миномёт M402. Плохая идея.
rmc-mortar-shell-busy = { CAPITALIZE($mortar) } уже кто-то использует
rmc-mortar-not-aimed = { CAPITALIZE($mortar) } нужно сначала навести.
rmc-mortar-covered = Пожалуй, не стоит ставить { $mortar } в помещении.
rmc-mortar-target-invalid = По этой цели { $mortar } стрелять не может.
rmc-mortar-target-not-area = Эта зона вне границ!
rmc-mortar-target-covered = Цель не поразить. Наверное, она под землёй.
rmc-mortar-target-is-lz = Нельзя обстреливать зону высадки!
rmc-mortar-bad-idea = Вы понимаете, какая это плохая идея, и быстро останавливаетесь.
rmc-mortar-cant-insert = { CAPITALIZE($shell) } не лезет в { $mortar }!
rmc-mortar-not-deployed = Сначала нужно установить { $mortar }!
rmc-mortar-fire-cooldown = Ствол { $mortar } ещё раскалён. Подождите несколько секунд и не стреляйте.
rmc-mortar-less-accurate-with-range = [color=red]Чем дальше цель, тем ниже точность![/color]
rmc-mortar-target-start-self = Вы начинаете выставлять угол и дальность стрельбы { $mortar } под новые координаты.
rmc-mortar-target-start-others = { $user } начинает выставлять угол и дальность стрельбы { $mortar }.
rmc-mortar-target-finish-self = Вы выставили угол и дальность стрельбы { $mortar } под новые координаты.
rmc-mortar-target-finish-others = { $user } выставил угол и дальность стрельбы { $mortar }.
rmc-mortar-dial-start-self = Вы начинаете подкручивать угол и дальность стрельбы { $mortar } под новые координаты.
rmc-mortar-dial-start-others = { $user } начинает подкручивать угол и дальность стрельбы { $mortar }.
rmc-mortar-dial-finish-self = Вы подкрутили угол и дальность стрельбы { $mortar } под новые координаты.
rmc-mortar-dial-finish-others = { $user } подкрутил угол и дальность стрельбы { $mortar }.
rmc-mortar-shell-load-start-self = Вы начинаете заряжать { $shell } в { $mortar }.
rmc-mortar-shell-load-start-others = { $user } начинает заряжать { $shell } в { $mortar }.
rmc-mortar-shell-load-finish-self = Вы заряжаете { $shell } в { $mortar }.
rmc-mortar-shell-load-finish-others = { $user } заряжает { $shell } в { $mortar }
rmc-mortar-shell-fire = { CAPITALIZE($mortar) } стреляет!
rmc-mortar-shell-warning =
    СНАРЯД ПАДАЕТ { $direction ->
        [NORTH] К СЕВЕРУ
        [NORTHEAST] К СЕВЕРО-ВОСТОКУ
        [EAST] К ВОСТОКУ
        [SOUTHEAST] К ЮГО-ВОСТОКУ
        [SOUTH] К ЮГУ
        [SOUTHWEST] К ЮГО-ЗАПАДУ
        [WEST] К ЗАПАДУ
        [NORTHWEST] К СЕВЕРО-ЗАПАДУ
       *[other] В СТОРОНУ { $direction }
    } ОТ ВАС
rmc-mortar-shell-warning-above = СНАРЯД ПАДАЕТ ПРЯМО НА ВАС
rmc-mortar-shell-impact-warning =
    СНАРЯД ВОТ-ВОТ УДАРИТ { $direction ->
        [NORTH] К СЕВЕРУ
        [NORTHEAST] К СЕВЕРО-ВОСТОКУ
        [EAST] К ВОСТОКУ
        [SOUTHEAST] К ЮГО-ВОСТОКУ
        [SOUTH] К ЮГУ
        [SOUTHWEST] К ЮГО-ЗАПАДУ
        [WEST] К ЗАПАДУ
        [NORTHWEST] К СЕВЕРО-ЗАПАДУ
       *[other] В СТОРОНУ { $direction }
    } ОТ ВАС
rmc-mortar-shell-impact-warning-above = СНАРЯД ВОТ-ВОТ УДАРИТ ПРЯМО ПО ВАМ
rmc-mortar-interface = Интерфейс миномёта
rmc-mortar-target-title = Координаты цели
rmc-mortar-offset-title = Смещение цели
rmc-mortar-target-x = Цель X:
rmc-mortar-target-y = Цель Y:
rmc-mortar-target-set = Задать цель
rmc-mortar-target-too-close = Нельзя навестись на эти координаты: слишком близко к миномёту.
rmc-mortar-target-too-far = Нельзя навестись на эти координаты: слишком далеко от миномёта.
rmc-mortar-offset-x = Смещение X:
rmc-mortar-offset-y = Смещение Y:
rmc-mortar-offset-set = Задать смещение
rmc-mortar-offset-too-far = Нельзя сместиться на эти координаты: слишком далеко от исходной цели.
rmc-mortar-offset-too-close = Нельзя сместиться на эти координаты: слишком близко к миномёту.
rmc-mortar-offset-max =
    Макс.
    смещение: { $max }
rmc-mortar-view-camera =
    Смотреть
    камеру
rmc-mortar-camera-title = Камера миномёта
rmc-mortar-camera-name = Пара-камера ({ $x }):({ $y })
rmc-mortar-toggle-mode = Переключить режим наведения
rmc-mortar-toggle-mode-message = Переключиться между наведением по координатам и по лазеру
rmc-mortar-coordinates-mode-switched-self = Вы переключаете { $mortar } на наведение по координатам.
rmc-mortar-laser-mode-switched-self = Вы переключаете { $mortar } на лазерное наведение.
rmc-mortar-coordinates-mode-switched-others = { $user } переключает { $mortar } на наведение по координатам.
rmc-mortar-laser-mode-switched-others = { $user } переключает { $mortar } на лазерное наведение.
rmc-mortar-linking-start = Вы начинаете связывать { $laserDesignator } с { $mortar }.
rmc-mortar-laser-linked-self = Вы связали { $laserDesignator } с { $mortar }.
rmc-mortar-laser-linked-others = { $user } связал { $laserDesignator } с { $mortar }.
rmc-mortar-already-linking = { CAPITALIZE($mortar) } уже связывают с лазерным целеуказателем.
rmc-mortar-no-laser-target = У { $mortar } нет лазерной цели!
rmc-mortar-no-laser-designator = У { $mortar } нет связанного лазерного целеуказателя!
rmc-mortar-in-coordinates-mode = { CAPITALIZE($mortar) } сейчас в режиме наведения по координатам.
rmc-mortar-in-laser-mode = { CAPITALIZE($mortar) } сейчас в режиме лазерного наведения.
rmc-mortar-laser-aimed = { CAPITALIZE($mortar) } наведён на цель и готов к стрельбе!
rmc-mortar-toggle-mode-hint = [color=cyan]Alt + клик по миномёту переключает режим наведения.[/color]
rmc-mortar-dial-coordinates = { CAPITALIZE($mortar) } в режиме лазерного наведения. Чтобы подкрутить координаты, переключитесь на наведение по координатам!
rmc-mortar-beeping = пищит!
rmc-mortar-beeping-warning = тревожно пищит!
rmc-mortar-targeting = { CAPITALIZE($mortar) } ещё наводится.
