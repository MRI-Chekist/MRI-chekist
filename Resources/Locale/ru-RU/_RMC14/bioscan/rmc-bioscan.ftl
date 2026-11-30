rmc-bioscan-ares-announcement = [color=white][font size=16][bold]Результаты биосканирования ARES v3.2[/bold][/font][/color][color=red][font size=14][bold]
    { $message }[/bold][/font][/color]
rmc-bioscan-ares =
    Биосканирование завершено.
    
    Сенсоры фиксируют на корабле { $shipUncontained ->
        [0] ни одной сигнатуры неизвестных форм жизни
       *[other] сигнатуры неизвестных форм жизни: { $shipUncontained }
    }{ $shipLocation ->
        [none] { "" }
       *[other] , в том числе одну в зоне «{ $shipLocation }»,
    } и { $onPlanet ->
        [0] ни одной
       *[other] примерно { $onPlanet }
    } в других местах{ $planetLocation ->
        [none] .
       *[other] , в том числе одну в зоне «{ $planetLocation }»
    }
rmc-bioscan-xeno-announcement = [color=#318850][font size=14][bold]Королева-Мать дотягивается до вашего разума из далёких миров.
    { $message }[/bold][/font][/color]
rmc-bioscan-xeno =
    Моим детям и их Королеве: я чувствую в металлическом улье { $onShip ->
        [0] ни одного носителя
        [one] примерно { $onShip } носителя
       *[other] примерно { $onShip } носителей
    }{ $shipLocation ->
        [none] { "" }
       *[other] , в том числе одного в зоне «{ $shipLocation }»,
    } и { $onPlanet ->
        [0] ни одного
       *[other] { $onPlanet }
    } в других местах{ $planetLocation ->
        [none] .
       *[other] , в том числе одного в зоне «{ $planetLocation }»
    }
