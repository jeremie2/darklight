# Disclaimer

This repo contains a workaround to quickly toggle light/dark theme in COSMIC Desktop without opening COSMIC Settings. It doesn't pretend to be a "professional" solution, there might be better ways to do that.

# How it works

If the dark theme is in use, then inside `$HOME/.config/cosmic/com.system76.CosmicTheme.Mode/v1/is_dark` file there will be the string:
````
true
````

If the light theme is in use there will be:

```
false
```

So the idea is to create a bash script that turns light theme into dark by changing `false` into `true` and vice versa. This command will be used in two different way:

- by the **dl** terminal command alias;
- by clicking on a custom icon which will appear in the Application menu.

