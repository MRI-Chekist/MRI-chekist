cm-gun-unskilled = Похоже, вы не умеете пользоваться { $gun }
cm-gun-no-ammo-message = Патроны кончились!
cm-gun-use-delay = Перед следующим выстрелом нужно подождать { $seconds } с!
cm-gun-pump-examine = [bold]Перед выстрелом передёрните цевьё клавишей [color=cyan]особого действия[/color] (по умолчанию пробел).[/bold]
cm-gun-pump-first-with = Сначала передёрните цевьё клавишей { $key }!
cm-gun-pump-first = Сначала передёрните цевьё!
rmc-breech-loaded-open-shoot-attempt = Сначала закройте затвор!
rmc-breech-loaded-not-ready-to-shoot = Сначала откройте и закройте затвор!
rmc-breech-loaded-closed-load-attempt = Сначала откройте затвор!
rmc-breech-loaded-closed-extract-attempt = Сначала откройте затвор!
rmc-breech-loaded-toggle-attempt-cooldown = Нужно подождать, прежде чем снова { $action } затвор!
rmc-breech-loaded-open = открывать
rmc-breech-loaded-close = закрывать
rmc-wield-use-delay = Нужно подождать { $seconds } с, прежде чем взять { $wieldable } в две руки!
rmc-shoot-use-delay = Нужно подождать { $seconds } с, прежде чем стрелять из { $wieldable }!
rmc-shoot-harness-required = Нужен ремень
rmc-wear-smart-gun-required = Чтобы надеть это, нужен экипированный смартган.
rmc-gun-arc-blocked = Нельзя стрелять за пределами сектора обстрела оружия.
rmc-shoot-id-lock-unauthorized = Спуск заблокирован. Пользователь не авторизован.
rmc-id-lock-unauthorized = Действие запрещено. Пользователь не авторизован.
rmc-id-lock-authorization = Вы берёте { $gun } и регистрируете себя как владельца.
rmc-id-lock-authorization-combat = { $gun } пищит и регистрирует вас как владельца.
rmc-id-lock-toggle-lock = Вы { $action } блокировку по ID на { $gun }.
rmc-id-lock-color-unauthorized = red
rmc-id-lock-color-authorized = chartreuse
rmc-id-lock-toggle-on = включаете
rmc-id-lock-toggle-off = отключаете
rmc-iff-toggle = Вы { $action } систему «свой-чужой» на { $gun }.
rmc-iff-toggle-off = отключаете
rmc-iff-toggle-on = включаете
rmc-revolver-spin = Вы крутите барабан.
rmc-examine-text-weapon-accuracy = Текущий множитель точности: [color={ $colour }]{ TOSTRING($accuracy, "F2") }[/color].
rmc-examine-text-scatter-max = Текущий максимальный разброс: [color={ $colour }]{ TOSTRING($scatter, "F1") }[/color] град.
rmc-examine-text-scatter-min = Текущий минимальный разброс: [color={ $colour }]{ TOSTRING($scatter, "F1") }[/color] град.
rmc-examine-text-shots-to-max-scatter = Выстрелов до максимального разброса: [color={ $colour }]{ $shots }[/color].
rmc-examine-text-iff = [color=cyan]Это оружие пропускает союзников и стреляет сквозь них![/color]
rmc-examine-text-id-lock-no-user = [color=chartreuse]Не зарегистрировано. Возьмите в руки, чтобы стать владельцем.[/color]
rmc-examine-text-id-lock = [color=chartreuse]Зарегистрировано на [/color][color={ $color }]{ $name }[/color][color=chartreuse].[/color]
rmc-examine-text-id-lock-unlocked = [color=chartreuse]Зарегистрировано на [/color][color={ $color }]{ $name }[/color][color=chartreuse], но ограничения стрельбы сняты.[/color]
rmc-examine-text-execute = [color=red]При должном навыке из этого оружия можно казнить![/color]
rmc-gun-rack-examine = [bold]Перед выстрелом передёрните затвор клавишей [color=cyan]особого действия[/color] (по умолчанию пробел).[/bold]
rmc-gun-rack-first-with = Сначала передёрните затвор клавишей { $key }!
rmc-gun-rack-first = Сначала передёрните затвор!
rmc-assisted-reload-fail-angle = Чтобы перезарядить оружие { $target }, нужно стоять у него за спиной!
rmc-assisted-reload-fail-full = { CAPITALIZE($weapon) } у { $target } уже заряжен.
rmc-assisted-reload-fail-mismatch = { CAPITALIZE($ammo) } не подходит к { $weapon }!
rmc-assisted-reload-start-user = Вы начинаете перезаряжать { $weapon } у { $target }! Не двигайтесь...
rmc-assisted-reload-start-target = { $reloader } начинает перезаряжать ваш { $weapon }: { $ammo }! Не двигайтесь...
rmc-gun-stacks-hit-single = В яблочко!
rmc-gun-stacks-hit-multiple = В яблочко! Попаданий подряд: { $hits }!
rmc-gun-stacks-reset = { CAPITALIZE($weapon) } пищит: данные наведения потеряны, обычный режим стрельбы.
rmc-gun-shoot-air-self = ВЫ СТРЕЛЯЕТЕ В ВОЗДУХ ИЗ { CAPITALIZE($weapon) }!
rmc-gun-shoot-air-other = { CAPITALIZE($user) } СТРЕЛЯЕТ В ВОЗДУХ ИЗ { CAPITALIZE($weapon) }!
rmc-gun-shoot-air-blocked = Потолок над вами слишком плотный.
rmc-gun-shoot-air-examine = [bold]Чтобы выстрелить в воздух, нажмите клавишу [color=cyan]особого действия[/color] (по умолчанию пробел){ $harm ->
        [true] { " в боевом режиме" }
       *[false] { "" }
    }.[/bold]
rmc-flare-gun-examine = Обозначение последней выпущенной сигнальной ракеты: [color=#ad3b98][bold]{ $id }[/bold][/color]
expendable-light-starshell-ash-empty-name = пепел потухшей осветительной ракеты
expendable-light-starshell-ash-empty-desc = Выгоревшие остатки осветительной ракеты
