--!strict

-- Hides Tern's top bar (#tabbar) with a global sheet; an empty sheet shows it again.
-- The choice lives in the plugin's kv store, so it survives restarts and applies to every window.
local SHEET = "hidden"
-- Layouts place #panel below `--tn-bar`, set by `html.lay-*` rules, so the override needs more
-- specificity than those. Tiles put the panel at `--tn-bar - --tn-tile-gap`; twice the gap gives
-- the same top margin as the sides (0 elsewhere). `--hb-native` keeps the layout's own height
-- (Tern's values per `lay-*`, 40px for the rest) for what still needs it: the bar itself and the
-- window controls Tern draws (`.csd-ctl`, outside #tabbar), which it centres in `--tn-bar`.
-- Windows with controls in the top strip (macOS's own buttons: `tl-sys`; Tern's: `csd`,
-- `csd-tl`) keep the panes below them: half the bar plus half a 14px button, and 4px clear.
-- A horizontal bar slides up until 6px remain at the window's top edge: hovering that strip
-- brings it back over the panes, and it stays while hovered or while something in it has focus.
-- An invisible band under the shown bar counts as hovering it: macOS fullscreen and maximized
-- windows drop the menu bar over the top edge, and when it goes the pointer lands just below the
-- bar. The band takes the pointer only while the bar is shown; a hidden bar leaves the panes be.
-- Vertical tabs have Tern's own autohide, so a vertical bar is just hidden.
local HIDE_CSS = [[
html:root:root {
	--hb-native: max(28px, calc(var(--hb-bar, 40px) * var(--tn-zoom, 1)));
	--tn-bar: calc(2 * var(--tn-tile-gap, 0px));
}
html:root:root.lay-float { --hb-bar: 44px; }
html:root:root.lay-studio { --hb-bar: 38px; }
html:root:root.lay-dock { --hb-bar: 28px; }
html:root:root:is(.tl-sys, .csd, .csd-tl) {
	--tn-bar: calc(var(--hb-native) / 2 + 11px + var(--tn-tile-gap, 0px));
}
html:root :is(#tabbar, .csd-ctl) { --tn-bar: var(--hb-native); }
html:root.tabs-h #tabbar {
	background: var(--panel);
	opacity: 0;
	transform: translateY(calc(-100% + 6px));
	transition: transform 0.15s ease 0.3s, opacity 0.15s ease 0.3s;
}
html:root.tabs-h #tabbar:is(:hover, :focus-within) {
	opacity: 1;
	transform: none;
	transition-delay: 0.1s;
}
html:root.tabs-h #tabbar::after {
	content: "";
	position: absolute;
	top: 100%;
	left: 0;
	right: 0;
	height: calc(24px * var(--tn-zoom, 1));
	pointer-events: none;
	-webkit-app-region: no-drag;
}
html:root.tabs-h #tabbar:hover::after { pointer-events: auto; }
html:root:not(.tabs-h) #tabbar { display: none; }
]]

local function apply(hidden: boolean)
	tern.css(SHEET, if hidden then HIDE_CSS else "")
end

apply(tern.kv.get("hidden") == true)

tern.command({
	id = "toggle",
	title = "Toggle tab bar",
	icon = "eye-off",
	keys = { "ctrl+alt+b" },
	run = function(_cx: WindowCx)
		local hidden = tern.kv.get("hidden") ~= true
		tern.kv.set("hidden", hidden)
		apply(hidden)
	end,
})
