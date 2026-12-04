# tern-hide-tabbar

A [Tern](https://stencil.so) plugin that hides the top tab bar and gives its
height back to your panes.

## Install

```sh
tern plugin install github.com/hamayreh/tern-hide-tabbar
```

## Use

Run **Toggle tab bar** from the command palette, or press
**Control+Option+B** on macOS (**Ctrl+Alt+B** on Linux and Windows).

The choice is remembered across restarts and applies to every window. The
command palette keeps working while the bar is hidden, so you can switch
tabs and sessions from there.

## How it works

The plugin installs one global style sheet that hides `#tabbar` and sets
`--tn-bar`, the height Tern's layouts reserve above the panes, to the tile
gap. With the tiled style that leaves the same margin at the top as at the
sides; the other styles start the panes at the top edge.
