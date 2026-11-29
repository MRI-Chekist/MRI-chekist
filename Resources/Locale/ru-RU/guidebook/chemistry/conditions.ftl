reagent-effect-condition-guidebook-total-damage =
    { $max ->
        [2147483648] общий урон не меньше { NATURALFIXED($min, 2) }
       *[other]
            { $min ->
                [0] общий урон не больше { NATURALFIXED($max, 2) }
               *[other] общий урон от { NATURALFIXED($min, 2) } до { NATURALFIXED($max, 2) }
            }
    }
reagent-effect-condition-guidebook-total-hunger =
    { $max ->
        [2147483648] голод цели не меньше { NATURALFIXED($min, 2) }
       *[other]
            { $min ->
                [0] голод цели не больше { NATURALFIXED($max, 2) }
               *[other] голод цели от { NATURALFIXED($min, 2) } до { NATURALFIXED($max, 2) }
            }
    }
reagent-effect-condition-guidebook-reagent-threshold =
    { $max ->
        [2147483648] { $reagent } не меньше { NATURALFIXED($min, 2) } ед.
       *[other]
            { $min ->
                [0] { $reagent } не больше { NATURALFIXED($max, 2) } ед.
               *[other] { $reagent } от { NATURALFIXED($min, 2) } до { NATURALFIXED($max, 2) } ед.
            }
    }
reagent-effect-condition-guidebook-mob-state-condition = существо { $state }
reagent-effect-condition-guidebook-job-condition = должность цели — { $job }
reagent-effect-condition-guidebook-solution-temperature =
    температура раствора { $max ->
        [2147483648] не ниже { NATURALFIXED($min, 2) } K
       *[other]
            { $min ->
                [0] не выше { NATURALFIXED($max, 2) } K
               *[other] от { NATURALFIXED($min, 2) } K до { NATURALFIXED($max, 2) } K
            }
    }
reagent-effect-condition-guidebook-body-temperature =
    температура тела { $max ->
        [2147483648] не ниже { NATURALFIXED($min, 2) } K
       *[other]
            { $min ->
                [0] не выше { NATURALFIXED($max, 2) } K
               *[other] от { NATURALFIXED($min, 2) } K до { NATURALFIXED($max, 2) } K
            }
    }
reagent-effect-condition-guidebook-organ-type =
    усваивающий орган { $shouldhave ->
        [true] —
       *[false] — не
    } { $name }
reagent-effect-condition-guidebook-has-tag =
    у цели { $invert ->
        [true] нет
       *[false] есть
    } тега { $tag }
reagent-effect-condition-guidebook-this-reagent = этого реагента
reagent-effect-condition-guidebook-breathing =
    усваивающий { $isBreathing ->
        [true] дышит нормально
       *[false] задыхается
    }
reagent-effect-condition-guidebook-internals =
    усваивающий { $usingInternals ->
        [true] дышит из баллона
       *[false] дышит воздухом атмосферы
    }
