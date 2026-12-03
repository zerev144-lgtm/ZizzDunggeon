Fizz Dungeon: проект для Godot 4 (4.3 или новее, обычная версия, не .NET)

ЗАПУСК
1. Скачайте Godot с godotengine.org и распакуйте.
2. Godot -> Import -> выберите project.godot -> Import & Edit.
3. F5: игра запустится. Меню, настройки, таверна, подземелья, сохранения работают как в веб-версии.

WINDOWS: exe и установщик
1. Editor -> Manage Export Templates -> Download and Install.
2. Project -> Export -> Add -> Windows Desktop. Export Path: export/FizzDungeon.exe. Export Project.
3. Установите Inno Setup (jrsoftware.org), откройте installer.iss и нажмите Build -> Compile.
   Готовый установщик появится в папке installer (FizzDungeon-Setup.exe).

ANDROID: APK
1. Установите JDK 17 и Android Studio (нужен Android SDK).
2. Editor -> Editor Settings -> Export -> Android: укажите пути к Java SDK и Android SDK.
   Debug keystore: создайте командой
   keytool -keyalg RSA -genkeypair -alias androiddebugkey -keypass android -keystore debug.keystore -storepass android -dname "CN=Android Debug,O=Android,C=US" -validity 9999
   и укажите его там же (пароль android, имя androiddebugkey).
3. Project -> Export -> Add -> Android. Включите Export With Debug и нажмите Export Project: получится .apk.
4. Скопируйте APK на телефон и установите (разрешите установку из неизвестных источников).
   Ориентация уже горизонтальная, управление касаниями и перетаскиванием.

ПЕРЕНОС СОХРАНЕНИЯ ИЗ ВЕБ-ВЕРСИИ
1. В браузере, где вы играли, откройте консоль (F12) и выполните: copy(localStorage.getItem("fizz_pc_v3"))
2. Вставьте результат в файл import.json и положите его в папку данных игры:
   Windows: %APPDATA%\Godot\app_userdata\Fizz Dungeon\
3. При следующем запуске игра сама загрузит прогресс из этого файла.

ШРИФТ
Игра использует системный шрифт. Для пиксельного вида положите файл шрифта с кириллицей
(например, Press Start 2P, лицензия OFL) в корень проекта под именем font.ttf.

ЗВУК
Все звуки и музыка синтезируются прямо в игре, отдельных аудиофайлов нет.
