cmd-rmcgivecommendation-desc = Вручает игроку медаль или желе
cmd-rmcgivecommendation-help =
    Использование: rmcgivecommendation <giverName> <receiver> <receiverName> <type> <commendationType> <citation> [roundId]
    Аргументы:
    giverName: кто вручает награду в игре (если есть пробелы, ОБЯЗАТЕЛЬНО в кавычках)
    receiver: имя пользователя или UserId игрока
    receiverName: имя персонажа (если есть пробелы, ОБЯЗАТЕЛЬНО в кавычках)
    type: medal или jelly
    commendationType: число (доступные типы видны через автодополнение Tab)
    citation: за что награда (ОБЯЗАТЕЛЬНО в кавычках)
    roundId: номер раунда, по умолчанию текущий (необязательно)
    
    Примеры:
      rmcgivecommendation "Верховное командование КМП ООН" PlayerName "John Doe" medal 1 "За исключительную храбрость"
      rmcgivecommendation "Королева-Мать" XenoPlayer "XX-Alpha" jelly 2 "За защиту улья"
      rmcgivecommendation "Верховное командование КМП ООН" PlayerName "John Doe" medal 1 "За исключительную храбрость" 42
cmd-rmcgivecommendation-invalid-arguments = Неверное число аргументов!
cmd-rmcgivecommendation-invalid-type = Неверный тип! Нужно 'medal' или 'jelly'.
cmd-rmcgivecommendation-invalid-award-type = Неверный тип «{ $type }»! Нужно от 1 до { $max }.
cmd-rmcgivecommendation-empty-citation = Формулировка награды не может быть пустой!
cmd-rmcgivecommendation-player-not-found = Игрок «{ $player }» не найден.
cmd-rmcgivecommendation-success = { $player } получает награду: { $award }!
cmd-rmcgivecommendation-admin-announcement = { $admin } вручил { $receiver } (персонаж: { $character }) награду { $type } «{ $award }» за раунд { $round }
cmd-rmcgivecommendation-hint-giver = Имя вручающего в игре (вводите внимательно)
cmd-rmcgivecommendation-hint-giver-highcommand = Обычный вручающий медали морпехам
cmd-rmcgivecommendation-hint-giver-queen-mother = Обычный вручающий желе ксеносам
cmd-rmcgivecommendation-hint-receiver = Имя пользователя или UserId получателя
cmd-rmcgivecommendation-hint-receiver-name = Имя персонажа получателя (вводите внимательно)
cmd-rmcgivecommendation-hint-type = Тип (medal или jelly)
cmd-rmcgivecommendation-hint-type-medal = Вручить медаль морпеху
cmd-rmcgivecommendation-hint-type-jelly = Вручить королевское желе ксеносу
cmd-rmcgivecommendation-hint-medal-type = Тип медали (1-{ $count })
cmd-rmcgivecommendation-hint-jelly-type = Тип желе (1-{ $count })
cmd-rmcgivecommendation-hint-invalid-type = Тип должен быть 'medal' или 'jelly'
cmd-rmcgivecommendation-hint-citation = Формулировка награды (вводите внимательно)
cmd-rmcgivecommendation-hint-round = ID раунда (необязательно)
cmd-rmcgivecommendation-hint-round-current = Текущий раунд
