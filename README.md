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

While hidden, move the pointer to the top edge of the window and the bar
slides back over the panes; it goes away again once the pointer leaves it.
A short band under the shown bar still counts, so on macOS, after the menu
bar drops over it and goes again, the bar waits for you. Vertical tabs are
hidden outright: use Tern's own autohide for those.

Windows with buttons at the top (macOS's red, yellow and green, outside
fullscreen, or Tern's own window controls) keep a strip for them, so they
never sit on the panes.

The choice is remembered across restarts and applies to every window. The
command palette keeps working while the bar is hidden, so you can switch
tabs and sessions from there.

## How it works

The plugin installs one global style sheet. It sets `--tn-bar`, the height
Tern's layouts reserve above the panes, to the tile gap, so the panes take
the bar's room: with the tiled style that leaves the same margin at the top
as at the sides, and the other styles start the panes at the top edge. When
the window has buttons at the top, the panes start just below them instead.
The bar and the window controls keep their own height, and the bar slides
up until a 6 px strip remains at the top; hovering the strip shows the bar
again.
