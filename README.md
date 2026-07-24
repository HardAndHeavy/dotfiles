## Requirements
* Ubuntu
* git
* make

## Setup

Before installation
```sh
sudo apt update
sudo apt upgrade -y
sudo apt install -y git make
git clone https://github.com/HardAndHeavy/dotfiles 
cd dotfiles
make inst-zsh
```

Installation
```sh
make inst
```

After installation
```sh
sudo reboot -f
```

Optional for my computers
```sh
make inst-for-me
make inst-for-provento
```

## Tips

* `sudo hostnamectl set-hostname NEW_NAME` - смена имени компьютера
* `ssh-keygen -f ~/.ssh/id_rsa` - создание ssh ключа
* `ssh-copy-id -i ~/.ssh/id_rsa.pub root@127.0.0.1` - загрузка ssh ключа на сервер
* `/etc/ssh/sshd_config` - файл настройки ssh, рекомендуется отключить вход по паролю `PasswordAuthentication no`, а затем `sudo systemctl restart ssh` (или `sudo systemctl restart sshd` для debian)
* `~/.ssh/config` - файл настройки ssh подключений
* `:Lazy reload` - перезапуск плагинов при их обновлении

## Vim
[LazyVim](https://www.lazyvim.org/)
- Run `:LazyHealth` after installation. This will load all plugins and check if everything is working correctly. 
- Run `:Lazy` to manage plugins

### Hotkeys
* Switch `<ctrl>` and `<caps lock>`
* Use `<ctrl> + [` instead of `<Esc>`
* `<leader>` – Space
* `:u` - отмена действия, а `Ctrl + r` - вернуть отмененное действие
* `:e!` - перечитать файл
* `:q` - выйти
* `:w` - сохранить
* `<leader>sr` - глобальная замена в файлах, после ввода надо нажать `/r`
* `:%s/старое/новое/gc` - локальная замена в фале
* `^` - первый символ строки
* `0` - начало строки
* `$` - конец строки
* `gg` - первая строка
* `G` - последняя строка
* `{` - вверх до вертикального пробела
* `}` - вниз до вертикального пробела
* `gc` - комментирование
* `>` - в визуальном режиме сдвигает выделенный текст на tab
* `>>` - в режиме команд сдвигает строку на tab, если вначале указать число (`2>>`), то сдвинет столько строк
* `H` или `[b` - следующая вкладка вправо
* `L` или `]b` - следующая вкладка влево
* `?` - локальный поиск
* `<leader>/` - глобальный поиск
* `<leader><leader>` - поиск по каталогу проекта
* `<leader>e` - открыть дерево проекта
  * `H` - показывать скрытые файлы
  * `I` - показывать игнорируемые файлы (`.gitignore`) 
  * `l` - открыть
  * `o` - показать в проводнике
  * `i` - поиск
  * `<leader>v` - открыть и вертикально разделить
  * `<leader>s` - открыть и горизонтально разделить
* `<leader>l` + `<leader>h` + `<leader>j` + `<leader>k` - перемещение между окнами
* `<leader>→` + `<leader>←` - изменение размера экрана
* `Alt+j` + `Alt+k` - перемещение строки вверх или вниз
* `<leader>ft` - открыть терминал
* `<leader>uk` - включение автодополнение. По умолчанию оно выключено
* `<leader>|` - вертикальное разделение
* `<leader>-` - горизонтальное разделение экрана
* `<leader>bd` - закрыть вкладку
