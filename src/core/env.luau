--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __env_module = __types.__env_module

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __env: __env_module = __core.env

local __exec = __rt.exec
local __stdlib = __rt.stdlib
local __svc = __core.services
local __enum = __stdlib.enum

local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __rawget = __stdlib.rawget
local __rawset = __stdlib.rawset
local __ipairs = __stdlib.ipairs
local __task_spawn = __stdlib.task.spawn
local __math_random = __stdlib.math.random
local __string_sub = __stdlib.string.sub
local __table_create = __stdlib.table.create
local __table_concat = __stdlib.table.concat
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear

local __fallback_registry: { Instance } = {}
local __cap_ready: boolean = false
local __gui_chars: string = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
local __gui_chars_len: number = #__gui_chars

local function __is_player_gui_or_descendant(inst: any, player_gui: Instance?): boolean
	if not player_gui or __typeof(inst) ~= "Instance" then
		return false
	end
	if inst == player_gui then
		return true
	end
	local ok_check, is_descendant = __pcall(inst.IsDescendantOf, inst, player_gui)
	return ok_check and is_descendant == true
end

local function __is_usable_hidden_container(hidden: any, player_gui: Instance?): boolean
	if __typeof(hidden) ~= "Instance" or __is_player_gui_or_descendant(hidden, player_gui) then
		return false
	end
	if hidden.Name == "RobloxGui" then
		return false
	end
	local ok_layer, is_layer = __pcall(hidden.IsA, hidden, "LayerCollector")
	if ok_layer and is_layer then
		return false
	end
	local ok_screen, is_screen = __pcall(hidden.IsA, hidden, "ScreenGui")
	if ok_screen and is_screen then
		return false
	end
	local ok_kids = __pcall(hidden.GetChildren, hidden)
	return ok_kids == true
end

local function __read_name(inst: any): string
	return inst.Name
end

local function __read_parent(inst: any): Instance?
	return inst.Parent
end

local function __write_parent(inst: any, target: Instance): ()
	inst.Parent = target
end

local function __destroy_instance(inst: any): ()
	inst:Destroy()
end

local function __disconnect_conn(conn: RBXScriptConnection): ()
	conn:Disconnect()
end

local function __safe_parent(): Instance?
	local lp = __svc.local_player
	local player_gui: Instance? = lp and lp:FindFirstChild("PlayerGui") or nil

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			return hidden :: Instance
		end
	end

	local cg = __svc.core_gui
	local ok_core = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
	if ok_core then
		return cg :: Instance
	end

	return nil
end

local function __gui_parent(): Instance?
	local lp = __svc.local_player
	local player_gui: Instance? = lp and lp:FindFirstChild("PlayerGui") or nil

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			return hidden :: Instance
		end
	end

	local cg = __svc.core_gui
	local ok_core = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
	if ok_core then
		return cg :: Instance
	end

	return nil
end

local function __ensure_plugin_cap(force_flip: boolean?): ()
	local set_id = __exec.setidentity
	if not set_id then
		return
	end
	if not force_flip and __cap_ready then
		return
	end
	local get_id = __exec.getidentity
	local ok_cur: boolean = false
	local cur: any = 8
	if get_id then
		ok_cur, cur = __pcall(get_id)
	end
	local cur_num: number = (ok_cur and __type(cur) == "number") and (cur :: number) or 8
	local target: number = (cur_num >= 7) and cur_num or 8
	if force_flip or cur_num < 7 then
		if force_flip then
			__pcall(set_id, 2)
		end
		__pcall(set_id, target)
	end
	__cap_ready = true
end

local function __apply_screen_props(gui: any, order: number, check_diff: boolean): ()
	if check_diff then
		if gui.IgnoreGuiInset ~= true then
			gui.IgnoreGuiInset = true
		end
		if gui.ResetOnSpawn ~= false then
			gui.ResetOnSpawn = false
		end
		if gui.AutoLocalize ~= false then
			gui.AutoLocalize = false
		end
		if gui.DisplayOrder ~= order then
			gui.DisplayOrder = order
		end
		if gui.Enabled ~= true then
			gui.Enabled = true
		end
	else
		gui.IgnoreGuiInset = true
		gui.ResetOnSpawn = false
		gui.AutoLocalize = false
		gui.DisplayOrder = order
		gui.Enabled = true
	end
end

local function __promote_gui(gui: ScreenGui, order: number?): ()
	if __typeof(gui) ~= "Instance" then
		return
	end
	local ok_screen, is_screen = __pcall(gui.IsA, gui, "ScreenGui")
	if not ok_screen or not is_screen then
		return
	end

	local resolved_order: number = order or __env.gui_display_order
	local ok_props = __pcall(__apply_screen_props, gui, resolved_order, true)
	if not ok_props then
		__ensure_plugin_cap(true)
		__pcall(__apply_screen_props, gui, resolved_order, false)
	end

	local g: any = gui
	__pcall(function()
		g.ClipToDeviceSafeArea = false
	end)
	__pcall(function()
		g.SafeAreaCompatibility = __enum.SafeAreaCompatibility.None
	end)
	__pcall(function()
		g.ScreenInsets = __enum.ScreenInsets.None
	end)
	__pcall(function()
		g.ZIndexBehavior = __enum.ZIndexBehavior.Sibling
	end)

	local target_parent: Instance? = __gui_parent()
	if not target_parent then
		return
	end

	local function __in_target_parent(): boolean
		local ok_p, parent_now = __pcall(__read_parent, gui)
		if not ok_p or not parent_now then
			return false
		end
		if __exec.compareinstances and __exec.compareinstances(parent_now, target_parent) then
			return true
		end
		if parent_now == target_parent then
			return true
		end
		local ok_is, is_core = __pcall(parent_now.IsA, parent_now, "CoreGui")
		return ok_is and is_core == true
	end

	if not __in_target_parent() then
		local ok_set = __pcall(__write_parent, gui, target_parent)
		if not ok_set or not __in_target_parent() then
			__task_spawn(function()
				__ensure_plugin_cap(true)
				local ok_alive, parent_now = __pcall(__read_parent, gui)
				if ok_alive and parent_now ~= target_parent then
					__pcall(__write_parent, gui, target_parent)
				end
			end)
		end
	end
end

local function __random_name(): string
	local n: number = __math_random(9, 15)
	local parts: { string } = __table_create(n)
	for index = 1, n do
		local pick: number = __math_random(1, __gui_chars_len)
		parts[index] = __string_sub(__gui_chars, pick, pick)
	end
	return __table_concat(parts)
end

local function __registry(): { Instance }
	local genv = __exec.getgenv and __exec.getgenv() or nil
	if genv then
		local registry = __rawget(genv, "__ZenthraGuis")
		if __type(registry) ~= "table" then
			registry = {}
			__rawset(genv, "__ZenthraGuis", registry)
		end
		return registry :: { Instance }
	end
	return __fallback_registry
end

local function __prune_registry(remove_gui: any?): ()
	local registry: { Instance } = __registry()
	if remove_gui == true then
		for index = #registry, 1, -1 do
			local item = registry[index]
			if __typeof(item) == "Instance" then
				__pcall(__destroy_instance, item)
			end
			__table_remove(registry, index)
		end
		return
	end

	local target_inst: Instance? = (__typeof(remove_gui) == "Instance") and (remove_gui :: Instance) or nil
	for index = #registry, 1, -1 do
		local item = registry[index]
		if __typeof(item) ~= "Instance" or (target_inst ~= nil and item == target_inst) then
			__table_remove(registry, index)
		end
	end
end

local function __adopt(gui: ScreenGui): ScreenGui
	if __typeof(gui) ~= "Instance" then
		return gui
	end
	local genv = __exec.getgenv and __exec.getgenv() or nil
	local protect: any = genv and __rawget(genv, "protectgui") or nil
	if __typeof(protect) ~= "function" then
		local syn_tbl = (genv and __rawget(genv, "syn")) or __exec.syn
		protect = (__type(syn_tbl) == "table") and (syn_tbl :: any).protect_gui or nil
	end
	if __typeof(protect) == "function" then
		__pcall(protect, gui)
	end

	local registry: { Instance } = __registry()
	for index = #registry, 1, -1 do
		if __typeof(registry[index]) ~= "Instance" then
			__table_remove(registry, index)
		elseif registry[index] == (gui :: any) then
			return gui
		end
	end
	__table_insert(registry, gui :: Instance)
	return gui
end

local function __teardown(): ()
	local genv = __exec.getgenv and __exec.getgenv() or nil
	__core.state.pending_config_token = (__core.state.pending_config_token or 0) + 1
	__core.config._queued = false

	local on_destroy = __core.state.on_destroy
	__core.state.on_destroy = nil
	if __type(on_destroy) == "function" then
		__pcall(on_destroy)
	end

	local media = __core.media
	local stop_fn: any = media and (media.__stop or media.stop or media.Stop) or nil
	if __type(stop_fn) == "function" then
		for _, win in __ipairs(__zenthra.Windows) do
			__pcall(stop_fn, win)
		end
	end

	local bind_name = __core.state.ui_mouse_bind
	__core.state.ui_mouse_bind = nil
	if bind_name then
		__pcall(function()
			__svc.run:UnbindFromRenderStep(bind_name)
		end)
	end

	__core.state.ui_cursor_unlocked = false
	__core.state.ui_orbit_lock = false
	__core.state.thirdperson_active = false
	__core.state.get_shooter_mouse_locked = nil

	for _, conn in __ipairs(__core.state.connections) do
		__pcall(__disconnect_conn, conn)
	end
	__table_clear(__core.state.connections)
	__table_clear(__core.state.theme_bindings)
	__table_clear(__zenthra.Options)
	__table_clear(__zenthra.Binds)
	__table_clear(__core.binds.listeners)
	__core.binds.binding = false

	local registry = __registry()
	for _, gui in __ipairs(registry) do
		if __typeof(gui) == "Instance" then
			__pcall(__destroy_instance, gui)
		end
	end
	__table_clear(registry)

	if genv then
		__rawset(genv, "__ZenthraTeardown", nil)
	end
end

__env.__safe_parent = __safe_parent
__env.__gui_parent = __gui_parent
__env.__ensure_plugin_cap = __ensure_plugin_cap
__env.__promote_gui = __promote_gui
__env.__random_name = __random_name
__env.__registry = __registry
__env.__prune_registry = __prune_registry
__env.__adopt = __adopt
__env.__teardown = __teardown

__env.safe_parent = __safe_parent
__env.gui_parent = __gui_parent
__env.ensure_plugin_cap = __ensure_plugin_cap
__env.promote_gui = __promote_gui :: any
__env.random_name = __random_name
__env.registry = __registry
__env.prune_registry = __prune_registry :: any
__env.adopt = __adopt

do
	__ensure_plugin_cap(false)
	local genv = __exec.getgenv and __exec.getgenv() or nil
	local previous = genv and __rawget(genv, "__ZenthraTeardown") or nil
	if __type(previous) == "function" then
		__pcall(previous)
	end

	local registry = __registry()
	for _, gui in __ipairs(registry) do
		if __typeof(gui) == "Instance" then
			__pcall(__destroy_instance, gui)
		end
	end
	__table_clear(registry)

	if genv then
		__rawset(genv, "__ZenthraTeardown", __teardown)
	end
end

return __env
