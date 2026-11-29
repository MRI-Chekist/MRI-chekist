cmd-rmclistcommendations-desc = Выводит награды по раунду, игроку, id или последние.
cmd-rmclistcommendations-help =
    Использование:
    rmclistcommendations last <count> [type]
      - Выводит последние награды
      - count: сколько последних наград показать
      - type: фильтр по типу награды (по умолчанию все)
    
    rmclistcommendations round <roundId> [type]
      - Выводит все награды раунда
      - type: фильтр по типу награды (по умолчанию все)
    
    rmclistcommendations id <commendationId>
      - Выводит одну награду по id
    
    rmclistcommendations player giver <usernameOrId> <count> [type]
      - Выводит награды, которые вручил игрок
      - count: сколько последних наград показать
      - type: фильтр по типу награды (по умолчанию все)
    
    rmclistcommendations player receiver <usernameOrId> <count> [type]
      - Выводит награды, которые получил игрок
      - count: сколько последних наград показать
      - type: фильтр по типу награды (по умолчанию все)
    
    Примеры:
      rmclistcommendations last 10
      rmclistcommendations last 5 jelly
      rmclistcommendations round 42
      rmclistcommendations round 42 medal
      rmclistcommendations id 128
      rmclistcommendations player giver PlayerName 10
      rmclistcommendations player receiver PlayerName 5 jelly
cmd-rmclistcommendations-invalid-arguments = Неверные аргументы!
cmd-rmclistcommendations-invalid-round-id = Неверный ID раунда!
cmd-rmclistcommendations-invalid-id = Неверный ID награды!
cmd-rmclistcommendations-invalid-type = Неверный тип «{ $type }»!
cmd-rmclistcommendations-invalid-player-mode = Неверный режим игрока! Нужно 'giver' или 'receiver'.
cmd-rmclistcommendations-invalid-count = Неверное количество! Нужно положительное число.
cmd-rmclistcommendations-player-not-found = Игрок «{ $player }» не найден.
cmd-rmclistcommendations-no-results = Награды не найдены.
cmd-rmclistcommendations-last-header = Последние награды: { $count } (запрошено: { $total }):
cmd-rmclistcommendations-round-header = Награды раунда { $round } (всего { $count }):
cmd-rmclistcommendations-id-header = Награда { $id }:
cmd-rmclistcommendations-giver-header = Последние врученные награды: { $count } (запрошено: { $total }):
cmd-rmclistcommendations-receiver-header = Последние полученные награды: { $count } (запрошено: { $total }):
cmd-rmclistcommendations-format = id [{ $id }] { $type }: { $name } - { $giverUserName } ({ $giver }) → { $receiverUserName } ({ $receiver }) Раунд { $round }: { $text }
cmd-rmclistcommendations-hint-mode = Режим (last, round, id или player)
cmd-rmclistcommendations-hint-mode-last = Последние награды
cmd-rmclistcommendations-hint-mode-round = Награды по раунду
cmd-rmclistcommendations-hint-mode-id = Награда по id
cmd-rmclistcommendations-hint-mode-player = Награды по игроку
cmd-rmclistcommendations-hint-round-id = ID раунда
cmd-rmclistcommendations-hint-commendation-id = ID награды
cmd-rmclistcommendations-hint-player-mode = Режим игрока (giver или receiver)
cmd-rmclistcommendations-hint-player-giver = Награды, которые вручил игрок
cmd-rmclistcommendations-hint-player-receiver = Награды, которые получил игрок
cmd-rmclistcommendations-hint-player = Имя пользователя или UserId игрока
cmd-rmclistcommendations-hint-count = Сколько наград показать
cmd-rmclistcommendations-hint-type = Фильтр по типу награды
