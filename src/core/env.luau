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
local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __enum = __stdlib.enum

local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __pairs = __stdlib.pairs
local __ipairs = __stdlib.ipairs
local __rawget = __stdlib.rawget
local __rawset = __stdlib.rawset
local __setmetatable = __stdlib.setmetatable
local __task_spawn = __stdlib.task.spawn
local __task_wait = __stdlib.task.wait
local __task_cancel = __stdlib.task.cancel
local __math_random = __stdlib.math.random
local __string_sub = __stdlib.string.sub
local __string_lower = __stdlib.string.lower
local __string_find = __stdlib.string.find
local __table_create = __stdlib.table.create
local __table_concat = __stdlib.table.concat
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear

local __inst = __ctor.inst
local __v2 = __ctor.v2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __clock = __ctor.clock

local __fallback_registry: { Instance } = {}
local __cap_ready: boolean = false
local __last_identity: number? = nil
local __gui_chars: string = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
local __gui_chars_len: number = #__gui_chars

local __drawing_host_hints: { string } = { "drawing", "dxdraw", "render", "overlay", "espgui" }
local __drawing_hosts: { [Instance]: boolean } = __setmetatable({}, { __mode = "k" })
local __drawing_host_probe_done: boolean = false
local __last_drawing_guard: number = 0

local __vp_ws_conn: RBXScriptConnection? = nil
local __vp_cam_conn: RBXScriptConnection? = nil
local __vp_poll_alive: boolean = false
local __vp_poll_token: number = 0
local __vp_poll_thread: thread? = nil

type __cursor_pair = {
	from: any,
	to: any,
	is_root: boolean,
	is_gui: boolean,
	is_img: boolean,
	is_txt: boolean,
}

local __cursor_overlay: Frame? = nil
local __cursor_source: any = nil
local __cursor_clone: any = nil
local __cursor_pairs: { __cursor_pair } = {}
local __cursor_rs_conn: RBXScriptConnection? = nil
local __cursor_pg_conn: RBXScriptConnection? = nil
local __cursor_if_conn: RBXScriptConnection? = nil
local __cursor_probe_conn: RBXScriptConnection? = nil
local __cursor_enabled: boolean = false
local __cursor_active: boolean = false
local __cursor_probed: boolean = false

local function __get_genv(): { [string]: any }?
	local fn = __exec.getgenv
	if fn == nil then
		return nil
	end
	local ok, env_tbl = __pcall(fn)
	if ok and __type(env_tbl) == "table" then
		return env_tbl :: { [string]: any }
	end
	return nil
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

local function __read_local_player(players_svc: any): any
	return players_svc.LocalPlayer
end

local function __get_local_player(): any
	local lp = __svc.local_player
	if lp ~= nil then
		return lp
	end
	local players_svc = __svc.players
	if players_svc ~= nil then
		local ok_lp, found = __pcall(__read_local_player, players_svc)
		if ok_lp and found ~= nil then
			__svc.local_player = found
			return found
		end
	end
	return nil
end

local function __find_player_gui_raw(lp: any): any
	return lp:FindFirstChildOfClass("PlayerGui") or lp:FindFirstChild("PlayerGui")
end

local function __wait_player_gui_raw(lp: any, timeout: number): any
	return lp:WaitForChild("PlayerGui", timeout)
end

local function __find_player_gui_no_wait(): Instance?
	local lp = __get_local_player()
	if not lp then
		return nil
	end
	local ok_find, pg = __pcall(__find_player_gui_raw, lp)
	if ok_find and __typeof(pg) == "Instance" then
		return pg :: Instance
	end
	return nil
end

local function __wait_player_gui(timeout: number?): Instance?
	local lp = __get_local_player()
	if not lp then
		return nil
	end
	local ok_wait, pg = __pcall(__wait_player_gui_raw, lp, timeout or 5)
	if ok_wait and __typeof(pg) == "Instance" then
		return pg :: Instance
	end
	return nil
end

local function __player_gui_parent(wait_timeout: number?): Instance?
	local pg = __find_player_gui_no_wait()
	if pg ~= nil then
		return pg
	end
	if __type(wait_timeout) == "number" and (wait_timeout :: number) > 0 then
		return __wait_player_gui(wait_timeout)
	end
	return nil
end

local function __get_core_gui(): Instance?
	local cg = __svc.core_gui
	if __typeof(cg) == "Instance" then
		return cg :: Instance
	end
	local fetched = __rt.safe_service("CoreGui")
	if __typeof(fetched) == "Instance" then
		__svc.core_gui = fetched
		return fetched :: Instance
	end
	return nil
end

local function __is_same_instance(a: any, b: any): boolean
	if a == b then
		return true
	end
	if __exec.compareinstances ~= nil then
		local ok_cmp, same = __pcall(__exec.compareinstances, a, b)
		if ok_cmp and same == true then
			return true
		end
	end
	return false
end

local function __is_player_gui_or_descendant(inst: any, player_gui: Instance?): boolean
	if not player_gui or __typeof(inst) ~= "Instance" then
		return false
	end
	if __is_same_instance(inst, player_gui) then
		return true
	end
	local ok_check, is_descendant = __pcall(inst.IsDescendantOf, inst, player_gui)
	return ok_check and is_descendant == true
end

local function __is_usable_hidden_container(hidden: any, player_gui: Instance?): boolean
	if __typeof(hidden) ~= "Instance" or __is_player_gui_or_descendant(hidden, player_gui) then
		return false
	end
	local ok_name, name_val = __pcall(__read_name, hidden)
	if not ok_name or name_val == "RobloxGui" then
		return false
	end
	local ok_layer, is_layer = __pcall(hidden.IsA, hidden, "LayerCollector")
	if not ok_layer or is_layer then
		return false
	end
	local ok_screen, is_screen = __pcall(hidden.IsA, hidden, "ScreenGui")
	if ok_screen and is_screen then
		return false
	end
	local ok_kids = __pcall(hidden.GetChildren, hidden)
	return ok_kids == true
end

local function __try_parent_gui(gui: any, container: any): boolean
	if __typeof(gui) ~= "Instance" or __typeof(container) ~= "Instance" then
		return false
	end
	local ok_set = __pcall(__write_parent, gui, container)
	if not ok_set then
		return false
	end
	local ok_check, parent_now = __pcall(__read_parent, gui)
	return ok_check and parent_now ~= nil
end

local function __ensure_plugin_cap(force_flip: boolean?): number?
	local set_id = __exec.setidentity
	if not set_id then
		return nil
	end
	if not force_flip and __cap_ready then
		return __last_identity
	end
	local get_id = __exec.getidentity
	local prev: number? = nil
	if get_id then
		local ok_cur, cur = __pcall(get_id)
		if ok_cur and __type(cur) == "number" then
			prev = cur :: number
		end
	end
	local cur_num: number = prev or 8
	local target: number = (cur_num >= 7) and cur_num or 8
	if force_flip or cur_num < 7 then
		if force_flip then
			__pcall(set_id, 2)
		end
		__pcall(set_id, target)
	end
	__last_identity = prev
	__cap_ready = true
	return prev
end

local function __parent_gui(gui: Instance): (boolean, Instance?)
	if __typeof(gui) ~= "Instance" then
		return false, nil
	end
	local player_gui: Instance? = __find_player_gui_no_wait()

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			if __try_parent_gui(gui, hidden) then
				return true, hidden :: Instance
			end
		end
	end

	local prev_id: number? = __ensure_plugin_cap(true)
	local cg = __get_core_gui()
	if __typeof(cg) == "Instance" then
		local ok_parent = __try_parent_gui(gui, cg)
		if __exec.setidentity and __type(prev_id) == "number" then
			__pcall(__exec.setidentity, prev_id :: number)
		end
		if ok_parent then
			return true, cg :: Instance
		end
	elseif __exec.setidentity and __type(prev_id) == "number" then
		__pcall(__exec.setidentity, prev_id :: number)
	end

	local pg = player_gui or __wait_player_gui(5)
	if __typeof(pg) == "Instance" then
		if __try_parent_gui(gui, pg) then
			return true, pg :: Instance
		end
	end

	return false, nil
end

local function __safe_parent(): Instance?
	local player_gui: Instance? = __find_player_gui_no_wait()

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			return hidden :: Instance
		end
	end

	local cg = __get_core_gui()
	local ok_core: boolean = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
	if not ok_core then
		local prev_id: number? = __ensure_plugin_cap(true)
		cg = __get_core_gui()
		ok_core = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
		if __exec.setidentity and __type(prev_id) == "number" then
			__pcall(__exec.setidentity, prev_id :: number)
		end
	end
	if ok_core then
		return cg :: Instance
	end

	return player_gui or __wait_player_gui(5) or cg
end

local function __gui_parent(): Instance?
	local player_gui: Instance? = __find_player_gui_no_wait()

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			return hidden :: Instance
		end
	end

	local cg = __get_core_gui()
	local ok_core = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
	if ok_core then
		return cg :: Instance
	end

	return player_gui or __wait_player_gui(5)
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
		__parent_gui(gui)
		return
	end

	local function __in_target_parent(): boolean
		local ok_p, parent_now = __pcall(__read_parent, gui)
		if not ok_p or not parent_now then
			return false
		end
		if __is_same_instance(parent_now, target_parent) then
			return true
		end
		local ok_is, is_core = __pcall(parent_now.IsA, parent_now, "CoreGui")
		return ok_is and is_core == true
	end

	if not __in_target_parent() then
		local ok_set = __try_parent_gui(gui, target_parent)
		if not ok_set or not __in_target_parent() then
			local ok_fallback = __parent_gui(gui)
			if not ok_fallback then
				__task_spawn(function()
					__ensure_plugin_cap(true)
					local ok_alive, parent_now = __pcall(__read_parent, gui)
					if ok_alive and parent_now == nil then
						__parent_gui(gui)
					end
				end)
			end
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
	local genv = __get_genv()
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

local function __protect_gui_instance(gui: any): ()
	local genv = __get_genv()
	local protect: any = genv and __rawget(genv, "protectgui") or nil
	if __typeof(protect) ~= "function" then
		local syn_tbl = (genv and __rawget(genv, "syn")) or __exec.syn
		protect = (__type(syn_tbl) == "table") and (syn_tbl :: any).protect_gui or nil
	end
	if __typeof(protect) == "function" then
		__pcall(protect, gui)
	end
end

local function __adopt(gui: ScreenGui): ScreenGui
	if __typeof(gui) ~= "Instance" then
		return gui
	end
	__protect_gui_instance(gui)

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

local function __read_drawing_new(drawing_lib: any): boolean
	return __type(drawing_lib.new) == "function"
end

local function __get_drawing_lib(): any
	local drawing_lib: any = __exec.drawing
	if drawing_lib == nil then
		local genv = __get_genv()
		if genv ~= nil then
			drawing_lib = __rawget(genv, "Drawing")
		end
	end
	if drawing_lib == nil then
		return nil
	end
	local ok_new, has_new = __pcall(__read_drawing_new, drawing_lib)
	if ok_new and has_new == true then
		return drawing_lib
	end
	return nil
end

local function __drawing_relocation_target(): Instance?
	local hidden = __safe_parent()
	local player_gui = __find_player_gui_no_wait()
	if hidden == nil or __is_player_gui_or_descendant(hidden, player_gui) then
		return nil
	end
	return hidden
end

local function __conceal_drawing_host(gui: any, hidden: Instance?): boolean
	if __typeof(gui) ~= "Instance" then
		return false
	end
	local changed: boolean = false
	__protect_gui_instance(gui)

	local ok_name, raw_name = __pcall(__read_name, gui)
	if ok_name and __type(raw_name) == "string" then
		local lowered: string = __string_lower(raw_name)
		for _, hint in __ipairs(__drawing_host_hints) do
			if __string_find(lowered, hint, 1, true) ~= nil then
				__pcall(function()
					gui.Name = __random_name()
				end)
				changed = true
				break
			end
		end
	end

	__pcall(function()
		if gui:IsA("ScreenGui") and gui.ResetOnSpawn then
			gui.ResetOnSpawn = false
			changed = true
		end
	end)

	if hidden ~= nil then
		local ok_parent, parent_now = __pcall(__read_parent, gui)
		if ok_parent and not __is_same_instance(parent_now, hidden) then
			if __try_parent_gui(gui, hidden) then
				changed = true
			end
		end
	end

	return changed
end

local function __remove_probe_drawing(probe: any): ()
	if __type(probe.Remove) == "function" then
		probe:Remove()
	elseif __type(probe.Destroy) == "function" then
		probe:Destroy()
	end
end

local function __hide_drawing_host(): boolean
	local drawing_lib = __get_drawing_lib()
	if drawing_lib == nil then
		return false
	end

	local hidden: Instance? = __drawing_relocation_target()
	local touched: number = 0
	local has_live_host: boolean = false

	for gui in __pairs(__drawing_hosts) do
		local ok_p, parent_now = __pcall(__read_parent, gui)
		if ok_p and parent_now ~= nil then
			has_live_host = true
			if __conceal_drawing_host(gui, hidden) then
				touched += 1
			end
		end
	end

	if has_live_host and __drawing_host_probe_done then
		return touched > 0
	end

	local roots: { Instance } = {}
	local player_gui = __find_player_gui_no_wait()
	if player_gui ~= nil then
		__table_insert(roots, player_gui)
	end
	local cg = __get_core_gui()
	if cg ~= nil then
		__table_insert(roots, cg)
	end
	if #roots == 0 then
		return touched > 0
	end

	local ours: { [Instance]: boolean } = {}
	for _, gui in __ipairs(__registry()) do
		ours[gui] = true
	end

	local before: { [Instance]: boolean } = {}
	for _, root in __ipairs(roots) do
		local ok_ch, children = __pcall(root.GetChildren, root)
		if ok_ch and __type(children) == "table" then
			for _, child in __ipairs(children :: { Instance }) do
				before[child] = true
				local ok_is, is_layer = __pcall(child.IsA, child, "LayerCollector")
				if ok_is and is_layer and not ours[child] and not __drawing_hosts[child] then
					local ok_nm, child_name = __pcall(__read_name, child)
					if ok_nm and __type(child_name) == "string" then
						local lowered: string = __string_lower(child_name)
						for _, hint in __ipairs(__drawing_host_hints) do
							if __string_find(lowered, hint, 1, true) ~= nil then
								__drawing_hosts[child] = true
								has_live_host = true
								if __conceal_drawing_host(child, hidden) then
									touched += 1
								end
								break
							end
						end
					end
				end
			end
		end
	end

	if not __drawing_host_probe_done then
		__drawing_host_probe_done = true
		if not has_live_host then
			local ok_probe, probe = __pcall(drawing_lib.new, "Square")
			if ok_probe and probe ~= nil then
				for _, root in __ipairs(roots) do
					local ok_ch2, children2 = __pcall(root.GetChildren, root)
					if ok_ch2 and __type(children2) == "table" then
						for _, child in __ipairs(children2 :: { Instance }) do
							local ok_is2, is_layer2 = __pcall(child.IsA, child, "LayerCollector")
							if not before[child] and ok_is2 and is_layer2 and not ours[child] then
								__drawing_hosts[child] = true
								has_live_host = true
								if __conceal_drawing_host(child, hidden) then
									touched += 1
								end
							end
						end
					end
				end
				__pcall(__remove_probe_drawing, probe)
			end
		end
	end

	return touched > 0
end

local function __guard_drawing(force: boolean?): ()
	if not force and __drawing_host_probe_done then
		for gui in __pairs(__drawing_hosts) do
			local ok_p, parent_now = __pcall(__read_parent, gui)
			if ok_p and parent_now ~= nil then
				return
			end
		end
	end
	local now: number = __clock()
	if not force and (now - __last_drawing_guard) < 3 then
		return
	end
	__last_drawing_guard = now
	__pcall(__hide_drawing_host)
end

local function __is_valid_cursor_source(candidate: any): boolean
	if __typeof(candidate) ~= "Instance" then
		return false
	end
	local ok_p, parent_now = __pcall(__read_parent, candidate)
	if not ok_p or parent_now == nil then
		return false
	end
	local ok_dmg, anc_dmg = __pcall(candidate.FindFirstAncestor, candidate, "DamageGraph")
	if ok_dmg and anc_dmg ~= nil then
		return false
	end
	local ok_cat, anc_cat = __pcall(candidate.FindFirstAncestor, candidate, "GUI_Catalog")
	if ok_cat and anc_cat ~= nil then
		return false
	end
	local ok_txt, is_txt = __pcall(candidate.IsA, candidate, "TextLabel")
	if ok_txt and is_txt then
		return false
	end
	local ok_sub, sub_txt = __pcall(candidate.FindFirstChildWhichIsA, candidate, "TextLabel", true)
	if ok_sub and sub_txt ~= nil then
		return false
	end
	return true
end

local function __sync_cursor_prop(to: any, from: any, prop: string): ()
	local value = from[prop]
	if to[prop] ~= value then
		to[prop] = value
	end
end

local function __drop_env_conn(conn: RBXScriptConnection?): ()
	if conn == nil then
		return
	end
	local disc = __core.util.__disconnect
	if __type(disc) == "function" then
		__pcall(disc, conn)
		return
	end
	__pcall(__disconnect_conn, conn)
	local conns = __core.state.connections
	local count: number = #conns
	for idx = count, 1, -1 do
		if conns[idx] == conn then
			if idx < count then
				conns[idx] = conns[count]
			end
			conns[count] = nil :: any
			break
		end
	end
end

local function __track_env_conn(signal: any, fn: (...any) -> ()): RBXScriptConnection?
	if signal == nil then
		return nil
	end
	local util_conn = __core.util.__connect
	if __type(util_conn) == "function" then
		local ok_u, c_u = __pcall(util_conn, signal, fn)
		if ok_u and c_u ~= nil then
			return c_u :: RBXScriptConnection
		end
		return nil
	end
	local ok_c, c_raw = __pcall(signal.Connect, signal, fn)
	if ok_c and c_raw ~= nil then
		__table_insert(__core.state.connections, c_raw :: RBXScriptConnection)
		return c_raw :: RBXScriptConnection
	end
	return nil
end

local function __collect_cursor_pairs(from: any, to: any, is_root: boolean, out: { __cursor_pair }): ()
	if __typeof(from) ~= "Instance" or __typeof(to) ~= "Instance" then
		return
	end
	local ok_fg, f_gui = __pcall(from.IsA, from, "GuiObject")
	local ok_tg, t_gui = __pcall(to.IsA, to, "GuiObject")
	local ok_fi, f_img = __pcall(from.IsA, from, "ImageLabel")
	local ok_ti, t_img = __pcall(to.IsA, to, "ImageLabel")
	local ok_ft, f_txt = __pcall(from.IsA, from, "TextLabel")
	local ok_tt, t_txt = __pcall(to.IsA, to, "TextLabel")
	out[#out + 1] = {
		from = from,
		to = to,
		is_root = is_root,
		is_gui = ok_fg and ok_tg and f_gui == true and t_gui == true,
		is_img = ok_fi and ok_ti and f_img == true and t_img == true,
		is_txt = ok_ft and ok_tt and f_txt == true and t_txt == true,
	}
	local ok_ch, children = __pcall(from.GetChildren, from)
	if ok_ch and __type(children) == "table" then
		for _, child in __ipairs(children :: { Instance }) do
			local ok_fc, copy = __pcall(to.FindFirstChild, to, child.Name)
			if ok_fc and copy ~= nil then
				__collect_cursor_pairs(child, copy, false, out)
			end
		end
	end
end

local function __paint_cursor_cached(): ()
	for idx = 1, #__cursor_pairs do
		local pair: __cursor_pair = __cursor_pairs[idx]
		local from = pair.from
		local to = pair.to
		if pair.is_gui then
			__sync_cursor_prop(to, from, "Visible")
			__sync_cursor_prop(to, from, "AnchorPoint")
			__sync_cursor_prop(to, from, "Rotation")
			if pair.is_root then
				local abs = from.AbsolutePosition
				local size = from.AbsoluteSize
				local anc = from.AnchorPoint
				local parent = to.Parent
				local origin = (parent and parent:IsA("GuiObject")) and parent.AbsolutePosition or __v2(0, 0)
				local want_size = __u2_off(size.X, size.Y)
				local want_pos = __u2_off(
					abs.X + size.X * anc.X - origin.X,
					abs.Y + size.Y * anc.Y - origin.Y
				)
				if to.Size ~= want_size then
					to.Size = want_size
				end
				if to.Position ~= want_pos then
					to.Position = want_pos
				end
			else
				__sync_cursor_prop(to, from, "Size")
				__sync_cursor_prop(to, from, "Position")
			end
		end
		if pair.is_img then
			__sync_cursor_prop(to, from, "Image")
			__sync_cursor_prop(to, from, "ImageColor3")
			__sync_cursor_prop(to, from, "ImageTransparency")
			__sync_cursor_prop(to, from, "ImageRectOffset")
			__sync_cursor_prop(to, from, "ImageRectSize")
			__sync_cursor_prop(to, from, "ScaleType")
		end
		if pair.is_txt then
			__sync_cursor_prop(to, from, "Text")
			__sync_cursor_prop(to, from, "TextColor3")
			__sync_cursor_prop(to, from, "TextTransparency")
			__sync_cursor_prop(to, from, "TextStrokeTransparency")
			__sync_cursor_prop(to, from, "TextSize")
		end
	end
end

local function __sync_viewport_from_cam(cam: any): ()
	if cam == nil then
		return
	end
	local sz = cam.ViewportSize
	if __typeof(sz) == "Vector2" and sz.X > 0 and sz.Y > 0 then
		__env.viewport = sz
	end
end

local function __stop_vp_poll(): ()
	__vp_poll_alive = false
	__vp_poll_token += 1
	local thr = __vp_poll_thread
	__vp_poll_thread = nil
	if thr ~= nil and __task_cancel ~= nil then
		__pcall(__task_cancel, thr)
	end
end

local function __start_vp_poll_fallback(): ()
	__stop_vp_poll()
	if __svc.workspace == nil or __task_wait == nil then
		return
	end
	__vp_poll_alive = true
	__vp_poll_token += 1
	local tok: number = __vp_poll_token
	__vp_poll_thread = __task_spawn(function()
		while __vp_poll_alive and __vp_poll_token == tok do
			__task_wait(0.3)
			if not __vp_poll_alive or __vp_poll_token ~= tok then
				break
			end
			local ws = __svc.workspace
			if ws ~= nil then
				local ok_c, cur_cam = __pcall(function()
					return ws.CurrentCamera
				end)
				if ok_c and cur_cam ~= nil then
					__pcall(__sync_viewport_from_cam, cur_cam)
				end
			end
		end
	end)
end

local function __bind_camera_viewport(cam: any): ()
	if __vp_cam_conn ~= nil then
		local prev = __vp_cam_conn
		__vp_cam_conn = nil
		__drop_env_conn(prev)
	end
	__stop_vp_poll()
	if cam == nil then
		return
	end
	__pcall(__sync_viewport_from_cam, cam)
	local ok_sig, sig = __pcall(function()
		return cam:GetPropertyChangedSignal("ViewportSize")
	end)
	if ok_sig and sig ~= nil then
		__vp_cam_conn = __track_env_conn(sig, function()
			__pcall(__sync_viewport_from_cam, cam)
		end)
	end
	if __vp_cam_conn == nil then
		__start_vp_poll_fallback()
	end
end

local function __stop_viewport_tracker(): ()
	__stop_vp_poll()
	if __vp_ws_conn ~= nil then
		local prev_ws = __vp_ws_conn
		__vp_ws_conn = nil
		__drop_env_conn(prev_ws)
	end
	if __vp_cam_conn ~= nil then
		local prev_cam = __vp_cam_conn
		__vp_cam_conn = nil
		__drop_env_conn(prev_cam)
	end
end

local function __start_viewport_tracker(): ()
	__stop_viewport_tracker()
	local ws = __svc.workspace
	if ws == nil then
		return
	end
	local ok_cam, cam = __pcall(function()
		return ws.CurrentCamera
	end)
	if ok_cam and cam ~= nil then
		__bind_camera_viewport(cam)
	end
	local ok_sig, sig = __pcall(function()
		return ws:GetPropertyChangedSignal("CurrentCamera")
	end)
	if ok_sig and sig ~= nil then
		__vp_ws_conn = __track_env_conn(sig, function()
			local ok_next, next_cam = __pcall(function()
				return ws.CurrentCamera
			end)
			__bind_camera_viewport(if ok_next then next_cam else nil)
		end)
	end
end

local function __ensure_viewport_tracker(): ()
	if __vp_ws_conn == nil or (__vp_ws_conn :: any).Connected ~= true then
		__start_viewport_tracker()
	end
end

local function __disconnect_cursor_watchers(): ()
	if __cursor_pg_conn ~= nil then
		local c = __cursor_pg_conn
		__cursor_pg_conn = nil
		__drop_env_conn(c)
	end
	if __cursor_if_conn ~= nil then
		local c = __cursor_if_conn
		__cursor_if_conn = nil
		__drop_env_conn(c)
	end
	if __cursor_probe_conn ~= nil then
		local c = __cursor_probe_conn
		__cursor_probe_conn = nil
		__drop_env_conn(c)
	end
end

local function __disconnect_cursor_render(): ()
	if __cursor_rs_conn ~= nil then
		local c = __cursor_rs_conn
		__cursor_rs_conn = nil
		__drop_env_conn(c)
	end
end

local function __destroy_cursor_clone(): ()
	__table_clear(__cursor_pairs)
	if __cursor_clone ~= nil then
		local dead = __cursor_clone
		__cursor_clone = nil
		__pcall(__destroy_instance, dead)
	end
end

local function __reset_cursor_state(): ()
	__disconnect_cursor_render()
	__disconnect_cursor_watchers()
	__destroy_cursor_clone()
	__cursor_source = nil
	__cursor_overlay = nil
	__cursor_enabled = false
	__cursor_active = false
	__cursor_probed = false
end

local function __mount_cursor_source(candidate: any): boolean
	local overlay = __cursor_overlay
	if overlay == nil or overlay.Parent == nil then
		return false
	end
	if not __is_valid_cursor_source(candidate) then
		return false
	end
	__destroy_cursor_clone()
	local ok_clone, cloned = __pcall(candidate.Clone, candidate)
	if not ok_clone or cloned == nil then
		return false
	end
	cloned.Name = "Cursor"
	local ok_gui, is_gui = __pcall(cloned.IsA, cloned, "GuiObject")
	if ok_gui and is_gui == true then
		cloned.ZIndex = 100001
		cloned.Active = false
	end
	local ok_parent = __pcall(__write_parent, cloned, overlay)
	if not ok_parent then
		__ensure_plugin_cap(true)
		ok_parent = __pcall(__write_parent, cloned, overlay)
	end
	if not ok_parent or cloned.Parent ~= overlay then
		__pcall(__destroy_instance, cloned)
		return false
	end
	__cursor_source = candidate
	__cursor_clone = cloned
	__collect_cursor_pairs(candidate, cloned, true, __cursor_pairs)
	return true
end

local function __probe_cursor_once(): boolean
	local player_gui = __find_player_gui_no_wait()
	if player_gui == nil then
		return false
	end
	local ok_if, iface = __pcall(player_gui.FindFirstChild, player_gui, "Interface")
	local candidate: any = nil
	if ok_if and iface ~= nil then
		local ok_c, found = __pcall(iface.FindFirstChild, iface, "Cursor")
		if ok_c then
			candidate = found
		end
	end
	if __mount_cursor_source(candidate) then
		return true
	end
	local ok_deep, deep = __pcall(player_gui.FindFirstChild, player_gui, "Cursor", true)
	if ok_deep and deep ~= nil then
		return __mount_cursor_source(deep)
	end
	return false
end

local __start_cursor_render: () -> ()
local __attach_cursor_watchers: () -> ()

__attach_cursor_watchers = function(): ()
	__disconnect_cursor_watchers()
	if not __cursor_enabled or not __cursor_active or __cursor_source ~= nil then
		return
	end
	local player_gui = __find_player_gui_no_wait()
	if player_gui == nil then
		return
	end
	local function __watch_interface(iface: any): ()
		if __cursor_if_conn ~= nil then
			local prev = __cursor_if_conn
			__cursor_if_conn = nil
			__drop_env_conn(prev)
		end
		if iface == nil then
			return
		end
		local ok_sig, sig = __pcall(function()
			return iface.ChildAdded
		end)
		if ok_sig and sig ~= nil then
			__cursor_if_conn = __track_env_conn(sig, function(child: any)
				if not __cursor_enabled or not __cursor_active or __cursor_source ~= nil then
					return
				end
				local ok_nm, nm = __pcall(__read_name, child)
				if ok_nm and nm == "Cursor" and __mount_cursor_source(child) then
					__disconnect_cursor_watchers()
					__start_cursor_render()
				end
			end)
		end
	end
	local ok_if, existing_if = __pcall(player_gui.FindFirstChild, player_gui, "Interface")
	if ok_if and existing_if ~= nil then
		__watch_interface(existing_if)
	end
	local ok_pg_sig, pg_sig = __pcall(function()
		return player_gui.ChildAdded
	end)
	if ok_pg_sig and pg_sig ~= nil then
		__cursor_pg_conn = __track_env_conn(pg_sig, function(child: any)
			if not __cursor_enabled or not __cursor_active or __cursor_source ~= nil then
				return
			end
			local ok_nm, nm = __pcall(__read_name, child)
			if not ok_nm then
				return
			end
			if nm == "Cursor" then
				if __mount_cursor_source(child) then
					__disconnect_cursor_watchers()
					__start_cursor_render()
				end
			elseif nm == "Interface" then
				local ok_fc, found = __pcall(child.FindFirstChild, child, "Cursor")
				if ok_fc and found ~= nil and __mount_cursor_source(found) then
					__disconnect_cursor_watchers()
					__start_cursor_render()
					return
				end
				__watch_interface(child)
			end
		end)
	end
	if __cursor_pg_conn == nil and __svc.run ~= nil then
		__cursor_probe_conn = __track_env_conn(__svc.run.RenderStepped, function()
			local overlay = __cursor_overlay
			if not __cursor_enabled or not __cursor_active or overlay == nil or overlay.Parent == nil then
				__disconnect_cursor_watchers()
				return
			end
			if __cursor_source ~= nil then
				__disconnect_cursor_watchers()
				__start_cursor_render()
				return
			end
			local pg = __find_player_gui_no_wait()
			if pg == nil then
				return
			end
			local ok_i, if_node = __pcall(pg.FindFirstChild, pg, "Interface")
			local cand: any = nil
			if ok_i and if_node ~= nil then
				local ok_c, found = __pcall(if_node.FindFirstChild, if_node, "Cursor")
				if ok_c then
					cand = found
				end
			end
			if cand == nil then
				local ok_d, direct = __pcall(pg.FindFirstChild, pg, "Cursor")
				if ok_d then
					cand = direct
				end
			end
			if cand ~= nil and __mount_cursor_source(cand) then
				__disconnect_cursor_watchers()
				__pcall(__paint_cursor_cached)
				if not overlay.Visible then
					__pcall(function()
						overlay.Visible = true
					end)
				end
				__start_cursor_render()
			end
		end)
	end
end

__start_cursor_render = function(): ()
	if not __cursor_enabled or not __cursor_active or __svc.run == nil then
		return
	end
	if __cursor_rs_conn ~= nil and (__cursor_rs_conn :: any).Connected == true then
		return
	end
	if __cursor_source == nil or __cursor_clone == nil or __cursor_overlay == nil then
		return
	end
	local overlay = __cursor_overlay
	__cursor_rs_conn = __track_env_conn(__svc.run.RenderStepped, function()
		__ensure_plugin_cap(false)
		if not __cursor_enabled or not __cursor_active or overlay.Parent == nil then
			__disconnect_cursor_render()
			if overlay.Parent == nil then
				__reset_cursor_state()
			elseif overlay.Visible then
				__pcall(function()
					overlay.Visible = false
				end)
			end
			return
		end
		local src = __cursor_source
		local cln = __cursor_clone
		local ok_sp, src_parent = __pcall(__read_parent, src)
		if not ok_sp or src_parent == nil or cln == nil or cln.Parent ~= overlay then
			__cursor_source = nil
			__destroy_cursor_clone()
			if overlay.Visible then
				__pcall(function()
					overlay.Visible = false
				end)
			end
			__disconnect_cursor_render()
			__attach_cursor_watchers()
			return
		end
		__pcall(__paint_cursor_cached)
		if not overlay.Visible then
			__pcall(function()
				overlay.Visible = true
			end)
		end
	end)
end

local function __set_cursor_active(active: boolean): ()
	if active == true then
		__ensure_viewport_tracker()
		local overlay = __cursor_overlay
		if not __cursor_enabled or overlay == nil or overlay.Parent == nil then
			return
		end
		__cursor_active = true
		if __cursor_source ~= nil then
			local ok_sp, src_parent = __pcall(__read_parent, __cursor_source)
			if not ok_sp or src_parent == nil or __cursor_clone == nil or __cursor_clone.Parent ~= overlay then
				__cursor_source = nil
				__destroy_cursor_clone()
			end
		end
		if __cursor_source == nil and not __cursor_probed then
			__cursor_probed = true
			__probe_cursor_once()
		end
		if __cursor_source ~= nil then
			__disconnect_cursor_watchers()
			__start_cursor_render()
		else
			if overlay.Visible then
				__pcall(function()
					overlay.Visible = false
				end)
			end
			__disconnect_cursor_render()
			__attach_cursor_watchers()
		end
		return
	end

	for _, win: any in __ipairs(__zenthra.Windows) do
		if win.Open == true and win._destroying ~= true then
			return
		end
	end
	__cursor_active = false
	__disconnect_cursor_render()
	__disconnect_cursor_watchers()
	if __cursor_overlay ~= nil and __cursor_overlay.Visible then
		local ov = __cursor_overlay
		__pcall(function()
			ov.Visible = false
		end)
	end
end

local function __bind_game_cursor(screen: ScreenGui): ()
	if __typeof(screen) ~= "Instance" or __svc.run == nil then
		return
	end
	local ok_existing, existing = __pcall(screen.FindFirstChild, screen, "GameCursor")
	if ok_existing and existing ~= nil then
		return
	end

	__reset_cursor_state()

	local overlay = __inst("Frame") :: Frame
	overlay.Name = "GameCursor"
	overlay.BackgroundTransparency = 1
	overlay.BorderSizePixel = 0
	overlay.Size = __u2_scl(1, 1)
	overlay.Visible = false
	overlay.Active = false
	overlay.ZIndex = 100000
	local ok_overlay = __pcall(__write_parent, overlay, screen)
	if not ok_overlay then
		__ensure_plugin_cap(true)
		__pcall(__write_parent, overlay, screen)
	end

	__cursor_overlay = overlay
	__cursor_enabled = true
	__cursor_probed = false
	__set_cursor_active(true)
end

local function __teardown(): ()
	local genv = __get_genv()
	__stop_viewport_tracker()
	__reset_cursor_state()
	__drawing_host_probe_done = false
	__last_drawing_guard = 0
	__table_clear(__drawing_hosts)

	__core.state.pending_config_token = (__core.state.pending_config_token or 0) + 1
	__core.config._queued = false
	__core.window.dragging = false
	__core.window.block_drag = false

	local end_drag = __core.util.__end_drag
	if __type(end_drag) == "function" then
		__pcall(end_drag, true)
	end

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
	if bind_name and __svc.run ~= nil then
		__pcall(function()
			__svc.run:UnbindFromRenderStep(bind_name)
		end)
	end

	__core.state.ui_cursor_unlocked = false
	__core.state.ui_orbit_lock = false
	__core.state.thirdperson_active = false
	__core.state.get_shooter_mouse_locked = nil

	local reset_binds = __core.binds.__reset
	if __type(reset_binds) == "function" then
		__pcall(reset_binds)
	end

	for _, conn in __ipairs(__core.state.connections) do
		__pcall(__disconnect_conn, conn)
	end
	__table_clear(__core.state.connections)

	local clear_theme = __core.theme.__clear
	if __type(clear_theme) == "function" then
		__pcall(clear_theme)
	else
		__table_clear(__core.state.theme_bindings)
	end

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

__env.__get_genv = __get_genv
__env.__safe_parent = __safe_parent
__env.__gui_parent = __gui_parent
__env.__player_gui_parent = __player_gui_parent
__env.__parent_gui = __parent_gui
__env.__ensure_plugin_cap = __ensure_plugin_cap
__env.__promote_gui = __promote_gui
__env.__random_name = __random_name
__env.__registry = __registry
__env.__prune_registry = __prune_registry
__env.__adopt = __adopt
__env.__hide_drawing_host = __hide_drawing_host
__env.__guard_drawing = __guard_drawing
__env.__bind_game_cursor = __bind_game_cursor
__env.__set_cursor_active = __set_cursor_active
__env.__teardown = __teardown

__env.get_genv = __get_genv
__env.safe_parent = __safe_parent
__env.gui_parent = __gui_parent
__env.player_gui_parent = __player_gui_parent
__env.parent_gui = __parent_gui
__env.ensure_plugin_cap = __ensure_plugin_cap
__env.promote_gui = __promote_gui :: any
__env.random_name = __random_name
__env.registry = __registry
__env.prune_registry = __prune_registry :: any
__env.adopt = __adopt
__env.hide_drawing_host = __hide_drawing_host
__env.guard_drawing = __guard_drawing
__env.bind_game_cursor = __bind_game_cursor
__env.set_cursor_active = __set_cursor_active
__env.teardown = __teardown

__core.window.__bind_game_cursor = __bind_game_cursor
__core.window.bind_game_cursor = __bind_game_cursor

do
	__ensure_plugin_cap(false)
	local genv = __get_genv()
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
	__start_viewport_tracker()
end

return __env
