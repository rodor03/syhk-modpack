# SYHK

Сборка Minecraft 1.21.1 на NeoForge 21.1.268 в формате
[packwiz](https://packwiz.infra.link/).
Игра сама докачивает изменения при каждом запуске.

## Как подключиться

Нужен [Prism Launcher](https://prismlauncher.org/) и инстанс
с Minecraft 1.21.1 и NeoForge 21.1.268.
Если сборка у вас уже стоит, используйте её инстанс.

1. Скачайте файл [packwiz-installer-bootstrap.jar][bootstrap]
   и положите его в папку `minecraft` инстанса.
   В Prism: правой кнопкой по инстансу → «Папка».
2. В Prism откройте «Изменить» → «Настройки» →
   «Пользовательские команды», включите их и в поле
   «Команда перед запуском» вставьте:

   ```text
   "$INST_JAVA" -jar packwiz-installer-bootstrap.jar https://raw.githubusercontent.com/rodor03/syhk-modpack/main/pack.toml
   ```

3. Запустите игру. Первый запуск проверит все файлы и скачает
   недостающие, дальше качается только изменённое.
4. После первого запуска в папке `minecraft` появится файл
   `syhk-update.bat`. Замените команду перед запуском на:

   ```text
   cmd /c syhk-update.bat
   ```

   С ней обновления приходят сразу после выпуска. Со старой
   командой свежая версия появляется с задержкой до 5 минут.

## Что обновляется, а что нет

С обновлениями приходят и заменяют ваши:

- управление и `options.txt`;
- настройки Voxy;
- настройки шейдера.

Остаются вашими:

- настройки Sodium, Iris и GGTU;
- выделенная память.

[bootstrap]: https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest
