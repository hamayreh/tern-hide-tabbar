--!strict

-- Hides Tern's top bar (#tabbar) with a global sheet; an empty sheet shows it again.
-- The choice lives in the plugin's kv store, so it survives restarts and applies to every window.
local SHEET = "hidden"
-- Layouts place #panel below `--tn-bar`, set by `html.lay-*` rules, so the override needs more
-- specificity than those. Tiles put the panel at `--tn-bar - --tn-tile-gap`; twice the gap gives
-- the same top margin as the sides (0 elsewhere). The bar's own height also reads `--tn-bar`, so
-- #tabbar sets it back to the layout's height (Tern's values per `lay-*`, 40px for the rest).
-- A horizontal bar slides up until 6px remain at the window's top edge: hovering that strip
-- brings it back over the panes, and it stays while hovered or while something in it has focus.
-- Vertical tabs have Tern's own autohide, so a vertical bar is just hidden.
local HIDE_CSS = [[
html:root:root { --tn-bar: calc(2 * var(--tn-tile-gap, 0px)); }
html:root #tabbar { --tn-bar: max(28px, calc(var(--hb-bar, 40px) * var(--tn-zoom, 1))); }
html:root.lay-float #tabbar { --hb-bar: 44px; }
html:root.lay-studio #tabbar { --hb-bar: 38px; }
html:root.lay-dock #tabbar { --hb-bar: 28px; }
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
