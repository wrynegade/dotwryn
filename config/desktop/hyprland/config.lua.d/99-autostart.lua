local dotwryn = ...  -- ../config.lua
---------------------------------------------------------------------

-- the layout's mirrors can come up holding focus, leaving no workspace for the keybinds to act on;
-- whenever focus lands on a monitor that isn't usable (a mirror, or none), move it to the primary
local focus_primary_if_lost = function()
	local active = hl.get_active_monitor()
	for _, monitor in ipairs(hl.get_monitors()) do
		if active ~= nil and monitor.name == active.name then return end
	end

	local primary = dotwryn.monitor_layouts[dotwryn.active_monitor_layout.name].primary
	hl.dispatch(hl.dsp.focus({ monitor = dotwryn.monitors[primary].output }))
end

hl.on("monitor.added", focus_primary_if_lost)
hl.on("monitor.layout_changed", focus_primary_if_lost)

hl.on("hyprland.start", function()
	focus_primary_if_lost()

	hl.dispatch(dotwryn.scwrypts.hyprland.set_background("theme"))  -- (starts hyprpaper if it isn't running)
	hl.dispatch(dotwryn.scwrypts.wayland.sync_gtk_settings())  -- gtk theme from settings.ini
	hl.exec_cmd("quickshell")
	hl.exec_cmd("1password --silent")
	hl.dispatch(dotwryn.scwrypts.tmux.omni())
	hl.exec_cmd("/usr/lib/xfce-polkit/xfce-polkit")
	hl.exec_cmd("command -v apps && apps")  -- host-local background apps ($DOTWRYN/config/host-overrides/<hostname>/bin/apps)
end)

if dotwryn.monitor_layouts["default"] ~= nil then
	dotwryn.set_monitor_layout("default")
end

if dotwryn.emergency_monitor ~= nil then
	hl.bind(dotwryn.emergency_monitor.key, dotwryn_toggle_emergency_monitor)
end
