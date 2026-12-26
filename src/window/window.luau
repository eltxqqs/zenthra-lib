--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __window_config = __types.__window_config
type __window_api = __types.__window_api
type __tab_config = __types.__tab_config
type __tab_api = __types.__tab_api
type __module_api = __types.__module_api
type __controller = __types.__controller

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __GUI_CHARS: string = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
local __REST_SCALE: number = 0.94
local __KEYBIND_LIST_W: number = 194
local __MODULE_BASE_TRANSPARENCY: number = 0.15
local __SIDEBAR_BASE_TRANSPARENCY: number = 0.35

local __h: { [string]: any } = {}

function __h.pick(__cfg: { [string]: any }?, ...: string): any
	local __util: any = __core.util
	if __util and __rt.stdlib.type(__util.__pick) == "function" then
		return __util.__pick(__cfg, ...)
	end
	if __rt.stdlib.type(__cfg) ~= "table" then
		return nil
	end
	local __count: number = __rt.stdlib.select("#", ...)
	for __idx = 1, __count do
		local __key: string = __rt.stdlib.select(__idx, ...)
		local __val: any = (__cfg :: { [string]: any })[__key]
		if __val ~= nil then
			return __val
		end
	end
	return nil
end

function __h.theme_color(__key: string): Color3
	local __theme_mod: any = __core.theme
	if __theme_mod and __rt.stdlib.type(__theme_mod.__get) == "function" then
		local __c: any = __theme_mod.__get(__key)
		if __rt.stdlib.typeof(__c) == "Color3" then
			return __c
		end
	end
	local __palette: any = __core.theme.palette
	local __alias: string? = __core.theme.key_aliases[__key]
	local __resolved: any = __palette[__alias or __key]
	if __rt.stdlib.typeof(__resolved) == "Color3" then
		return __resolved
	end
	return __rt.ctor.c3_rgb(246, 246, 249)
end

function __h.bind_theme(__inst: Instance, __prop: string, __key: string): ()
	local __util: any = __core.util
	if __util and __rt.stdlib.type(__util.__bind_theme) == "function" then
		__util.__bind_theme(__inst, __prop, __key)
		return
	end
	local __theme_mod: any = __core.theme
	if __theme_mod and __rt.stdlib.type(__theme_mod.__bind) == "function" then
		__theme_mod.__bind(__inst, __prop, __key)
		return
	end
	if __theme_mod and __rt.stdlib.type(__theme_mod.bind) == "function" then
		__theme_mod.bind(__inst, __prop, __key)
	end
end

function __h.random_name(): string
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__random_name) == "function" then
		return __env.__random_name()
	end
	if __env and __rt.stdlib.type(__env.random_name) == "function" then
		return __env.random_name()
	end
	local __n: number = __rt.stdlib.math.random(9, 15)
	local __parts: { string } = __rt.stdlib.table.create(__n)
	local __len: number = #__GUI_CHARS
	for __idx = 1, __n do
		local __pick_i: number = __rt.stdlib.math.random(1, __len)
		__parts[__idx] = __rt.stdlib.string.sub(__GUI_CHARS, __pick_i, __pick_i)
	end
	return __rt.stdlib.table.concat(__parts)
end

function __h.adopt_gui(__gui: ScreenGui): ScreenGui
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__adopt) == "function" then
		return __env.__adopt(__gui)
	end
	if __env and __rt.stdlib.type(__env.adopt) == "function" then
		return __env.adopt(__gui)
	end
	if __env and __rt.stdlib.type(__env.__registry) == "function" then
		local __reg: { Instance } = __env.__registry()
		__rt.stdlib.table.insert(__reg, __gui)
	end
	return __gui
end

function __h.ensure_plugin_cap(__force_flip: boolean?): ()
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__ensure_plugin_cap) == "function" then
		__env.__ensure_plugin_cap(__force_flip)
	elseif __env and __rt.stdlib.type(__env.ensure_plugin_cap) == "function" then
		__env.ensure_plugin_cap(__force_flip)
	end
end

function __h.promote_gui(__gui: ScreenGui, __order: number): ()
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__promote_gui) == "function" then
		__env.__promote_gui(__gui, __order)
	elseif __env and __rt.stdlib.type(__env.promote_gui) == "function" then
		__env.promote_gui(__gui, __order)
	end
end

function __h.prune_registry(__gui: Instance?): ()
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__prune_registry) == "function" then
		__env.__prune_registry(__gui)
	elseif __env and __rt.stdlib.type(__env.prune_registry) == "function" then
		__env.prune_registry(__gui)
	end
end

function __h.get_notify_gui(): ScreenGui?
	return __core.notify.gui or __core.env.notify_gui
end

function __h.get_notify_scale(): UIScale?
	return __core.notify.scale
end

function __h.get_genv(): { [string]: any }?
	if __rt.exec.getgenv ~= nil then
		local __ok: boolean, __env: any = __rt.stdlib.pcall(__rt.exec.getgenv)
		if __ok and __rt.stdlib.type(__env) == "table" then
			return __env
		end
	end
	return nil
end

function __h.random_name(): string
	local __env: any = __core.env
	local __fn: any = __env and (__env.__random_name or __env.random_name) or nil
	if __rt.stdlib.type(__fn) == "function" then
		local __ok: boolean, __res: any = __rt.stdlib.pcall(__fn)
		if __ok and __rt.stdlib.type(__res) == "string" and __res ~= "" then
			return __res :: string
		end
	end
	return "F" .. __rt.stdlib.tostring(__rt.stdlib.math.random(100000, 999999))
end

function __h.run_cleanup_key(__key_name: string?): ()
	local __st = __rt.stdlib
	if __st.type(__key_name) ~= "string" or __key_name == "" then
		return
	end
	local __genv: { [string]: any }? = __h.get_genv()
	local __genv_fn: any = nil
	if __genv ~= nil then
		__genv_fn = __st.rawget(__genv, __key_name)
		if __genv_fn ~= nil then
			__st.rawset(__genv, __key_name, nil)
		end
		if __st.type(__genv_fn) == "function" then
			__st.pcall(__genv_fn)
		end
		return
	end
	local __g_table: any = _G
	local __g_fn: any = nil
	if __st.type(__g_table) == "table" then
		__g_fn = __st.rawget(__g_table, __key_name)
		if __g_fn ~= nil then
			__st.rawset(__g_table, __key_name, nil)
		end
	end
	if __st.type(__g_fn) == "function" then
		__st.pcall(__g_fn)
	end
end

function __h.call_media(__method_internal: string, __method_pascal: string, ...: any): ...any
	local __media: any = __core.media or __zenthra.Media
	if __rt.stdlib.type(__media) ~= "table" then
		return nil
	end
	local __fn: any = __media[__method_internal] or __media[__method_pascal]
	if __rt.stdlib.type(__fn) == "function" then
		return __fn(...)
	end
	return nil
end

function __h.bind_game_cursor(__screen: ScreenGui): ()
	local __env: any = __core.env
	if __env == nil then
		return
	end
	local __fn: any = __env.__bind_game_cursor or __env.bind_game_cursor or __env.BindGameCursor
	if __rt.stdlib.type(__fn) == "function" then
		__rt.stdlib.pcall(__fn, __screen)
	end
end

function __h.set_cursor_active(__active: boolean): ()
	local __env: any = __core.env
	if __env == nil then
		return
	end
	local __fn: any = __env.__set_cursor_active or __env.set_cursor_active
	if __rt.stdlib.type(__fn) == "function" then
		__rt.stdlib.pcall(__fn, __active)
	end
end

function __h.prune_theme_roots(__roots: { Instance }): ()
	local __st = __rt.stdlib
	local __theme_mod: any = __core.theme
	if __theme_mod and __st.type(__theme_mod.__prune_roots) == "function" then
		__st.pcall(__theme_mod.__prune_roots, __roots)
		return
	end
	local __bindings = __core.state.theme_bindings
	for __idx = #__bindings, 1, -1 do
		local __entry = __bindings[__idx]
		local __inst: any = __entry and __entry.instance
		if __st.typeof(__inst) ~= "Instance" then
			__st.table.remove(__bindings, __idx)
		else
			local __matched: boolean = false
			for _, __root_inst: Instance in __st.ipairs(__roots) do
				if __inst == __root_inst then
					__matched = true
					break
				end
				local __ok_d: boolean, __is_d: any = __st.pcall(__inst.IsDescendantOf, __inst, __root_inst)
				if __ok_d and __is_d == true then
					__matched = true
					break
				end
			end
			if __matched then
				__st.table.remove(__bindings, __idx)
			end
		end
	end
end

function __h.is_pointer_over(__holder: Frame, __pos: any): boolean
	if __holder.Parent == nil or not __holder.Visible or __pos == nil then
		return false
	end
	local __p: Vector2 = __holder.AbsolutePosition
	local __s: Vector2 = __holder.AbsoluteSize
	return __pos.X >= __p.X
		and __pos.X <= (__p.X + __s.X)
		and __pos.Y >= __p.Y
		and __pos.Y <= (__p.Y + __s.Y)
end

function __h.disconnect_list(__conns: { RBXScriptConnection }): ()
	for __idx = #__conns, 1, -1 do
		local __c: RBXScriptConnection = __conns[__idx]
		__rt.stdlib.pcall(__c.Disconnect, __c)
		__conns[__idx] = nil :: any
	end
end

function __h.load_window_config(__win: any, _opts: any?): any
	local __st = __rt.stdlib
	__win._ConfigLoading = true
	for __flag: string, __val: any in __st.pairs(__core.state.saved) do
		__zenthra.Flags[__flag] = __val
		local __ctrl: any = __zenthra.Options[__flag]
		if __ctrl ~= nil then
			local __set_fn: any = __ctrl.Set or __ctrl.set
			if __st.type(__set_fn) == "function" then
				__st.pcall(__set_fn, __ctrl, __val, false, true)
			end
			local __ctrl_type: any = __ctrl.Type or __ctrl.type
			if __ctrl_type == "Colorpicker" then
				local __rb_saved: any = __core.state.saved[__flag .. "__rainbow"]
				local __set_rb: any = __ctrl.SetRainbow or __ctrl.set_rainbow
				if __rb_saved ~= nil and __st.type(__set_rb) == "function" then
					__st.pcall(__set_rb, __ctrl, __rb_saved == true)
				end
			end
		end
	end
	if __st.type(__win.Tabs) == "table" then
		for _, __tab_entry: any in __st.ipairs(__win.Tabs) do
			local __mods: any = __tab_entry.Modules or __tab_entry.modules
			if __st.type(__mods) == "table" then
				for _, __mod: any in __st.ipairs(__mods) do
					local __mod_flag: any = __mod.Flag or __mod.flag
					local __set_en: any = __mod.SetEnabled or __mod.set_enabled
					if
						__st.type(__mod_flag) == "string"
						and __st.type(__set_en) == "function"
						and __core.state.saved[__mod_flag] ~= nil
					then
						__st.pcall(__set_en, __mod, __core.state.saved[__mod_flag] == true, false, true)
					end
				end
			end
		end
	end
	__win._ConfigLoading = false
	local __on_loaded: any = __win.OnConfigLoaded or __win.on_config_loaded
	if __st.type(__on_loaded) == "function" then
		__st.pcall(__on_loaded)
	end
	return __win
end

local function __open(__raw_config: __window_config?): __window_api
	local __ctor = __rt.ctor
	local __stdlib = __rt.stdlib
	local __svc = __rt.svc
	local __layout = __core.layout
	local __util: any = __core.util
	local __theme_mod: any = __core.theme
	local __config_mod: any = __core.config
	local __notify_mod: any = __core.notify
	local __binds_mod: any = __core.binds
	local __enum = __stdlib.enum

	__h.ensure_plugin_cap(false)

	local __cfg: { [string]: any } = if __stdlib.type(__raw_config) == "table" then (__raw_config :: any) else {}

	local __cfg_folder: any = __h.pick(__cfg, "ConfigFolder", "config_folder")
	local __cfg_name: any = __h.pick(__cfg, "ConfigName", "config_name")
	local __preloaded_autoload: string? = nil
	if __cfg_folder == false then
		if __config_mod ~= nil then
			__config_mod.enabled = false
		end
	else
		local __folder_str: string = if __stdlib.type(__cfg_folder) == "string" and __cfg_folder ~= ""
			then __cfg_folder
			else "Zenthra"
		local __name_str: string = if __stdlib.type(__cfg_name) == "string" and __cfg_name ~= ""
			then __cfg_name
			else "config"
		if __config_mod and __stdlib.type(__config_mod.__setup) == "function" then
			__config_mod.__setup(__folder_str, __name_str)
		end
		local __loaded: any = if __config_mod and __stdlib.type(__config_mod.__load) == "function"
			then __config_mod.__load()
			else {}
		__core.state.saved = if __stdlib.type(__loaded) == "table" then __loaded else {}
		if
			__config_mod
			and __stdlib.type(__config_mod.__get_autoload) == "function"
			and __stdlib.type(__config_mod.__read_profile_raw) == "function"
			and __stdlib.type(__config_mod.__decode_value) == "function"
		then
			local __auto_name: string = __config_mod.__get_autoload()
			if __auto_name ~= "" and __auto_name ~= "None" then
				local __raw_auto: { [string]: any }? = __config_mod.__read_profile_raw(__auto_name)
				if __raw_auto ~= nil then
					local __is_ign: any = __config_mod.__is_ignored_flag
					for __a_flag: string, __a_val: any in __stdlib.pairs(__raw_auto) do
						if
							__stdlib.type(__a_flag) == "string"
							and (not __is_ign or not __is_ign(__a_flag))
						then
							local __ok_dec: boolean, __dec_val: any = __stdlib.pcall(__config_mod.__decode_value, __a_val)
							if __ok_dec and __dec_val ~= nil then
								__core.state.saved[__a_flag] = __dec_val
							end
						end
					end
					__preloaded_autoload = __auto_name
				end
			end
		end
		for __flag: string, __val: any in __stdlib.pairs(__core.state.saved) do
			__zenthra.Flags[__flag] = __val
		end
		local __saved_notify_pos: any = __core.state.saved.zenthra_notify_position
		if
			__stdlib.type(__saved_notify_pos) == "string"
			and __notify_mod
			and __stdlib.type(__notify_mod.__set_position) == "function"
		then
			__notify_mod.__set_position(__saved_notify_pos)
		end
	end

	local __cfg_media_folder: any = __h.pick(__cfg, "MediaFolder", "media_folder")
	if __stdlib.type(__cfg_media_folder) == "string" and __cfg_media_folder ~= "" then
		__zenthra.MediaFolder = __cfg_media_folder
		__zenthra.media_folder = __cfg_media_folder
	end

	local __cfg_sheet_url: any = __h.pick(__cfg, "SheetApiUrl", "sheet_api_url")
	if __stdlib.type(__cfg_sheet_url) == "string" and __cfg_sheet_url ~= "" then
		__zenthra.SheetApiUrl = __cfg_sheet_url
		__zenthra.sheet_api_url = __cfg_sheet_url
	end

	local __win: any = {}
	local __tabs_list: { __tab_api } = {}
	__win.Tabs = __tabs_list
	__win.tabs = __tabs_list
	__win.ActiveTab = nil
	__win.active_tab = nil
	__win.Open = true
	__win.open = true

	local __raw_toggle_key: any = __h.pick(__cfg, "ToggleKey", "toggle_key", "Keybind", "keybind")
	local __resolved_toggle_key: EnumItem? = nil
	if __stdlib.typeof(__raw_toggle_key) == "EnumItem" then
		__resolved_toggle_key = __raw_toggle_key
	elseif __raw_toggle_key ~= nil and __stdlib.type(__util.__to_key_code) == "function" then
		__resolved_toggle_key = __util.__to_key_code(__raw_toggle_key)
	end
	local __tracked_toggle_key: EnumItem = __resolved_toggle_key or __enum.KeyCode.RightShift
	__win.ToggleKey = __tracked_toggle_key
	__win.toggle_key = __tracked_toggle_key
	__win.Keybind = __tracked_toggle_key
	__win.keybind = __tracked_toggle_key

	local __cfg_auto_save: boolean = __h.pick(__cfg, "AutoSave", "auto_save") ~= false
	__win.AutoSave = __cfg_auto_save
	__win.auto_save = __cfg_auto_save
	__win._ConfigLoading = false
	local __cfg_on_loaded: any = __h.pick(__cfg, "OnConfigLoaded", "on_config_loaded")
	local __initial_on_loaded: (() -> ())? = if __stdlib.type(__cfg_on_loaded) == "function"
		then __cfg_on_loaded
		else nil
	__win.OnConfigLoaded = __initial_on_loaded
	__win.on_config_loaded = __initial_on_loaded
	local __cfg_sec_prefix: any = __h.pick(__cfg, "SectionFlagPrefix", "section_flag_prefix")
	local __initial_sec_prefix: string? = if __stdlib.type(__cfg_sec_prefix) == "string" and __cfg_sec_prefix ~= ""
		then __cfg_sec_prefix
		else nil
	__win.SectionFlagPrefix = __initial_sec_prefix
	__win.section_flag_prefix = __initial_sec_prefix

	local function __sync_toggle_key(): EnumItem
		if __win.toggle_key ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.toggle_key
		elseif __win.ToggleKey ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.ToggleKey
		elseif __win.keybind ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.keybind
		elseif __win.Keybind ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.Keybind
		end
		__win.ToggleKey = __tracked_toggle_key
		__win.toggle_key = __tracked_toggle_key
		__win.Keybind = __tracked_toggle_key
		__win.keybind = __tracked_toggle_key
		return __tracked_toggle_key
	end

	local function __set_toggle_key(__kc: EnumItem?): ()
		if __kc == nil then
			return
		end
		__tracked_toggle_key = __kc
		__win.ToggleKey = __kc
		__win.toggle_key = __kc
		__win.Keybind = __kc
		__win.keybind = __kc
	end

	local __cfg_cleanup_key: any = __h.pick(__cfg, "CleanupKey", "cleanup_key")
	local __initial_cleanup_key: string? = if __stdlib.type(__cfg_cleanup_key) == "string" and __cfg_cleanup_key ~= ""
		then __cfg_cleanup_key
		else nil
	__win.CleanupKey = __initial_cleanup_key
	__win.cleanup_key = __initial_cleanup_key

	local __cfg_on_destroy: any = __h.pick(__cfg, "OnDestroy", "on_destroy")
	local __initial_on_destroy: (() -> ())? = if __stdlib.type(__cfg_on_destroy) == "function"
		then __cfg_on_destroy
		else nil
	__win.OnDestroy = __initial_on_destroy
	__win.on_destroy = __initial_on_destroy

	local function __resolve_on_destroy(): (() -> ())?
		local __picked_fn: any = nil
		if __win.on_destroy ~= __initial_on_destroy then
			__picked_fn = __win.on_destroy
		elseif __win.OnDestroy ~= __initial_on_destroy then
			__picked_fn = __win.OnDestroy
		else
			__picked_fn = __initial_on_destroy
		end
		return if __stdlib.type(__picked_fn) == "function" then __picked_fn else nil
	end

	local function __resolve_cleanup_key(): string?
		local __picked_key: any = nil
		if __win.cleanup_key ~= __initial_cleanup_key then
			__picked_key = __win.cleanup_key
		elseif __win.CleanupKey ~= __initial_cleanup_key then
			__picked_key = __win.CleanupKey
		else
			__picked_key = __initial_cleanup_key
		end
		return if __stdlib.type(__picked_key) == "string" and __picked_key ~= "" then __picked_key else nil
	end

	local __teardown_hooks: {
		stop_drag: (() -> ())?,
		destroy_pages: (() -> ())?,
	} = {
		stop_drag = nil,
		destroy_pages = nil,
	}

	local function __teardown_bridge(): ()
		if __teardown_hooks.stop_drag ~= nil then
			__stdlib.pcall(__teardown_hooks.stop_drag)
		end
		__h.set_cursor_active(false)
		if __stdlib.type(__win._mouse_conns) == "table" then
			__h.disconnect_list(__win._mouse_conns)
		end
		if __teardown_hooks.destroy_pages ~= nil then
			__stdlib.pcall(__teardown_hooks.destroy_pages)
		end
		local __fn: (() -> ())? = __resolve_on_destroy()
		local __key: string? = __resolve_cleanup_key()
		__win.OnDestroy = nil
		__win.on_destroy = nil
		__win.CleanupKey = nil
		__win.cleanup_key = nil
		if __fn ~= nil then
			__stdlib.pcall(__fn)
		end
		__h.run_cleanup_key(__key)
	end
	__core.state.on_destroy = __teardown_bridge

	local __genv_open: { [string]: any }? = __h.get_genv()
	local __env_teardown: any = (__core.env :: any).__teardown
	if __genv_open ~= nil and __stdlib.type(__env_teardown) == "function" then
		__stdlib.rawset(__genv_open, "__ZenthraTeardown", __env_teardown)
	end

	local __cfg_accent: any = __h.pick(__cfg, "Accent", "accent")
	if __stdlib.typeof(__cfg_accent) == "Color3" and __theme_mod and __stdlib.type(__theme_mod.__set_accent) == "function" then
		__theme_mod.__set_accent(__cfg_accent)
	end

	local __cfg_theme: any = __h.pick(__cfg, "Theme", "theme")
	if __stdlib.type(__cfg_theme) == "table" and __theme_mod and __stdlib.type(__theme_mod.__set) == "function" then
		__theme_mod.__set(__cfg_theme)
	end

	local __gui_order: number = __core.env.gui_display_order
	local __screen: ScreenGui = __h.adopt_gui(__util.__create("ScreenGui", {
		Name = __h.random_name(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		AutoLocalize = false,
		DisplayOrder = __gui_order,
		ZIndexBehavior = __enum.ZIndexBehavior.Sibling,
	}))
	__stdlib.pcall(function()
		(__screen :: any).Modal = false
	end)
	__h.promote_gui(__screen, __gui_order)

	__stdlib.pcall(function()
		local __order_conn: RBXScriptConnection = __screen:GetPropertyChangedSignal("DisplayOrder"):Connect(
			function()
				if __screen.DisplayOrder < __gui_order then
					__screen.DisplayOrder = __gui_order
				end
			end
		)
		__stdlib.table.insert(__core.state.connections, __order_conn)
	end)
	__win.Screen = __screen
	__win.screen = __screen
	if __h.pick(__cfg, "BindGameCursor", "bind_game_cursor") ~= false then
		__h.bind_game_cursor(__screen)
	end

	local __layer: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		Active = false,
		Parent = __screen,
	})

	local __scaler: UIScale = __util.__create("UIScale", { Scale = 1, Parent = __layer })
	__win.Scale = __scaler
	__win.scale = __scaler

	local __viewport_conn: RBXScriptConnection? = nil
	local __last_fit_scale: number = 0
	local function __fit_scale()
		if __win._destroying then
			return
		end
		local __cam: Camera? = __svc.workspace and __svc.workspace.CurrentCamera or nil
		local __viewport: Vector2
		if __cam ~= nil and __stdlib.typeof(__cam.ViewportSize) == "Vector2" then
			__viewport = __cam.ViewportSize
			__core.env.viewport = __viewport
		else
			local __env_vp: any = __core.env.viewport
			__viewport = if __stdlib.typeof(__env_vp) == "Vector2"
				then (__env_vp :: Vector2)
				else __ctor.v2(1280, 720)
		end
		local __margin: number = if __core.env.mobile then 30 else 90
		local __next_scale: number = __stdlib.math.clamp(
			__stdlib.math.min(
				__viewport.X / (__layout.width + __margin),
				__viewport.Y / (__layout.height + __margin)
			),
			0.4,
			1
		)
		if __stdlib.math.abs(__next_scale - __last_fit_scale) < 0.001 then
			return
		end
		__last_fit_scale = __next_scale
		__stdlib.pcall(function()
			__scaler.Scale = __next_scale
			local __n_scale: UIScale? = __h.get_notify_scale()
			if __n_scale ~= nil then
				__n_scale.Scale = __next_scale
			end
		end)
	end

	local function __bind_viewport_scale(): ()
		if __viewport_conn ~= nil then
			if __util and __stdlib.type(__util.__disconnect) == "function" then
				__stdlib.pcall(__util.__disconnect, __viewport_conn)
			else
				__stdlib.pcall(__viewport_conn.Disconnect, __viewport_conn)
			end
			__viewport_conn = nil
		end
		local __cam: Camera? = __svc.workspace and __svc.workspace.CurrentCamera or nil
		if __cam ~= nil then
			local __ok_sig: boolean, __vp_sig: any = __stdlib.pcall(function()
				return (__cam :: any):GetPropertyChangedSignal("ViewportSize")
			end)
			if __ok_sig and __vp_sig ~= nil then
				__viewport_conn = __util.__connect(__vp_sig, __fit_scale)
			end
		end
		__fit_scale()
	end
	__bind_viewport_scale()
	if __svc.workspace ~= nil then
		local __ok_ws: boolean, __cam_sig: any = __stdlib.pcall(function()
			return (__svc.workspace :: any):GetPropertyChangedSignal("CurrentCamera")
		end)
		if __ok_ws and __cam_sig ~= nil then
			__util.__connect(__cam_sig, __bind_viewport_scale)
		end
	end

	local __root_scale: UIScale = __util.__create("UIScale", { Scale = __REST_SCALE })
	local __holder: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_off(__layout.width, __layout.height),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = __layer,
	}, { __root_scale })
	__win.Holder = __holder
	__win.holder = __holder
	__win.RootScale = __root_scale
	__win.root_scale = __root_scale

	local __shadow: ImageLabel = __util.__create("ImageLabel", {
		Name = __h.random_name(),
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2(1, 97, 1, 111),
		BackgroundTransparency = 1,
		Image = __core.assets.textures.window_glow,
		ImageColor3 = __ctor.c3(0, 0, 0),
		ImageTransparency = 1,
		Parent = __holder,
	})

	local __root: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = __holder,
	}, { __util.__corner(13), __util.__stroke("border", 1.2, 0.35) })
	__h.bind_theme(__root, "BackgroundColor3", "background")
	__win.Root = __root
	__win.root = __root

	local __bg_canvas: CanvasGroup = __util.__create("CanvasGroup", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		GroupTransparency = 0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Active = false,
		Visible = false,
		ZIndex = 0,
		Parent = __root,
	}, { __util.__corner(13) })
	__win.BgCanvas = __bg_canvas
	__win.bg_canvas = __bg_canvas

	local __bg_video: VideoFrame = __util.__create("VideoFrame", {
		Name = "Video",
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_off(__layout.width, __layout.height),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Visible = false,
		Looped = true,
		Volume = 0,
		ZIndex = 1,
		Parent = __bg_canvas,
	})
	__win.BgVideo = __bg_video
	__win.bg_video = __bg_video

	local __wallpaper: ImageLabel = __util.__create("ImageLabel", {
		Name = "Image",
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_off(__layout.width, __layout.height),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Image = "",
		ImageTransparency = 1,
		ScaleType = __enum.ScaleType.Stretch,
		Visible = true,
		ZIndex = 2,
		Parent = __bg_canvas,
	})
	__win.Wallpaper = __wallpaper
	__win.wallpaper = __wallpaper

	local __fade_mask: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Visible = false,
		ZIndex = 50,
		Parent = __root,
	}, { __util.__corner(13) })
	__h.bind_theme(__fade_mask, "BackgroundColor3", "background")

	local __drag_shield: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = true,
		Visible = false,
		ZIndex = 60,
		Parent = __root,
	})

	local __top_glow: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2(1, 0, 0, 74),
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = __root,
	}, { __util.__corner(13), __util.__gradient(nil, __util.__fade(0, 0.45, 1, 1), 90) })
	__h.bind_theme(__top_glow, "BackgroundColor3", "accent")

	local __topbar: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2(1, 0, 0, __layout.topbar_h),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 4,
		Parent = __root,
	})

	local __title_group: Frame = __util.__create("Frame", {
		Position = __ctor.u2(0, 18, 0.5, 0),
		AnchorPoint = __ctor.v2(0, 0.5),
		Size = __ctor.u2_off(0, 18),
		AutomaticSize = __enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Parent = __topbar,
	}, {
		__util.__create("UIListLayout", {
			Padding = __ctor.u(0, 7),
			FillDirection = __enum.FillDirection.Horizontal,
			VerticalAlignment = __enum.VerticalAlignment.Center,
			SortOrder = __enum.SortOrder.LayoutOrder,
		}),
	})

	local __cfg_title: any = __h.pick(__cfg, "Title", "title", "Name", "name")
	local __title_text: string = if __stdlib.type(__cfg_title) == "string" and __cfg_title ~= ""
		then __cfg_title
		else "Zenthra"
	local __title_label: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 14,
		Weight = __layout.weight.Bold,
		AutomaticSize = __enum.AutomaticSize.X,
		Size = __ctor.u2_off(0, 16),
		LayoutOrder = 1,
		Parent = __title_group,
	})

	local __cfg_subtitle: any = __h.pick(__cfg, "Subtitle", "SubTitle", "subtitle", "sub_title")
	local __subtitle_label: TextLabel? = nil
	if __stdlib.type(__cfg_subtitle) == "string" and __cfg_subtitle ~= "" then
		__subtitle_label = __util.__label({
			Text = __cfg_subtitle,
			TextSize = 11,
			ColorKey = "muted",
			AutomaticSize = __enum.AutomaticSize.X,
			Size = __ctor.u2_off(0, 14),
			LayoutOrder = 2,
			Parent = __title_group,
		})
	end

	local function __top_button(__offset: number, __glyph_name: string, __color_key: string?): TextButton
		local __btn: TextButton = __util.__create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			AnchorPoint = __ctor.v2(1, 0.5),
			Position = __ctor.u2(1, -__offset, 0.5, 0),
			Size = __ctor.u2_off(26, 26),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = __topbar,
		}, { __util.__corner(7) })
		__h.bind_theme(__btn, "BackgroundColor3", "surface_alt")

		local __glyph: ImageLabel = __util.__image({
			Image = __glyph_name,
			Size = __ctor.u2_off(13, 13),
			AnchorPoint = __ctor.v2(0.5, 0.5),
			Position = __ctor.u2_scl(0.5, 0.5),
			ImageTransparency = 0.25,
			ColorKey = "sub_text",
			Parent = __btn,
		})

		local __hover_key: string = __color_key or "text"
		__util.__hover(__btn, function()
			if __core.window.dragging == true then
				return
			end
			__util.__tween(__btn, { BackgroundTransparency = 0.25 }, 0.16)
			__util.__tween(__glyph, { ImageColor3 = __h.theme_color(__hover_key), ImageTransparency = 0 }, 0.16)
		end, function()
			if __core.window.dragging == true then
				return
			end
			__util.__tween(__btn, { BackgroundTransparency = 1 }, 0.2)
			__util.__tween(__glyph, { ImageColor3 = __h.theme_color("sub_text"), ImageTransparency = 0.25 }, 0.2)
		end)

		return __btn
	end

	local __minimize_button: TextButton = __top_button(14, "minus", nil)

	local __search: Frame = __util.__create("Frame", {
		AnchorPoint = __ctor.v2(1, 0.5),
		Position = __ctor.u2(1, -48, 0.5, 0),
		Size = __ctor.u2_off(150, 27),
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = __topbar,
	}, { __util.__corner(7), __util.__stroke("border_soft", 1, 0.25) })
	__h.bind_theme(__search, "BackgroundColor3", "surface")

	__util.__image({
		Image = "search",
		Size = __ctor.u2_off(12, 12),
		AnchorPoint = __ctor.v2(0, 0.5),
		Position = __ctor.u2(0, 9, 0.5, 0),
		ImageTransparency = 0.2,
		ColorKey = "muted",
		Parent = __search,
	})

	local __search_box: TextBox = __util.__create("TextBox", {
		Text = "",
		PlaceholderText = "Search",
		ClearTextOnFocus = false,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		TextWrapped = false,
		TextTruncate = __enum.TextTruncate.AtEnd,
		FontFace = __util.__font(__layout.weight.Medium),
		TextSize = 11.5,
		TextXAlignment = __enum.TextXAlignment.Left,
		Position = __ctor.u2(0, 27, 0, 0),
		Size = __ctor.u2(1, -34, 1, 0),
		Parent = __search,
	})
	__h.bind_theme(__search_box, "TextColor3", "text")
	__h.bind_theme(__search_box, "PlaceholderColor3", "muted")
	__win.SearchBox = __search_box
	__win.search_box = __search_box

	local __top_divider: Frame = __util.__create("Frame", {
		Position = __ctor.u2(0, 0, 0, __layout.topbar_h),
		Size = __ctor.u2(1, 0, 0, 1),
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = __root,
	})
	__h.bind_theme(__top_divider, "BackgroundColor3", "border")

	local __body_fixed_h: number = __layout.height - (__layout.topbar_h + 1)
	local __sidebar_fade: NumberSequence = __ctor.number_sequence.new({
		__ctor.number_sequence_keypoint.new(0, 0.1),
		__ctor.number_sequence_keypoint.new(0.48, 0.4),
		__ctor.number_sequence_keypoint.new(0.94, 0.7),
		__ctor.number_sequence_keypoint.new(0.968, 1),
		__ctor.number_sequence_keypoint.new(1, 1),
	})
	local __sidebar: Frame = __util.__create("Frame", {
		Name = "Sidebar",
		Position = __ctor.u2(0, 0, 0, __layout.topbar_h + 1),
		Size = __ctor.u2_off(__layout.sidebar_w, __body_fixed_h),
		BackgroundTransparency = __SIDEBAR_BASE_TRANSPARENCY,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = __root,
	}, { __util.__gradient(nil, __sidebar_fade, 90) })
	__h.bind_theme(__sidebar, "BackgroundColor3", "surface")
	__win.Sidebar = __sidebar
	__win.sidebar = __sidebar

	local __side_divider: Frame = __util.__create("Frame", {
		AnchorPoint = __ctor.v2(1, 0),
		Position = __ctor.u2(1, 0, 0, 0),
		Size = __ctor.u2(0, 1, 1, 0),
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		Parent = __sidebar,
	})
	__h.bind_theme(__side_divider, "BackgroundColor3", "border")

	local __tab_scroll: ScrollingFrame = __util.__create("ScrollingFrame", {
		Position = __ctor.u2(0, 12, 0, 12),
		Size = __ctor.u2(1, -24, 1, -24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		AutomaticCanvasSize = __enum.AutomaticSize.Y,
		CanvasSize = __ctor.u2(0, 0, 0, 0),
		ScrollingDirection = __enum.ScrollingDirection.Y,
		Parent = __sidebar,
	})

	local __indicator: Frame = __util.__create("Frame", {
		Name = "Indicator",
		Size = __ctor.u2(1, -(__layout.tab_pad * 2), 0, __layout.tab_h),
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 1,
		Parent = __tab_scroll,
	}, { __util.__corner(7), __util.__gradient(nil, __util.__fade(0.1, 0.55, 1), 0) })
	__h.bind_theme(__indicator, "BackgroundColor3", "accent")
	__win.Indicator = __indicator
	__win.indicator = __indicator
	__win.TabIndicatorTween = nil
	__win.tab_indicator_tween = nil

	local __indicator_bar: Frame = __util.__create("Frame", {
		AnchorPoint = __ctor.v2(0, 0.5),
		Position = __ctor.u2(0, 0, 0.5, 0),
		Size = __ctor.u2_off(2, 16),
		BorderSizePixel = 0,
		Parent = __indicator,
	}, { __util.__corner(2) })
	__h.bind_theme(__indicator_bar, "BackgroundColor3", "accent")

	local __tab_holder: Frame = __util.__create("Frame", {
		Size = __ctor.u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = __tab_scroll,
	}, {
		__util.__list(__layout.tab_gap),
		__util.__padding(__layout.tab_pad, 0, __layout.tab_pad, __layout.tab_pad),
	})
	__win.TabHolder = __tab_holder
	__win.tab_holder = __tab_holder
	__win.TabScroll = __tab_scroll
	__win.tab_scroll = __tab_scroll

	local __content: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Position = __ctor.u2(0, __layout.sidebar_w + 1, 0, __layout.topbar_h + 1),
		Size = __ctor.u2_off(__layout.width - (__layout.sidebar_w + 1), __body_fixed_h),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 4,
		Parent = __root,
	})
	__win.Content = __content
	__win.content = __content

	local __anim: {
		vis_tw: Tween?,
		shadow_tw: Tween?,
		pos_tw: Tween?,
		size_tw: Tween?,
		glow_tw: Tween?,
		vis_token: number,
		min_token: number,
		rest_pos: UDim2,
	} = {
		vis_tw = nil,
		shadow_tw = nil,
		pos_tw = nil,
		size_tw = nil,
		glow_tw = nil,
		vis_token = 0,
		min_token = 0,
		rest_pos = __holder.Position,
	}

	local __drag: {
		active: boolean,
		moved: boolean,
		dirty: boolean,
		first_applied: boolean,
		start: Vector3?,
		start_pos: UDim2?,
		pending_pos: Vector3?,
		conns: { RBXScriptConnection },
	} = {
		active = false,
		moved = false,
		dirty = false,
		first_applied = false,
		start = nil,
		start_pos = nil,
		pending_pos = nil,
		conns = {},
	}

	local function __apply_drag_pos(__pos: Vector3): ()
		local __ds: Vector3? = __drag.start
		local __sp: UDim2? = __drag.start_pos
		if __ds == nil or __sp == nil then
			return
		end
		local __delta: Vector3 = __pos - __ds
		if __delta.Magnitude > 4 then
			__drag.moved = true
		end
		local __inv_scale: number = __stdlib.math.max(__scaler.Scale, 0.01)
		local __next_x: number = __stdlib.math.floor(__sp.X.Offset + (__delta.X / __inv_scale) + 0.5)
		local __next_y: number = __stdlib.math.floor(__sp.Y.Offset + (__delta.Y / __inv_scale) + 0.5)
		local __next_pos: UDim2 = __ctor.u2(__sp.X.Scale, __next_x, __sp.Y.Scale, __next_y)
		__anim.rest_pos = __next_pos
		__holder.Position = __next_pos
	end

	local function __stop_drag(__flush: boolean): ()
		if __flush and __drag.dirty and __drag.pending_pos ~= nil then
			__drag.dirty = false
			__apply_drag_pos(__drag.pending_pos)
		end
		local __was_active: boolean = __drag.active
		__drag.active = false
		__drag.dirty = false
		__drag.first_applied = false
		__drag.pending_pos = nil
		__h.disconnect_list(__drag.conns)
		__core.window.dragging = false
		__drag_shield.Visible = false
		if __was_active then
			__h.call_media("__notify_resume", "__notify_resume")
		end
	end
	__teardown_hooks.stop_drag = function()
		__stop_drag(false)
	end

	__util.__connect(__topbar.InputBegan, function(__input: InputObject)
		if __core.window.block_drag or __win._destroying then
			return
		end
		local __ut: EnumItem = __input.UserInputType
		if __ut ~= __enum.UserInputType.MouseButton1 and __ut ~= __enum.UserInputType.Touch then
			return
		end
		if __anim.pos_tw ~= nil then
			__stdlib.pcall(__anim.pos_tw.Cancel, __anim.pos_tw)
			__anim.pos_tw = nil
		end
		if __fade_mask.Visible and __win.Open then
			__fade_mask.Visible = false
		end
		__anim.vis_token += 1
		__h.disconnect_list(__drag.conns)
		__drag.active = true
		__drag.moved = false
		__drag.dirty = false
		__drag.first_applied = false
		__drag.pending_pos = nil
		__drag.start = __input.Position
		__drag.start_pos = __holder.Position
		__anim.rest_pos = __holder.Position
		__core.window.dragging = true
		__drag_shield.Visible = true

		__stdlib.table.insert(
			__drag.conns,
			__svc.user_input.InputChanged:Connect(function(__move_input: InputObject)
				if not __drag.active then
					return
				end
				local __mut: EnumItem = __move_input.UserInputType
				if __mut ~= __enum.UserInputType.MouseMovement and __mut ~= __enum.UserInputType.Touch then
					return
				end
				local __mpos: Vector3 = __move_input.Position
				if not __drag.first_applied then
					__drag.first_applied = true
					__apply_drag_pos(__mpos)
					return
				end
				__drag.pending_pos = __mpos
				__drag.dirty = true
			end)
		)

		__stdlib.table.insert(
			__drag.conns,
			__svc.user_input.InputEnded:Connect(function(__end_input: InputObject)
				local __eut: EnumItem = __end_input.UserInputType
				if __eut ~= __enum.UserInputType.MouseButton1 and __eut ~= __enum.UserInputType.Touch then
					return
				end
				if not __drag.active then
					return
				end
				if __drag.dirty and __drag.pending_pos ~= nil then
					__drag.dirty = false
					__apply_drag_pos(__drag.pending_pos)
				end
				local __was_click: boolean = not __drag.moved
				__stop_drag(false)
				if __was_click and __stdlib.type(__win.CompactPillActive) == "function" and __win.CompactPillActive() then
					__win:Toggle()
				end
			end)
		)

		__stdlib.table.insert(
			__drag.conns,
			__svc.run.RenderStepped:Connect(function()
				if not __drag.active or __win._destroying then
					__stop_drag(false)
					return
				end
				if __drag.dirty and __drag.pending_pos ~= nil then
					__drag.dirty = false
					__apply_drag_pos(__drag.pending_pos)
				end
			end)
		)

		__stdlib.pcall(function()
			local __focus_sig: any = __svc.user_input.WindowFocusReleased
			if __focus_sig ~= nil then
				__stdlib.table.insert(
					__drag.conns,
					__focus_sig:Connect(function()
						if __drag.active then
							__stop_drag(false)
						end
					end)
				)
			end
		end)
	end)

	local __page_mod: any = __core.page
	local __page_create = __page_mod.__create or __page_mod.create
	local __search_page: Frame, __search_scroller: ScrollingFrame, __search_left: Frame, __search_right: Frame =
		__page_create(nil)
	local _unused_search_scroller = __search_scroller

	local function __collect_owned_pages(): { Instance }
		local __pages: { Instance } = {}
		if __search_page ~= nil then
			__stdlib.table.insert(__pages, __search_page)
		end
		if __stdlib.type(__win.Tabs) == "table" then
			for _, __tab_entry: any in __stdlib.ipairs(__win.Tabs) do
				local __tp: Instance? = __tab_entry.Page or __tab_entry.page
				if __tp ~= nil then
					__stdlib.table.insert(__pages, __tp)
				end
			end
		end
		return __pages
	end
	__teardown_hooks.destroy_pages = function()
		for _, __pg: Instance in __stdlib.ipairs(__collect_owned_pages()) do
			__stdlib.pcall(__pg.Destroy, __pg)
		end
	end

	local __empty_label: TextLabel = __util.__label({
		Text = "No modules found",
		TextSize = 12,
		ColorKey = "muted",
		TextXAlignment = __enum.TextXAlignment.Center,
		Position = __ctor.u2_scl(0, 0.32),
		Size = __ctor.u2(1, 0, 0, 16),
		Visible = false,
		Parent = __search_page,
	})

	local __search_state: {
		active: boolean,
		token: number,
		last_at: number,
		last_query: string,
		latest_query: string,
	} = {
		active = false,
		token = 0,
		last_at = 0,
		last_query = "",
		latest_query = "",
	}

	local function __apply_search(__query: string): ()
		if __win._destroying then
			return
		end
		local __str = __stdlib.string
		local __active: boolean = __query ~= ""
		local __matches: number = 0
		__search_state.last_query = __query

		for _, __tab_entry: any in __stdlib.ipairs(__win.Tabs) do
			local __mods: any = __tab_entry.Modules or __tab_entry.modules
			if __stdlib.type(__mods) == "table" then
				for _, __mod: any in __stdlib.ipairs(__mods) do
					local __kw: string = __mod.Keyword or __mod.keyword or ""
					local __hit: boolean = __active and __str.find(__kw, __query, 1, true) ~= nil
					local __mod_frame: Frame = __mod.Frame or __mod.frame
					local __target: Instance = __mod.Column or __mod.column
					if __hit then
						__matches = __matches + 1
						__mod_frame.LayoutOrder = __matches
						__target = if (__matches % 2 == 1) then __search_left else __search_right
					else
						__mod_frame.LayoutOrder = __mod.LayoutOrder or __mod.layout_order or 0
					end
					if __mod_frame.Parent ~= __target then
						__mod_frame.Parent = __target
					end
				end
			end
		end

		__empty_label.Visible = __active and __matches == 0

		if __active == __search_state.active then
			return
		end
		__search_state.active = __active

		local __active_tab: any = __win.ActiveTab or __win.active_tab
		if __active then
			if __active_tab ~= nil then
				local __ap: Frame = __active_tab.Page or __active_tab.page
				__ap.Visible = false
				__ap.Parent = nil
			end
			__search_page.Parent = __content
			__search_page.Visible = true
			__search_page.Position = __ctor.u2_off(0, 6)
			__util.__tween(__search_page, { Position = __ctor.u2_off(0, 0) }, 0.18)
		else
			__search_page.Visible = false
			__search_page.Parent = nil
			if __active_tab ~= nil then
				local __ap: Frame = __active_tab.Page or __active_tab.page
				__ap.Parent = __content
				__ap.Visible = true
				__ap.Position = __ctor.u2_off(0, 0)
			end
		end
	end

	__util.__connect(__search_box:GetPropertyChangedSignal("Text"), function()
		local __str = __stdlib.string
		local __query: string = __str.gsub(__str.gsub(__str.lower(__search_box.Text), "^%s+", ""), "%s+$", "")
		__search_state.token += 1
		__search_state.latest_query = __query
		if __query == "" then
			__search_state.last_at = 0
			if __search_state.active or __search_state.last_query ~= "" then
				__apply_search("")
			end
			return
		end
		if __query == __search_state.last_query then
			return
		end
		local __now: number = __ctor.clock()
		if (__now - __search_state.last_at) >= 0.08 then
			__search_state.last_at = __now
			__apply_search(__query)
			return
		end
		local __tok: number = __search_state.token
		__stdlib.task.delay(0.08, function()
			if __search_state.token == __tok and not __win._destroying then
				__search_state.last_at = __ctor.clock()
				__apply_search(__search_state.latest_query)
			end
		end)
	end)

	local __minimized: boolean = false

	local function __hide_on_minimize_enabled(): boolean
		return __zenthra.Flags.zenthra_hide_minimized == true
	end

	local function __compact_enabled(): boolean
		return __zenthra.Flags.zenthra_compact_minimized == true
	end

	local function __compact_width(): number
		local __cur_scale: number = __scaler.Scale * (if __root_scale ~= nil then __root_scale.Scale else 1)
		local __text_w: number = __title_label.AbsoluteSize.X / __stdlib.math.max(__cur_scale, 0.01)
		return __stdlib.math.clamp(__stdlib.math.floor(__text_w + 40), 110, __layout.width)
	end

	local function __rest_size(): UDim2
		if not __minimized then
			return __ctor.u2_off(__layout.width, __layout.height)
		end
		local __w: number = if __compact_enabled() then __compact_width() else __layout.width
		return __ctor.u2_off(__w, __layout.topbar_h)
	end

	local function __glow_rest_size(): UDim2
		return __ctor.u2(1, 0, 0, if __minimized then __layout.topbar_h else 74)
	end

	local function __shadow_rest(): UDim2
		return __ctor.u2(1, 97, 1, 111)
	end

	local function __apply_compact_chrome(): ()
		local __compact: boolean = __minimized and __compact_enabled()
		__search.Visible = not __compact
		__minimize_button.Visible = not __compact
		if __subtitle_label ~= nil then
			__subtitle_label.Visible = not __compact
		end
		__title_group.AnchorPoint = if __compact then __ctor.v2(0.5, 0.5) else __ctor.v2(0, 0.5)
		__title_group.Position = if __compact then __ctor.u2_scl(0.5, 0.5) else __ctor.u2(0, 18, 0.5, 0)
	end

	local __mu: {
		bind: string,
		bound: boolean,
		syncing: boolean,
		rmb_drag: boolean,
		conns: { RBXScriptConnection },
		unlock_fp: boolean,
	} = {
		bind = __h.random_name(),
		bound = false,
		syncing = false,
		rmb_drag = false,
		conns = {},
		unlock_fp = __h.pick(__cfg, "UnlockFirstPerson", "unlock_first_person") == true,
	}
	__core.state.ui_mouse_bind = __mu.bind
	__win._mouse_conns = __mu.conns

	local function __is_first_person_camera(): boolean
		if __core.state.thirdperson_active == true then
			return false
		end
		local __lp = __svc.local_player
		if __lp ~= nil and __lp.CameraMode == __enum.CameraMode.LockFirstPerson then
			return true
		end
		local __cam: Camera? = __svc.workspace.CurrentCamera
		if __cam == nil then
			return false
		end
		return (__cam.CFrame.Position - __cam.Focus.Position).Magnitude < 1.25
	end

	local function __unbind_mouse_unlock(): ()
		__mu.rmb_drag = false
		__mu.syncing = false
		__h.disconnect_list(__mu.conns)
		if __mu.bound then
			__mu.bound = false
			__stdlib.pcall(function()
				__svc.run:UnbindFromRenderStep(__mu.bind)
			end)
		end
		local __uis = __svc.user_input
		if __uis ~= nil and __uis.MouseBehavior == __enum.MouseBehavior.LockCurrentPosition then
			__stdlib.pcall(function()
				__uis.MouseBehavior = __enum.MouseBehavior.Default
			end)
		end
		__core.state.ui_cursor_unlocked = false
		__core.state.ui_orbit_lock = false
	end

	local function __step_mouse_unlock()
		if __mu.syncing then
			return
		end
		if not (__win.Open == true and __holder.Parent ~= nil and __holder.Visible and not __minimized) then
			__unbind_mouse_unlock()
			return
		end
		local __uis = __svc.user_input
		local __rmb_pressed: boolean = __uis:IsMouseButtonPressed(__enum.UserInputType.MouseButton2)
		local __rmb_drag: boolean = __mu.rmb_drag and (not __binds_mod.binding) and __rmb_pressed
		if not __rmb_drag then
			__mu.rmb_drag = false
		end
		local __alt: boolean = __uis:IsKeyDown(__enum.KeyCode.LeftAlt)
			or __uis:IsKeyDown(__enum.KeyCode.RightAlt)

		local __shooter_locked: boolean? = nil
		local __lock_fn: (() -> boolean)? = __core.state.get_shooter_mouse_locked
		if __stdlib.type(__lock_fn) == "function" then
			local __ok_lock: boolean, __res_lock: any = __stdlib.pcall(__lock_fn)
			if __ok_lock and __res_lock ~= nil then
				__shooter_locked = __res_lock == true
			end
		end

		local __want_behavior: EnumItem
		local __want_icon: boolean = false
		if __shooter_locked ~= nil then
			if not __shooter_locked then
				__core.state.ui_cursor_unlocked = true
				__core.state.ui_orbit_lock = false
				__want_behavior = __enum.MouseBehavior.Default
				__want_icon = true
			else
				__core.state.ui_cursor_unlocked = __alt
				__core.state.ui_orbit_lock = false
				__want_behavior = if __alt then __enum.MouseBehavior.Default else __enum.MouseBehavior.LockCenter
				__want_icon = __alt
			end
		else
			local __fp: boolean = __is_first_person_camera()
			if __mu.unlock_fp then
				__core.state.ui_cursor_unlocked = not __rmb_drag
				__core.state.ui_orbit_lock = (not __fp) and __rmb_drag
				if __rmb_drag then
					__want_behavior = if __fp
						then __enum.MouseBehavior.LockCenter
						else __enum.MouseBehavior.LockCurrentPosition
					__want_icon = false
				else
					__want_behavior = __enum.MouseBehavior.Default
					__want_icon = true
				end
			else
				__core.state.ui_cursor_unlocked = (__fp and __alt) or (not __fp and not __rmb_drag)
				__core.state.ui_orbit_lock = (not __fp) and __rmb_drag
				if __fp then
					__want_behavior = if __alt then __enum.MouseBehavior.Default else __enum.MouseBehavior.LockCenter
					__want_icon = __alt
				elseif __rmb_drag then
					__want_behavior = __enum.MouseBehavior.LockCurrentPosition
					__want_icon = false
				else
					__want_behavior = __enum.MouseBehavior.Default
					__want_icon = true
				end
			end
		end

		__mu.syncing = true
		__stdlib.pcall(function()
			if __uis.MouseBehavior ~= __want_behavior then
				__uis.MouseBehavior = __want_behavior
			end
			if __want_icon and __uis.MouseIconEnabled == false then
				__uis.MouseIconEnabled = true
			end
		end)
		__mu.syncing = false
	end

	local function __sync_mouse_unlock(): ()
		local __want: boolean = __win.Open == true and __holder.Visible and not __minimized
		if __want then
			if __mu.bound then
				__step_mouse_unlock()
				return
			end
			__mu.bound = true
			__mu.rmb_drag = false
			local __uis = __svc.user_input
			if #__mu.conns == 0 and __uis ~= nil then
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis:GetPropertyChangedSignal("MouseBehavior"):Connect(__step_mouse_unlock)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis:GetPropertyChangedSignal("MouseIconEnabled"):Connect(__step_mouse_unlock)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis.InputBegan:Connect(function(__input: InputObject, __processed: boolean)
							if
								not __processed
								and __input.UserInputType == __enum.UserInputType.MouseButton2
								and not __h.is_pointer_over(__holder, __input.Position)
							then
								__mu.rmb_drag = true
							end
						end)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis.InputEnded:Connect(function(__input: InputObject)
							if __input.UserInputType == __enum.UserInputType.MouseButton2 then
								__mu.rmb_drag = false
							end
						end)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis.WindowFocusReleased:Connect(function()
							__mu.rmb_drag = false
						end)
					)
				end)
			end
			__stdlib.pcall(function()
				__svc.run:UnbindFromRenderStep(__mu.bind)
			end)
			__step_mouse_unlock()
			__svc.run:BindToRenderStep(
				__mu.bind,
				__enum.RenderPriority.Camera.Value + 2,
				__step_mouse_unlock
			)
		else
			__unbind_mouse_unlock()
		end
	end

	local function __cancel_anim_tweens(): ()
		if __anim.vis_tw ~= nil then
			__stdlib.pcall(__anim.vis_tw.Cancel, __anim.vis_tw)
			__anim.vis_tw = nil
		end
		if __anim.shadow_tw ~= nil then
			__stdlib.pcall(__anim.shadow_tw.Cancel, __anim.shadow_tw)
			__anim.shadow_tw = nil
		end
		if __anim.pos_tw ~= nil then
			__stdlib.pcall(__anim.pos_tw.Cancel, __anim.pos_tw)
			__anim.pos_tw = nil
		end
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end
		if __anim.glow_tw ~= nil then
			__stdlib.pcall(__anim.glow_tw.Cancel, __anim.glow_tw)
			__anim.glow_tw = nil
		end
	end

	local function __set_minimized(__state_val: boolean): ()
		__anim.min_token += 1
		local __tok: number = __anim.min_token
		__minimized = __state_val
		__apply_compact_chrome()
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end
		if __anim.glow_tw ~= nil then
			__stdlib.pcall(__anim.glow_tw.Cancel, __anim.glow_tw)
			__anim.glow_tw = nil
		end
		if __anim.shadow_tw ~= nil then
			__stdlib.pcall(__anim.shadow_tw.Cancel, __anim.shadow_tw)
			__anim.shadow_tw = nil
		end
		if not __state_val then
			__top_divider.Visible = true
			__sidebar.Visible = true
			__content.Visible = true
			__shadow.Visible = true
			__h.call_media("__set_internal_paused", "__set_internal_paused", false, __win)
		else
			__sidebar.Visible = false
			__content.Visible = false
			__top_divider.Visible = false
			__bg_video.Visible = false
			__h.call_media("__set_internal_paused", "__set_internal_paused", true, __win)
		end
		__anim.size_tw = __util.__tween(__holder, { Size = __rest_size() }, 0.34)
		__anim.glow_tw = __util.__tween(__top_glow, { Size = __glow_rest_size() }, 0.34)
		__anim.shadow_tw = __util.__tween(
			__shadow,
			{ ImageTransparency = if __state_val then 1 else 0.45 },
			if __state_val then 0.2 else 0.34
		)
		if __state_val then
			__stdlib.task.delay(0.22, function()
				if __anim.min_token == __tok and __minimized and not __win._destroying then
					__shadow.Visible = false
				end
			end)
		end
		__sync_mouse_unlock()
	end

	local function __compact_pill_active(_self: any?): boolean
		return __minimized and __compact_enabled()
	end

	local function __refresh_minimized(_self: any?): ()
		if not __minimized then
			return
		end
		__apply_compact_chrome()
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end
		if __anim.glow_tw ~= nil then
			__stdlib.pcall(__anim.glow_tw.Cancel, __anim.glow_tw)
			__anim.glow_tw = nil
		end
		__sidebar.Visible = false
		__content.Visible = false
		__top_divider.Visible = false
		__bg_video.Visible = false
		__h.call_media("__set_internal_paused", "__set_internal_paused", true, __win)
		__anim.size_tw = __util.__tween(__holder, { Size = __rest_size() }, 0.3)
		__anim.glow_tw = __util.__tween(__top_glow, { Size = __glow_rest_size() }, 0.3)
	end

	local function __set_visible(__first: any, __second: any?): ()
		if __win._destroying then
			return
		end
		local __next_state: boolean = if __first == __win then (__second == true) else (__first == true)
		__win.Open = __next_state
		__win.open = __next_state
		__anim.vis_token += 1
		local __tok: number = __anim.vis_token

		__cancel_anim_tweens()
		__h.set_cursor_active(__next_state)

		if __next_state then
			if __minimized then
				__anim.min_token += 1
				__minimized = false
				__apply_compact_chrome()
				__top_divider.Visible = true
				__sidebar.Visible = true
				__content.Visible = true
				__h.call_media("__set_internal_paused", "__set_internal_paused", false, __win)
			end
			__holder.Visible = true
			__shadow.Visible = true
			__holder.Size = __rest_size()
			__shadow.Size = __shadow_rest()
			__top_glow.Size = __glow_rest_size()
			__h.call_media("__set_paused", "SetPaused", false)

			local __rp: UDim2 = __anim.rest_pos
			__holder.Position = __ctor.u2(__rp.X.Scale, __rp.X.Offset, __rp.Y.Scale, __rp.Y.Offset + 10)
			__fade_mask.Visible = true
			__fade_mask.BackgroundTransparency = 0
			__shadow.ImageTransparency = 1
			__anim.pos_tw = __util.__tween(__holder, { Position = __rp }, 0.22)
			__anim.vis_tw = __util.__tween(__fade_mask, { BackgroundTransparency = 1 }, 0.22)
			__anim.shadow_tw = __util.__tween(__shadow, { ImageTransparency = 0.45 }, 0.26)
			__stdlib.task.delay(0.24, function()
				if __anim.vis_token == __tok and __win.Open and not __win._destroying then
					__fade_mask.Visible = false
					if not __drag.active then
						__holder.Position = __anim.rest_pos
					end
				end
			end)
		else
			__h.call_media("__set_paused", "SetPaused", true)
			if __drag.active then
				__stop_drag(false)
			end
			if not __fade_mask.Visible and __holder.Visible then
				__anim.rest_pos = __holder.Position
			end
			local __rp: UDim2 = __anim.rest_pos
			local __close_pos: UDim2 = __ctor.u2(__rp.X.Scale, __rp.X.Offset, __rp.Y.Scale, __rp.Y.Offset + 10)
			__fade_mask.Visible = true
			__fade_mask.BackgroundTransparency = 1
			__anim.pos_tw = __util.__tween(__holder, { Position = __close_pos }, 0.18, __layout.ease, __layout.ease_in)
			__anim.vis_tw = __util.__tween(
				__fade_mask,
				{ BackgroundTransparency = 0 },
				0.18,
				__layout.ease,
				__layout.ease_in
			)
			__anim.shadow_tw = __util.__tween(
				__shadow,
				{ ImageTransparency = 1 },
				0.18,
				__layout.ease,
				__layout.ease_in
			)
			__stdlib.task.delay(0.2, function()
				if __anim.vis_token == __tok and not __win.Open and not __win._destroying then
					__holder.Visible = false
					__shadow.Visible = false
					__fade_mask.Visible = false
					__holder.Position = __anim.rest_pos
					__sync_mouse_unlock()
				end
			end)
		end
		__sync_mouse_unlock()
	end

	local function __toggle(_self: any?): ()
		if __hide_on_minimize_enabled() then
			if __win.Open and __holder.Visible then
				__set_visible(__win, false)
			else
				__set_visible(__win, true)
			end
			return
		end

		if not __win.Open or not __holder.Visible then
			__set_visible(__win, true)
			return
		end

		__set_minimized(not __minimized)
	end

	local function __destroy(_self: any?): ()
		if __win._destroying then
			return
		end
		__win._destroying = true
		__win.Open = false
		__win.open = false
		__anim.vis_token += 1
		__anim.min_token += 1
		__search_state.token += 1
		__stop_drag(false)
		__h.set_cursor_active(false)
		__unbind_mouse_unlock()
		__core.state.ui_mouse_bind = nil

		__cancel_anim_tweens()
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end

		__stdlib.pcall(__h.call_media, "__stop", "Stop", __win)

		local __cleanup_fn: (() -> ())? = __resolve_on_destroy()
		local __active_cleanup_key: string? = __resolve_cleanup_key()
		__win.OnDestroy = nil
		__win.on_destroy = nil
		__win.CleanupKey = nil
		__win.cleanup_key = nil

		if
			__core.state.on_destroy == __initial_on_destroy
			or __core.state.on_destroy == __cleanup_fn
			or __core.state.on_destroy == __teardown_bridge
		then
			__core.state.on_destroy = nil
		end

		if __cleanup_fn ~= nil then
			__stdlib.pcall(__cleanup_fn)
		end
		__h.run_cleanup_key(__active_cleanup_key)

		if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
			__stdlib.pcall(__config_mod.__save)
		end

		for __idx: number, __entry: __window_api in __stdlib.ipairs(__zenthra.Windows) do
			if __entry == __win then
				__stdlib.table.remove(__zenthra.Windows, __idx)
				break
			end
		end

		local __owned_pages: { Instance } = __collect_owned_pages()
		local __prune_roots: { Instance } = { __screen }
		for _, __pg: Instance in __stdlib.ipairs(__owned_pages) do
			__stdlib.table.insert(__prune_roots, __pg)
		end

		local __no_windows_left: boolean = #__zenthra.Windows == 0
		local __n_gui: ScreenGui? = __h.get_notify_gui()
		if __no_windows_left then
			for _, __conn: RBXScriptConnection in __stdlib.ipairs(__core.state.connections) do
				__stdlib.pcall(function()
					__conn:Disconnect()
				end)
			end
			__stdlib.table.clear(__core.state.connections)
			__stdlib.table.clear(__zenthra.Options)
			__stdlib.table.clear(__core.state.theme_bindings)
			if __theme_mod and __stdlib.type(__theme_mod.__clear) == "function" then
				__stdlib.pcall(__theme_mod.__clear)
			else
				__h.prune_theme_roots(__prune_roots)
			end
			__stdlib.table.clear(__zenthra.Binds)
			__stdlib.table.clear(__core.binds.listeners)
			if __stdlib.type(__core.binds.bells) == "table" then
				__stdlib.table.clear(__core.binds.bells)
			end
			__core.binds.binding = false
			if __binds_mod and __stdlib.type(__binds_mod.__reset) == "function" then
				__stdlib.pcall(__binds_mod.__reset)
			end
			if __util and __stdlib.type(__util.__end_drag) == "function" then
				__stdlib.pcall(__util.__end_drag, true)
			end
			local __genv: { [string]: any }? = __h.get_genv()
			if __genv ~= nil then
				__stdlib.rawset(__genv, "__ZenthraTeardown", nil)
			end
		else
			__h.prune_theme_roots(__prune_roots)
		end

		__h.prune_registry(__screen)
		if __no_windows_left and __n_gui ~= nil then
			__h.prune_registry(__n_gui)
		end

		__fade_mask.Visible = true
		__fade_mask.BackgroundTransparency = 1
		__util.__tween(__fade_mask, { BackgroundTransparency = 0 }, 0.18)
		__util.__tween(__shadow, { ImageTransparency = 1 }, 0.18)
		__stdlib.task.delay(0.22, function()
			for _, __pg: Instance in __stdlib.ipairs(__owned_pages) do
				__stdlib.pcall(__pg.Destroy, __pg)
			end
			__stdlib.pcall(__screen.Destroy, __screen)
			if __no_windows_left and __n_gui ~= nil then
				__stdlib.pcall(__n_gui.Destroy, __n_gui)
				__core.notify.gui = nil
				__core.env.notify_gui = nil
			end
		end)
	end

	local function __tab(__first: any, __second: any?): __tab_api
		local __tab_cfg: __tab_config = if __first == __win
			then (if __stdlib.type(__second) == "table" then __second else {})
			else (if __stdlib.type(__first) == "table" then __first else {})
		__h.ensure_plugin_cap(false)
		local __tab_mod: any = __core.tab
		local __tab_create = __tab_mod.__create or __tab_mod.create
		return __tab_create(__win, __tab_cfg)
	end

	local function __notify(__first: any, ...: any): any
		if __first == __win then
			return __notify_mod.__push(...)
		end
		return __notify_mod.__push(__first, ...)
	end

	local function __load(_self: any?, __opts: any?): __window_api
		return __h.load_window_config(__win, __opts)
	end

	__win.CompactPillActive = __compact_pill_active
	__win.compact_pill_active = __compact_pill_active
	__win.RefreshMinimized = __refresh_minimized
	__win.refresh_minimized = __refresh_minimized
	__win.Toggle = __toggle
	__win.toggle = __toggle
	__win.SetVisible = __set_visible
	__win.set_visible = __set_visible
	__win.Destroy = __destroy
	__win.destroy = __destroy
	__win.Tab = __tab
	__win.tab = __tab
	__win.CreateTab = __tab
	__win.create_tab = __tab
	__win.Notify = __notify
	__win.notify = __notify
	__win.Load = __load
	__win.load = __load
	__win.LoadConfig = __load
	__win.load_config = __load

	__util.__connect(__minimize_button.MouseButton1Click, function()
		__toggle(__win)
	end)

	__util.__connect(__svc.user_input.InputBegan, function(__input: InputObject, __processed: boolean)
		if __processed or __binds_mod.binding then
			return
		end
		if __input.KeyCode == __sync_toggle_key() then
			__toggle(__win)
		end
	end)

	if __core.env.mobile then
		local __handle: TextButton = __util.__create("TextButton", {
			Name = "Handle",
			Text = "",
			AutoButtonColor = false,
			AnchorPoint = __ctor.v2(0, 0.5),
			Position = __ctor.u2(0, 16, 0.28, 0),
			Size = __ctor.u2_off(46, 46),
			BackgroundTransparency = 0.05,
			BorderSizePixel = 0,
			Parent = __screen,
		}, { __util.__corner(__ctor.u(1, 0)), __util.__stroke("border", 1, 0.3) })
		__h.bind_theme(__handle, "BackgroundColor3", "surface")

		local __cfg_icon: any = __h.pick(__cfg, "Icon", "icon")
		__util.__image({
			Image = if __stdlib.type(__cfg_icon) == "string" and __cfg_icon ~= "" then __cfg_icon else "sparkles",
			Size = __ctor.u2_off(20, 20),
			AnchorPoint = __ctor.v2(0.5, 0.5),
			Position = __ctor.u2_scl(0.5, 0.5),
			ColorKey = "accent",
			Parent = __handle,
		})

		local __handle_drag: boolean = false
		local __handle_origin: Vector3? = nil
		local __handle_start: UDim2? = nil
		local __handle_moved: boolean = false

		__util.__connect(__handle.InputBegan, function(__input: InputObject)
			if __input.UserInputType ~= __enum.UserInputType.Touch then
				return
			end
			__handle_drag = true
			__handle_moved = false
			__handle_origin = __input.Position
			__handle_start = __handle.Position
		end)

		__util.__connect(__svc.user_input.InputChanged, function(__input: InputObject)
			if not __handle_drag or __input.UserInputType ~= __enum.UserInputType.Touch then
				return
			end
			if __handle_origin == nil or __handle_start == nil then
				return
			end
			local __delta: Vector3 = __input.Position - __handle_origin
			if __delta.Magnitude > 6 then
				__handle_moved = true
			end
			__handle.Position = __ctor.u2(
				__handle_start.X.Scale,
				__handle_start.X.Offset + __delta.X,
				__handle_start.Y.Scale,
				__handle_start.Y.Offset + __delta.Y
			)
		end)

		__util.__connect(__svc.user_input.InputEnded, function(__input: InputObject)
			if not __handle_drag or __input.UserInputType ~= __enum.UserInputType.Touch then
				return
			end
			__handle_drag = false
			if not __handle_moved then
				__toggle(__win)
			end
		end)
	end

	local __keybind_list: CanvasGroup = __util.__create("CanvasGroup", {
		Name = "KeybindList",
		AnchorPoint = __ctor.v2(0, 0.5),
		Position = __ctor.u2(0, -__KEYBIND_LIST_W, 0.5, 0),
		Size = __ctor.u2(0, __KEYBIND_LIST_W, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 0.02,
		GroupTransparency = 1,
		BorderSizePixel = 0,
		Visible = false,
		Parent = __layer,
	}, {
		__util.__corner(10),
		__util.__stroke("border", 1, 0.32),
		__util.__padding(10, 11, 12, 12),
		__util.__list(5),
	})
	__h.bind_theme(__keybind_list, "BackgroundColor3", "surface")

	__util.__label({
		Text = "KEYBINDS",
		TextSize = 10,
		Weight = __layout.weight.Bold,
		ColorKey = "muted",
		Size = __ctor.u2(1, 0, 0, 12),
		LayoutOrder = 0,
		Parent = __keybind_list,
	})

	local __keybind_empty: TextLabel = __util.__label({
		Text = "Nothing bound yet",
		TextSize = 11,
		ColorKey = "muted",
		Size = __ctor.u2(1, 0, 0, 16),
		LayoutOrder = 1,
		Parent = __keybind_list,
	})

	local __keybind_rows: { Frame } = {}
	local __keybind_list_open: boolean = false

	local function __refresh_keybind_list(): ()
		for _, __row: Frame in __stdlib.ipairs(__keybind_rows) do
			__row:Destroy()
		end
		__stdlib.table.clear(__keybind_rows)

		local __count: number = 0
		for _, __entry: any in __stdlib.ipairs(__zenthra.Binds) do
			local __entry_key: EnumItem? = __entry.Key or __entry.key
			if __entry_key ~= nil then
				__count = __count + 1
				local __row: Frame = __util.__create("Frame", {
					Size = __ctor.u2(1, 0, 0, 18),
					BackgroundTransparency = 1,
					LayoutOrder = __count + 1,
					Parent = __keybind_list,
				}, { __util.__flex_row(6) })

				__util.__label({
					Text = __entry.Label or __entry.label or "",
					TextSize = 11.5,
					ColorKey = "sub_text",
					TextTruncate = __enum.TextTruncate.AtEnd,
					Size = __ctor.u2(0, 0, 1, 0),
					LayoutOrder = 1,
					Parent = __row,
				}, { __util.__grow() })

				local __chip: Frame = __util.__create("Frame", {
					Size = __ctor.u2_off(0, 16),
					AutomaticSize = __enum.AutomaticSize.X,
					BackgroundTransparency = 0.4,
					BorderSizePixel = 0,
					LayoutOrder = 2,
					Parent = __row,
				}, {
					__util.__corner(5),
					__util.__stroke("border", 1, 0.25),
					__util.__padding(0, 0, 6, 6),
				})
				__h.bind_theme(__chip, "BackgroundColor3", "surface_alt")

				__util.__label({
					Text = __util.__key_name(__entry_key),
					TextSize = 10,
					Weight = __layout.weight.SemiBold,
					TextXAlignment = __enum.TextXAlignment.Center,
					AutomaticSize = __enum.AutomaticSize.X,
					Size = __ctor.u2_off(0, 16),
					Parent = __chip,
				})

				__stdlib.table.insert(__keybind_rows, __row)
			end
		end

		__keybind_empty.Visible = __count == 0
	end

	local function __set_keybind_list_visible(__vis: boolean): ()
		__keybind_list_open = __vis
		if __vis then
			__refresh_keybind_list()
			__keybind_list.Visible = true
			__util.__tween(__keybind_list, { Position = __ctor.u2(0, 18, 0.5, 0), GroupTransparency = 0 }, 0.34)
		else
			__util.__tween(__keybind_list, {
				Position = __ctor.u2(0, -__KEYBIND_LIST_W, 0.5, 0),
				GroupTransparency = 1,
			}, 0.28, __layout.ease, __layout.ease_in)
			__stdlib.task.delay(0.3, function()
				if not __keybind_list_open then
					__keybind_list.Visible = false
				end
			end)
		end
	end

	if __binds_mod and __stdlib.type(__binds_mod.__on_changed) == "function" then
		__binds_mod.__on_changed(function()
			if __keybind_list_open then
				__refresh_keybind_list()
			end
		end)
	end

	if __h.pick(__cfg, "ConfigTab", "config_tab") ~= false then
		local __mount_cfg: any = __core.window.__mount_config_tab or __core.window.mount_config_tab
		if __stdlib.type(__mount_cfg) == "function" then
			__stdlib.pcall(__mount_cfg, __win, __preloaded_autoload)
		end
	end

	local __tab_mod_init: any = __core.tab
	local __tab_create_fn = __tab_mod_init.__create or __tab_mod_init.create
	local __gui_tab: __tab_api = __tab_create_fn(__win, {
		Title = "Gui",
		Icon = "settings",
		Internal = true,
		LayoutOrder = 9999,
	})
	__win.GuiTab = __gui_tab
	__win.gui_tab = __gui_tab

	local __interface: __module_api = __gui_tab:Module({
		Title = "Interface",
		Description = "Window behavior",
		Side = "Left",
		Toggleable = false,
	})

	__interface:Toggle({
		Title = "Hide on minimized",
		Flag = "zenthra_hide_minimized",
		Default = false,
		Keybind = false,
		Callback = function(__state_val: boolean)
			if __state_val and __minimized then
				__set_minimized(false)
			end
		end,
	})

	__interface:Toggle({
		Title = "Start minimized",
		Flag = "zenthra_start_minimized",
		Default = false,
		Keybind = false,
	})

	__interface:Toggle({
		Title = "Compact when minimized",
		Flag = "zenthra_compact_minimized",
		Default = false,
		Keybind = false,
		Callback = function()
			__refresh_minimized(__win)
		end,
	})

	__interface:Toggle({
		Title = "Keybind list",
		Flag = "zenthra_keybind_list",
		Default = false,
		Keybind = false,
		Callback = __set_keybind_list_visible,
	})

	local __toggle_key_ctrl: __controller = __interface:Keybind({
		Title = "Toggle key",
		Flag = "zenthra_toggle_key",
		Default = __win.ToggleKey,
		Changed = function(__kc: EnumItem?)
			__set_toggle_key(__kc)
		end,
	})
	if __toggle_key_ctrl.Value ~= nil then
		__set_toggle_key(__toggle_key_ctrl.Value)
	end

	__interface:Button({
		Title = "Unload UI",
		Callback = function()
			__destroy(__win)
		end,
	})

	local __notifications: __module_api = __gui_tab:Module({
		Title = "Notifications",
		Description = "Where toasts appear",
		Side = "Right",
		Toggleable = false,
	})

	local __current_notify_pos: string = if __notify_mod and __stdlib.type(__notify_mod.__get_position) == "function"
		then __notify_mod.__get_position()
		else __core.notify.position

	__notifications:Dropdown({
		Title = "Position",
		Flag = "zenthra_notify_position",
		Options = __zenthra.NotifyPositions,
		Default = __current_notify_pos,
		Callback = function(__val: any)
			if
				__stdlib.type(__val) == "string"
				and __notify_mod
				and __stdlib.type(__notify_mod.__set_position) == "function"
			then
				__notify_mod.__set_position(__val)
			end
		end,
	})

	__notifications:Button({
		Title = "Preview",
		Callback = function()
			__notify_mod.__push({
				Title = "Zenthra",
				Text = "Sample notification in the selected corner.",
				Type = "success",
			})
		end,
	})

	__notifications:Button({
		Title = "Preview (Content)",
		Callback = function()
			__notify_mod.__push({
				Title = "Zenthra",
				Content = "Same toast using Content instead of Text.",
				Type = "info",
			})
		end,
	})

	local __ok_extras: boolean = __stdlib.pcall(function()
		__win.ModuleTransparency = __stdlib.tonumber(__core.state.saved.gui_module_transparency) or 0
		__win.module_transparency = __win.ModuleTransparency

		local function __apply_module_transparency(__raw_val: any): ()
			local __val: number = __stdlib.math.clamp(__stdlib.tonumber(__raw_val) or 0, 0, 1)
			__win.ModuleTransparency = __val
			__win.module_transparency = __val
			local __transparency: number = __MODULE_BASE_TRANSPARENCY + (1 - __MODULE_BASE_TRANSPARENCY) * __val
			if __stdlib.type(__win.Tabs) == "table" then
				for _, __tab_entry: any in __stdlib.ipairs(__win.Tabs) do
					local __mods: any = __tab_entry.Modules or __tab_entry.modules
					if __stdlib.type(__mods) == "table" then
						for _, __mod: any in __stdlib.ipairs(__mods) do
							local __frame: Frame? = __mod.Frame or __mod.frame
							if __frame ~= nil and __frame.Parent ~= nil then
								__frame.BackgroundTransparency = __transparency
							end
						end
					end
				end
			end
			if __sidebar ~= nil then
				__sidebar.BackgroundTransparency = __SIDEBAR_BASE_TRANSPARENCY
					+ (1 - __SIDEBAR_BASE_TRANSPARENCY) * __val
			end
		end
		__win.ApplyModuleTransparency = __apply_module_transparency
		__win.apply_module_transparency = __apply_module_transparency

		local __theme_keys: { { title: string, flag: string, key: string } } = {
			{ title = "Main color", flag = "gui_theme_background", key = "background" },
			{ title = "Secondary", flag = "gui_theme_surface", key = "surface" },
			{ title = "Accent", flag = "gui_theme_accent", key = "accent" },
			{ title = "Stroke", flag = "gui_theme_border", key = "border" },
			{ title = "Text", flag = "gui_theme_text", key = "text" },
			{ title = "Subtext", flag = "gui_theme_subtext", key = "sub_text" },
		}

		local __appearance: __module_api = __gui_tab:Module({
			Title = "Appearance",
			Description = "Customize the menu colors",
			Side = "Right",
			Toggleable = false,
		})

		local __theme_pickers: { [string]: __controller } = {}
		for _, __entry in __stdlib.ipairs(__theme_keys) do
			__theme_pickers[__entry.key] = __appearance:Colorpicker({
				Title = __entry.title,
				Flag = __entry.flag,
				Default = __h.theme_color(__entry.key),
				Callback = function(__color: Color3)
					if __theme_mod and __stdlib.type(__theme_mod.__set) == "function" then
						__stdlib.pcall(__theme_mod.__set, { [__entry.key] = __color })
					end
				end,
			})
		end

		local __transparency_slider: __controller = __appearance:Slider({
			Title = "Module transparency",
			Flag = "gui_module_transparency",
			Min = 0,
			Max = 1,
			Decimals = 2,
			Default = 0,
			Callback = __apply_module_transparency,
		})

		__appearance:Button({
			Title = "Restore default theme",
			Callback = function()
				if __theme_mod and __stdlib.type(__theme_mod.__reset) == "function" then
					__stdlib.pcall(__theme_mod.__reset)
				end
				for _, __entry in __stdlib.ipairs(__theme_keys) do
					local __picker: __controller? = __theme_pickers[__entry.key]
					local __col: Color3 = __h.theme_color(__entry.key)
					if __picker ~= nil then
						local __picker_set = __picker.Set
						if __stdlib.type(__picker_set) == "function" and __picker_set ~= nil then
							__stdlib.pcall(__picker_set, __picker, __col, true)
						end
					end
				end
				if __transparency_slider ~= nil then
					local __slider_set = __transparency_slider.Set
					if __stdlib.type(__slider_set) == "function" and __slider_set ~= nil then
						__stdlib.pcall(__slider_set, __transparency_slider, 0)
					else
						__apply_module_transparency(0)
					end
				else
					__apply_module_transparency(0)
				end
			end,
		})

		__stdlib.task.defer(function()
			__apply_module_transparency(__zenthra.Flags.gui_module_transparency)
		end)

		local __media: any = __core.media or __zenthra.Media
		if __stdlib.type(__media) == "table" then
			local function __apply_background(__selected: any): ()
				__h.call_media("__apply", "Apply", __selected or __zenthra.Flags.gui_background_image, __win)
			end

			local __bg: __module_api = __gui_tab:Module({
				Title = "Background",
				Description = "Image, GIF or video via API",
				Side = "Left",
				Toggleable = false,
			})

			local __initial_list: { string } = __h.call_media("__list", "List") or { "None" }
			local __dropdown: __controller = __bg:Dropdown({
				Title = "Media",
				Flag = "gui_background_image",
				Options = __initial_list,
				Default = __zenthra.Flags.gui_background_image or "None",
				MaxVisible = 7,
				Callback = function(__val: any)
					if __stdlib.type(__val) == "table" then
						__val = __val[1]
					end
					__apply_background(__val)
				end,
			})

			__bg:Slider({
				Title = "Media Opacity",
				Flag = "gui_bg_image_opacity",
				Min = 0,
				Max = 1,
				Default = __stdlib.tonumber(__zenthra.Flags.gui_bg_image_opacity) or 0.45,
				Decimals = 2,
				Callback = function(__val: number)
					__h.call_media("__set_opacity", "SetOpacity", __val, __win)
				end,
			})

			__bg:Input({
				Title = "Media URL",
				Flag = "gui_bg_url",
				Placeholder = "https://... or rbxassetid://",
			})

			__bg:Input({
				Title = "Save as",
				Flag = "gui_bg_save_name",
				Placeholder = "Name for the file",
			})

			__bg:Button({
				Title = "Download and use",
				Callback = function()
					local __str = __stdlib.string
					local __url: any = __zenthra.Flags.gui_bg_url
					if __stdlib.type(__url) ~= "string" or __url == "" then
						__notify_mod.__push({
							Title = "Background",
							Content = "Paste a URL first",
							Type = "error",
							Duration = 3,
						})
						return
					end
					__url = __str.gsub(__str.gsub(__url, "^%s+", ""), "%s+$", "")
					if __str.match(__url, "^%d+$") ~= nil then
						__url = "rbxassetid://" .. __url
					end
					if __str.find(__url, "rbxassetid://", 1, true) ~= nil then
						__zenthra.Flags.gui_background_image = __url
						if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
							__stdlib.pcall(__config_mod.__save)
						end
						__apply_background(__url)
						if __dropdown ~= nil then
							local __set_val = __dropdown.Set
							if __stdlib.type(__set_val) == "function" and __set_val ~= nil then
								__stdlib.pcall(__set_val, __dropdown, __url, true)
							end
						end
						__notify_mod.__push({
							Title = "Background",
							Content = "Applied",
							Type = "success",
							Duration = 2,
						})
						return
					end
					__notify_mod.__push({
						Title = "Background",
						Content = "Converting via API...",
						Type = "info",
						Duration = 4,
					})
					__stdlib.task.spawn(function()
						local __ok_save: any, __result: any = __h.call_media(
							"__save",
							"Save",
							__url,
							__zenthra.Flags.gui_bg_save_name
						)
						if __win._destroying then
							return
						end
						if not __ok_save then
							__notify_mod.__push({
								Title = "Background",
								Content = __stdlib.tostring(__result),
								Type = "error",
								Duration = 5,
							})
							return
						end
						__zenthra.Flags.gui_background_image = __result
						if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
							__stdlib.pcall(__config_mod.__save)
						end
						__apply_background(__result)
						if __dropdown ~= nil then
							local __set_opts = __dropdown.SetOptions
							if __stdlib.type(__set_opts) == "function" and __set_opts ~= nil then
								__set_opts(__dropdown, __h.call_media("__list", "List") or { "None" })
								local __set_val = __dropdown.Set
								if __stdlib.type(__set_val) == "function" and __set_val ~= nil then
									__stdlib.pcall(__set_val, __dropdown, __result, true)
								end
							end
						end
						__notify_mod.__push({
							Title = "Background",
							Content = "Applied: " .. __stdlib.tostring(__result),
							Type = "success",
							Duration = 3,
						})
					end)
				end,
			})

			__bg:Button({
				Title = "Refresh list",
				Callback = function()
					if __dropdown ~= nil then
						local __set_opts = __dropdown.SetOptions
						if __stdlib.type(__set_opts) == "function" and __set_opts ~= nil then
							__set_opts(__dropdown, __h.call_media("__list", "List") or { "None" })
						end
					end
				end,
			})

			local __bg_delete_confirm: boolean = false
			__bg:Button({
				Title = "Delete Background",
				Callback = function()
					local __selected: any = __zenthra.Flags.gui_background_image
					if __stdlib.type(__selected) == "table" then
						__selected = __selected[1]
					end
					if __stdlib.type(__selected) ~= "string" or __selected == "None" or __selected == "" then
						__bg_delete_confirm = false
						__notify_mod.__push({
							Title = "Background",
							Content = "Select an image first",
							Type = "error",
							Duration = 3,
						})
						return
					end
					if not __bg_delete_confirm then
						__bg_delete_confirm = true
						__notify_mod.__push({
							Title = "Background",
							Content = "Are you sure? Click again to delete '" .. __stdlib.tostring(__selected) .. "'",
							Type = "warning",
							Duration = 5,
						})
						__stdlib.task.delay(5, function()
							__bg_delete_confirm = false
						end)
						return
					end
					__bg_delete_confirm = false
					local __ok_del: any, __result: any = __h.call_media("__delete", "Delete", __selected)
					if __ok_del then
						__zenthra.Flags.gui_background_image = "None"
						if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
							__stdlib.pcall(__config_mod.__save)
						end
						__h.call_media("__stop", "Stop", __win)
						if __dropdown ~= nil then
							local __set_opts = __dropdown.SetOptions
							if __stdlib.type(__set_opts) == "function" and __set_opts ~= nil then
								__set_opts(__dropdown, __h.call_media("__list", "List") or { "None" })
							end
							local __set_val = __dropdown.Set
							if __stdlib.type(__set_val) == "function" and __set_val ~= nil then
								__stdlib.pcall(__set_val, __dropdown, "None", true)
							end
						end
						__notify_mod.__push({
							Title = "Background",
							Content = "Deleted " .. __stdlib.tostring(__result),
							Type = "success",
							Duration = 3,
						})
					else
						__notify_mod.__push({
							Title = "Background",
							Content = __stdlib.tostring(__result),
							Type = "error",
							Duration = 4,
						})
					end
				end,
			})

			__stdlib.task.defer(function()
				if __win._destroying then
					return
				end
				__h.call_media(
					"__set_opacity",
					"SetOpacity",
					__stdlib.tonumber(__zenthra.Flags.gui_bg_image_opacity) or 0.45,
					__win
				)
				__apply_background(nil)
			end)
		end
	end)
	local _unused_extras_ok = __ok_extras

	local __start_hidden: boolean = __core.state.saved.zenthra_start_minimized == true
	__stdlib.task.defer(function()
		if __win._destroying then
			return
		end
		if __start_hidden then
			__win.Open = false
			__win.open = false
			__h.set_cursor_active(false)
			__h.call_media("__set_paused", "SetPaused", true)
			__holder.Visible = false
			__shadow.Visible = false
		else
			__set_visible(__win, true)
		end
	end)

	__stdlib.table.insert(__zenthra.Windows, __win)
	return __win
end

__core.window.__open = __open
__core.window.open = __open
__core.window.__bind_game_cursor = __h.bind_game_cursor
__core.window.bind_game_cursor = __h.bind_game_cursor
__core.window.BindGameCursor = __h.bind_game_cursor

return __core.window
