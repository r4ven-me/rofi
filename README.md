
> [!note]
> This repo is a part of the complete instruction on [r4ven.me](https://r4ven.me/en/automation/universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi/) how to set up convenient search, copying, and pasting of long shell commands from a pre-prepared list in Linux using the universal launcher `rofi`.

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
sudo apt update && sudo apt install git curl rofi

# For X11
sudo apt install xclip xdotool

# For Wayland
sudo apt install wl-copy wtype
```

Clone the repo:

```bash
git clone https://github.com/r4ven-me/rofi ~/.config/rofi
```

Add/edit your own commands in file:

```bash
vim ~/.config/rofi/commands.list
```

The file format is as follows:

```bash
[command description] actual_command
```

Make the script `cmd.sh` executable:

```bash
chmod +x ~/.config/rofi/cmd.sh
```

Optional: install Powerline font Hack Nerd Font Mono:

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

If everything is successful, assign a hotkey for easy calling:

![](https://r4ven.me/automation/universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi/attachments/r4ven-me-2026-02-01-universalnyy-poisk-i-ispolzovanie-cli-komand-cherez-rofi-4.jpeg)

Enjoy!
