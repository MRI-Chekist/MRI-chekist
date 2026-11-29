rmc-dual-tube-must-hold = Чтобы переключить внутренний магазин, держите { $gun } в активной руке!
rmc-dual-tube-overloaded = Текущая трубка переполнена! { CAPITALIZE($gun) } выплёвывает патрон из патронника!
rmc-dual-tube-chamber-swap-on = Теперь патрон в патроннике будет меняться на патрон из другой трубки. Текущая трубка должна быть заполнена не до конца, иначе патрон вылетит из патронника.
rmc-dual-tube-chamber-swap-off = Патрон в патроннике больше не будет меняться на патрон из другой трубки.
rmc-dual-tube-verb = Переключить трубку дробовика
rmc-dual-tube-examine-tube =
    Активна [bold]{ $second ->
        [true] вторая
       *[false] первая
    }[/bold] трубка. В другой [color=cyan]{ $count }[/color] { $count ->
        [one] патрон
        [few] патрона
       *[other] патронов
    }.
rmc-dual-tube-examine-chamber-swap =
    Клавиша [color=cyan]смены режима огня[/color] включает смену патрона в патроннике. Сейчас смена [bold]{ $active ->
        [true] включена
       *[false] выключена
    }[/bold].
