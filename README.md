# Disclaimer

This repo contains a workaround to quickly toggle **light/dark** theme in [COSMIC Desktop](https://system76.com/cosmic) without opening **COSMIC Settings**. It doesn't pretend to be a "professional" solution, there might be better ways to do that.

- See thread on [Reddit](https://www.reddit.com/r/pop_os/comments/1o3pbyh/toggle_darklight_theme_workaround_cosmic_desktop/)
- Video on [YouTube](https://www.youtube.com/watch?v=BJ-MY3ILLQM)

**UPDATE!**
*From the related discussion on Reddit it comes out that there is already an applet able to show a toggle theme button. Although it was created to change the brightness of external monitors, it features a switcher to change the theme. It's called **External Monitor Brightness** and it can be installed from the COSMIC Store.*

# How it works

If the dark theme is in use, then inside `$HOME/.config/cosmic/com.system76.CosmicTheme.Mode/v1/is_dark` file there will be the string:
````
true
````

If the light theme is in use there will be:

```
false
```

The idea is to create a bash script that turns light theme into dark by changing `false` into `true` and vice versa. This command will be used in different ways:

- clicking on a custom icon which will appear in the **Application** menu;
- keyboard shortcut;
- terminal command alias.

You can download the repo in your home and follow the instructions. The `script/darklight` directory contains the script and the icon.

# The script

You'll find the `darklight.sh` script into `script/darklight` directory. Feel free to use a different directory, just make sure to update the path inside the files mentioned in the following chapters. 

As you can see it's just an if/else statement that changes the content of `$HOME/.config/cosmic/com.system76.CosmicTheme.Mode/v1/is_dark` file:

```bash
#!/bin/bash

file="$HOME/.config/cosmic/com.system76.CosmicTheme.Mode/v1/is_dark"
is_dark=$(cat $file)

if  [[ $is_dark == "true" ]]; then
  echo "false" > $file
else
  echo "true" > $file
fi
```

Remember to make `darklight.sh`executable running the command:

```
chmod u+x script/darklight/darklight.sh
```

# The icon

To create an icon able to toggle dark/light theme when clicked, we need to create the `darklight.desktop` file inside `~/.local/share/applications/`.

As an example we consider a generic user **mario** (home folder will be `/home/mario`) and the `icon.png` inside `script/darklight/` folder.

1. Create the file:

   ```
   touch .local/share/applications/darklight.desktop
   ```

2. Open it and add the following lines making sure to change user **mario** with your user:

    ```
    [Desktop Entry]
    Version=1.0
    Name=Darklight
    Comment=Change theme
    Exec=/home/mario/script/darklight/darklight.sh
    Icon=/home/mario/script/darklight/icon.png
    Terminal=false
    Type=Application
    Categories=Utility;Application;
    ```

    This repo provides an icon inside `script/darklight`. Feel free to use a different one if it doesn't match with the theme you are using.

3. Save the file and close it. If you don't find the icon in the Application menu just restart the session.

Here a couple of screen-shots of the menu icon in both situation with light theme:

![Light theme](screenshots/screenshot_light.png "Light")

and dark theme:

![Dark theme](screenshots/screenshot_dark.png "Dark")

Just click on it to change to switch theme.


# The keyboard shortcut

As an example we consider a generic user **mario** (home folder will be `/home/mario`).

1. Open **COSMIC Settings** and select Input ***Devices → Keyboard →View and customize shortcuts →  Custom***.
2. Click on **Add shortcut** and fill the form:
   - Shortcut name: `Toggle Dark-Light`
   - Command: `/home/mario/script/darklight/darklight.sh`<br>Remember to change **mario** user with your user name.
   - Click on **Add another keybinding** and insert the combination making sure it's not in use for other actions. In my case I have chosen `super + d`.

# The alias

We can create an *alias*, a short command that can be run inside the terminal.

1. Inside your home you'll find the `.bashrc`hidden file. Open it and add a line like this:
    ```
    alias dl='$HOME/script/darklight/darklight.sh'
    ```

    If you prefer another short command change **dl** with something of your choice making sure it's not already in use.
1. Save and close the file.
1. Restart the terminal.



