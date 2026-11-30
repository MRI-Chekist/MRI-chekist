-create-3rd-person =
    { $chance ->
        [1] Создаёт
       *[other] создать
    }
-cause-3rd-person =
    { $chance ->
        [1] Вызывает
       *[other] вызывать
    }
-satiate-3rd-person =
    { $chance ->
        [1] Насыщает
       *[other] насытить
    }
reagent-effect-guidebook-create-entity-reaction-effect =
    { $chance ->
        [1] Создаёт
       *[other] создаёт
    } { $amount ->
        [1] { $entname }
       *[other] { $entname } ({ $amount } шт.)
    }
reagent-effect-guidebook-explosion-reaction-effect =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } взрыв
reagent-effect-guidebook-emp-reaction-effect =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } электромагнитный импульс
reagent-effect-guidebook-flash-reaction-effect =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } ослепляющую вспышку
reagent-effect-guidebook-foam-area-reaction-effect =
    { $chance ->
        [1] Создаёт
       *[other] создаёт
    } много пены
reagent-effect-guidebook-smoke-area-reaction-effect =
    { $chance ->
        [1] Создаёт
       *[other] создаёт
    } много дыма
reagent-effect-guidebook-satiate-thirst =
    { $chance ->
        [1] Утоляет
       *[other] утоляет
    } жажду { $relative ->
        [1] со средней скоростью
       *[other] в { NATURALFIXED($relative, 3) } раза быстрее среднего
    }
reagent-effect-guidebook-satiate-hunger =
    { $chance ->
        [1] Утоляет
       *[other] утоляет
    } голод { $relative ->
        [1] со средней скоростью
       *[other] в { NATURALFIXED($relative, 3) } раза быстрее среднего
    }
reagent-effect-guidebook-health-change =
    { $chance ->
        [1]
            { $healsordeals ->
                [heals] Лечит
                [deals] Наносит
               *[both] Меняет здоровье на
            }
       *[other]
            { $healsordeals ->
                [heals] лечит
                [deals] наносит
               *[both] меняет здоровье на
            }
    } { $changes }
reagent-effect-guidebook-even-health-change =
    { $chance ->
        [1]
            { $healsordeals ->
                [heals] Равномерно лечит
                [deals] Равномерно наносит
               *[both] Равномерно меняет здоровье на
            }
       *[other]
            { $healsordeals ->
                [heals] равномерно лечит
                [deals] равномерно наносит
               *[both] равномерно меняет здоровье на
            }
    } { $changes }
reagent-effect-guidebook-status-effect =
    { $type ->
        [add]
            { $chance ->
                [1] Вызывает
               *[other] вызывает
            } «{ LOC($key) }» минимум на { NATURALFIXED($time, 3) } с, эффект накапливается
       *[set]
            { $chance ->
                [1] Вызывает
               *[other] вызывает
            } «{ LOC($key) }» минимум на { NATURALFIXED($time, 3) } с, эффект не накапливается
        [remove]
            { $chance ->
                [1] Снимает
               *[other] снимает
            } { NATURALFIXED($time, 3) } с эффекта «{ LOC($key) }»
    }
reagent-effect-guidebook-set-solution-temperature-effect =
    { $chance ->
        [1] Устанавливает
       *[other] устанавливает
    } температуру раствора ровно { NATURALFIXED($temperature, 2) } K
reagent-effect-guidebook-adjust-solution-temperature-effect =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Добавляет
               *[-1] Отводит
            }
       *[other]
            { $deltasign ->
                [1] добавляет
               *[-1] отводит
            }
    } тепло { $deltasign ->
        [1] раствору, пока температура не станет не выше { NATURALFIXED($maxtemp, 2) } K
       *[-1] от раствора, пока температура не станет не ниже { NATURALFIXED($mintemp, 2) } K
    }
reagent-effect-guidebook-adjust-reagent-reagent =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Добавляет
               *[-1] Убирает
            }
       *[other]
            { $deltasign ->
                [1] добавляет
               *[-1] убирает
            }
    } { NATURALFIXED($amount, 2) } ед. { $reagent } { $deltasign ->
        [1] в раствор
       *[-1] из раствора
    }
reagent-effect-guidebook-adjust-reagent-group =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Добавляет
               *[-1] Убирает
            }
       *[other]
            { $deltasign ->
                [1] добавляет
               *[-1] убирает
            }
    } { NATURALFIXED($amount, 2) } ед. реагентов группы { $group } { $deltasign ->
        [1] в раствор
       *[-1] из раствора
    }
reagent-effect-guidebook-adjust-temperature =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Добавляет
               *[-1] Отводит
            }
       *[other]
            { $deltasign ->
                [1] добавляет
               *[-1] отводит
            }
    } { POWERJOULES($amount) } тепла { $deltasign ->
        [1] телу, в котором находится
       *[-1] от тела, в котором находится
    }
reagent-effect-guidebook-chem-cause-disease =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } болезнь { $disease }
reagent-effect-guidebook-chem-cause-random-disease =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } болезни { $diseases }
reagent-effect-guidebook-jittering =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } дрожь
reagent-effect-guidebook-chem-clean-bloodstream =
    { $chance ->
        [1] Очищает
       *[other] очищает
    } кровь от других веществ
reagent-effect-guidebook-cure-disease =
    { $chance ->
        [1] Лечит
       *[other] лечит
    } болезни
reagent-effect-guidebook-cure-eye-damage =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Повреждает
               *[-1] Лечит
            }
       *[other]
            { $deltasign ->
                [1] повреждает
               *[-1] лечит
            }
    } глаза
reagent-effect-guidebook-chem-vomit =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } рвоту
reagent-effect-guidebook-create-gas =
    { $chance ->
        [1] Создаёт
       *[other] создаёт
    } { $moles } моль { $gas }
reagent-effect-guidebook-drunk =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } опьянение
reagent-effect-guidebook-electrocute =
    { $chance ->
        [1] Бьёт
       *[other] бьёт
    } током того, кто усваивает, на { NATURALFIXED($time, 3) } с
reagent-effect-guidebook-emote =
    { $chance ->
        [1] Заставляет
       *[other] заставляет
    } того, кто усваивает, [bold][color=white]{ $emote }[/color][/bold]
reagent-effect-guidebook-extinguish-reaction =
    { $chance ->
        [1] Тушит
       *[other] тушит
    } огонь
reagent-effect-guidebook-flammable-reaction =
    { $chance ->
        [1] Повышает
       *[other] повышает
    } горючесть
reagent-effect-guidebook-ignite =
    { $chance ->
        [1] Поджигает
       *[other] поджигает
    } того, кто усваивает
reagent-effect-guidebook-make-sentient =
    { $chance ->
        [1] Наделяет
       *[other] наделяет
    } разумом того, кто усваивает
reagent-effect-guidebook-make-polymorph =
    { $chance ->
        [1] Превращает
       *[other] превращает
    } того, кто усваивает, в { $entityname }
reagent-effect-guidebook-modify-bleed-amount =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Усиливает
               *[-1] Ослабляет
            }
       *[other]
            { $deltasign ->
                [1] усиливает
               *[-1] ослабляет
            }
    } кровотечение
reagent-effect-guidebook-modify-blood-level =
    { $chance ->
        [1]
            { $deltasign ->
                [1] Повышает
               *[-1] Понижает
            }
       *[other]
            { $deltasign ->
                [1] повышает
               *[-1] понижает
            }
    } уровень крови
reagent-effect-guidebook-paralyze =
    { $chance ->
        [1] Парализует
       *[other] парализует
    } того, кто усваивает, минимум на { NATURALFIXED($time, 3) } с
reagent-effect-guidebook-movespeed-modifier =
    { $chance ->
        [1] Меняет
       *[other] меняет
    } скорость передвижения в { NATURALFIXED($walkspeed, 3) } раза минимум на { NATURALFIXED($time, 3) } с
reagent-effect-guidebook-reset-narcolepsy =
    { $chance ->
        [1] Временно отгоняет
       *[other] временно отгоняет
    } нарколепсию
reagent-effect-guidebook-wash-cream-pie-reaction =
    { $chance ->
        [1] Смывает
       *[other] смывает
    } кремовый торт с лица
reagent-effect-guidebook-cure-zombie-infection =
    { $chance ->
        [1] Лечит
       *[other] лечит
    } текущую зомби-инфекцию
reagent-effect-guidebook-cause-zombie-infection =
    { $chance ->
        [1] Заражает
       *[other] заражает
    } зомби-инфекцией
reagent-effect-guidebook-innoculate-zombie-infection =
    { $chance ->
        [1] Лечит
       *[other] лечит
    } текущую зомби-инфекцию и даёт иммунитет к будущим заражениям
reagent-effect-guidebook-reduce-rotting =
    { $chance ->
        [1] Обращает
       *[other] обращает
    } вспять { NATURALFIXED($time, 3) } с гниения
reagent-effect-guidebook-area-reaction =
    { $chance ->
        [1] Вызывает
       *[other] вызывает
    } реакцию дыма или пены на { NATURALFIXED($duration, 3) } с
reagent-effect-guidebook-add-to-solution-reaction =
    { $chance ->
        [1] Заставляет
       *[other] заставляет
    } вещества, нанесённые на предмет, попасть в его внутреннюю ёмкость
reagent-effect-guidebook-artifact-unlock =
    { $chance ->
        [1] Помогает
       *[other] помогает
    } открыть инопланетный артефакт.
reagent-effect-guidebook-artifact-durability-restore = Восстанавливает { $restored } прочности в активных узлах инопланетного артефакта.
reagent-effect-guidebook-plant-attribute =
    { $chance ->
        [1] Меняет
       *[other] меняет
    } { $attribute } на [color={ $colorName }]{ $amount }[/color]
reagent-effect-guidebook-plant-cryoxadone =
    { $chance ->
        [1] Омолаживает
       *[other] омолаживает
    } растение в зависимости от его возраста и времени роста
reagent-effect-guidebook-plant-phalanximine =
    { $chance ->
        [1] Возвращает
       *[other] возвращает
    } жизнеспособность растению, потерявшему её из-за мутации
reagent-effect-guidebook-plant-diethylamine =
    { $chance ->
        [1] Увеличивает
       *[other] увеличивает
    } срок жизни и/или базовое здоровье растения, с шансом 10% для каждого
reagent-effect-guidebook-plant-robust-harvest =
    { $chance ->
        [1] Повышает
       *[other] повышает
    } силу растения на { $increase }, максимум до { $limit }. Когда сила достигает { $seedlesstreshold }, растение теряет семена. Попытка поднять силу выше { $limit } может с шансом 10% снизить урожай
reagent-effect-guidebook-plant-seeds-add =
    { $chance ->
        [1] Возвращает
       *[other] возвращает
    } растению семена
reagent-effect-guidebook-plant-seeds-remove =
    { $chance ->
        [1] Убирает
       *[other] убирает
    } у растения семена
