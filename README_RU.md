# QIFIFY MUSIC — сборка через Codemagic (Windows → облачный Mac)

Это стартовый native iOS проект SwiftUI + WidgetKit. Он содержит приложение и medium Home Screen widget. Сейчас виджет показывает демонстрационный трек; Spotify OAuth, получение актуальной песни/обложки и запись в App Group ещё не подключены.

## Что есть в архиве
- `project.yml` — конфигурация XcodeGen, создаёт Xcode-проект без необходимости иметь Mac локально.
- `codemagic.yaml` — workflow для бесплатного облачного unsigned build.
- SwiftUI приложение и WidgetKit extension.
- App Group `group.com.qifify.music` для будущего обмена данными между приложением и виджетом.

## Запуск сборки
1. Создай аккаунт на https://codemagic.io/ и подключи GitHub.
2. Создай на GitHub новый репозиторий (можно Public для бесплатной CI macOS сборки) и загрузи в него содержимое этого архива.
3. В Codemagic выбери Add application → репозиторий → iOS.
4. Убедись, что `codemagic.yaml` находится в корне репозитория, выбери workflow `QIFIFY MUSIC — iOS unsigned build` и запусти.
5. После завершения скачай `.app` / `.appex` из Artifacts. Эта сборка не подписана и напрямую на физический iPhone не устанавливается.

## Важно об установке на iPhone
Для установки на физический iPhone потребуется подписать приложение. Подписывание и распространение iOS приложений через стандартные Apple-инструменты требует Apple Developer Program membership для привычного пути TestFlight/App Store. У бесплатного Apple ID есть ограничения и для сборки в облаке не гарантируется простая установка. Сначала проверяем, что проект успешно компилируется; затем отдельно выбираем реалистичный бесплатный вариант подписи/установки.

## Конфиденциальность
Не добавляй в GitHub Spotify Client Secret, Apple private keys, сертификаты или пароли. В проекте пока нет секретов.


## Исправление Codemagic Info.plist
В `project.yml` включено `GENERATE_INFOPLIST_FILE: YES` для приложения и Widget Extension. Это должно устранить ошибку отсутствующего `Info.plist` при валидации embedded WidgetKit extension. После загрузки обновлённых файлов в GitHub запусти workflow заново.
