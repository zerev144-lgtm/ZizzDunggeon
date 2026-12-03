Fizz Dungeon: установщики для Windows и Android

ВАРИАНТ А (проще всего, ничего не ставить на ПК): сборка в облаке GitHub
1. Создайте репозиторий на github.com и загрузите в него всё содержимое этой папки
   (включая скрытую папку .github).
2. Вкладка Actions -> Build installers -> Run workflow.
3. Через несколько минут внизу страницы запуска появятся два файла:
   FizzDungeon-Windows-Setup  (Fizz Dungeon Setup 1.0.0.exe, установщик для Windows)
   FizzDungeon-Android-APK    (app-debug.apk, установщик для Android)

ВАРИАНТ Б: сборка у себя
Windows-установщик: поставьте Node.js, запустите build-windows.bat.
  Результат: dist\Fizz Dungeon Setup 1.0.0.exe
Android-APK: поставьте Node.js, JDK 17 и Android Studio (SDK), задайте ANDROID_HOME,
  запустите build-android.bat (или build-android.sh). Результат:
  android/app/build/outputs/apk/debug/app-debug.apk

УСТАНОВКА
Windows: запустите Setup.exe. SmartScreen может предупредить, потому что установщик не подписан:
  "Подробнее" -> "Выполнить в любом случае".
Android: скопируйте APK на телефон, откройте его и разрешите установку из неизвестных источников.
  Это отладочная сборка: для Google Play нужна подпись релизным ключом.

Кнопка "Выход" в игре закрывает приложение и на Windows, и на Android.
Сохранения хранятся на устройстве.
