--!strict

-- Hides Tern's top bar (#tabbar) with a global sheet; an empty sheet shows it again.
-- The choice lives in the plugin's kv store, so it survives restarts and applies to every window.
local SHEET = "hidden"
-- Hiding #tabbar alone leaves its height reserved: layouts place #panel below `--tn-bar`, set by
-- `html.lay-*` rules, so the override needs more specificity than those. Tiles put the panel at
-- `--tn-bar - --tn-tile-gap`; twice the gap gives the same top margin as the sides (0 elsewhere).
local HIDE_CSS = [[
html:root:root { --tn-bar: calc(2 * var(--tn-tile-gap, 0px)); }
#tabbar { display: none; }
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
