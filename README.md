
> [!note]
> This repo is a part of the complete instruction on [r4ven.me](https://r4ven.me/en/automation/universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi/)how to set up convenient search, copying, and pasting of long shell commands from a pre-prepared list in Linux using the universal launcher `rofi`.

## A Small Demo

A short GIF demo of the final result:
![](https://r4ven.me/automation/universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi/attachments/r4ven-me-2026-02-01-universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi-1.gif)

It all works very simply. Call the `rofi` menu, then search for the desired command:

![](https://r4ven.me/automation/universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi/attachments/r4ven-me-2026-02-01-universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi-7.jpeg)

After pressing `Enter`, the command is copied to the **clipboard** and pasted (but not executed) into the current terminal window. After that, it can be executed or edited and executed:

![](https://r4ven.me/automation/universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi/attachments/r4ven-me-2026-02-01-universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi-8.jpeg)

Here, `Ctrl+Shift+v` is simulated. You can configure any action callable via the shell.

I find this method very convenient for work. It’s often necessary to reuse certain commands while working in the terminal. And digging for them in notes/Google/AI takes time.

## How to configure

Before configuring, you need to install `rofi` itself:
> [!note]
> Additionally, install utilities for clipboard interaction and sending key press actions for your graphical stack.

```bash
sudo apt update && sudo apt install rofi

# For X11
sudo apt install xclip xdotool

# For Wayland
sudo apt install wl-copy wtype
```

Create the `rofi` configuration directory:

```bash
mkdir -p ~/.config/rofi
```

Downloading the main configuration `rofi` file:

```bash
curl -fsSL --output ~/.config/rofi/config.rasi \
    https://raw.githubusercontent.com/r4ven-me/rofi/main/config.rasi
```

Download `rofi` theme file (Nord palette):

```bash
curl -fsSL --output ~/.config/rofi/nord.rasi \
    https://raw.githubusercontent.com/r4ven-me/rofi/main/nord.rasi
```

Now you need to create a file with a list of our commands, which we will access via `rofi`:

```bash
vim ~/.config/rofi/commands.list
```

The file format is as follows:
```bash
[command description] actual_command
```

Or download a ready-made collection of commands:

```bash
curl -fsSL --output ~/.config/rofi/commands.list \
    https://raw.githubusercontent.com/r4ven-me/rofi/main/commands.list
```

Next, we need to create a script that will take commands from the file and pass them to `rofi`:

```bash
curl -fsSL --output ~/.config/rofi/cmd.sh \
    https://raw.githubusercontent.com/r4ven-me/rofi/main/cmd.sh

chmod +x ~/.config/rofi/cmd.sh
```

Install Powerline font Hack Nerd Font Mono:

```bash
sudo mkdir /usr/share/fonts/Hack

curl -fsSLO \
    $(curl -s https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest \
    | grep browser_download_url \
    | grep 'Hack.zip' \
    | cut -d  '"' -f 4)

sudo unzip ./Hack.zip -d /usr/share/fonts/Hack/ && rm -f ./Hack.zip
```

And try to call `rofi` from the console:

```
~/.config/rofi/cmd.sh
```
