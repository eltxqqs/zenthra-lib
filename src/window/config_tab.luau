--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/config")
require("../core/notify")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __window_api = __types.__window_api
type __tab_api = __types.__tab_api
type __module_api = __types.__module_api
type __controller = __types.__controller

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __st = __rt.stdlib

local function __notify_user(__title: string, __text: string, __kind: string): ()
	local __notify_mod: any = __core.notify
	local __push: any = __notify_mod and (__notify_mod.__push or __notify_mod.push)
	if __st.type(__push) == "function" then
		__st.pcall(__push, {
			Title = __title,
			Text = __text,
			Type = __kind,
		})
	end
end

local function __selected_profile_name(): string
	local __cfg_mod: any = __core.config
	local __raw: any = __zenthra.Flags.cfg_selected_profile
	if __cfg_mod and __st.type(__cfg_mod.__sanitize_name) == "function" then
		return __cfg_mod.__sanitize_name(__raw)
	end
	if __st.type(__raw) == "table" then
		__raw = (__raw :: { any })[1]
	end
	return if __st.type(__raw) == "string" then (__raw :: string) else ""
end

local function __lists_equal(__a: { string }, __b: { string }): boolean
	local __na: number = #__a
	if __na ~= #__b then
		return false
	end
	for __i = 1, __na do
		if __a[__i] ~= __b[__i] then
			return false
		end
	end
	return true
end

local function __mount_config_tab(__win: __window_api, __preloaded_autoload: string?): __tab_api?
	local __tab_mod: any = __core.tab
	local __tab_create: any = __tab_mod and (__tab_mod.__create or __tab_mod.create)
	if __st.type(__tab_create) ~= "function" then
		return nil
	end

	local __cfg_mod: any = __core.config
	local __win_any: any = __win
	local __cfg_tab: __tab_api = __tab_create(__win, {
		Title = "Configs",
		Icon = "folder",
		Internal = true,
		LayoutOrder = 9998,
	})
	__win_any.ConfigTab = __cfg_tab
	__win_any.config_tab = __cfg_tab
	__win_any.ConfigsTab = __cfg_tab
	__win_any.configs_tab = __cfg_tab

	local __profiles_mod: __module_api = __cfg_tab:Module({
		Title = "Config Profiles",
		Description = "Save, load and manage local configs",
		Side = "Left",
		Toggleable = false,
	})

	local __share_mod: __module_api = __cfg_tab:Module({
		Title = "Share & Clipboard",
		Description = "Export or import configs to share with friends",
		Side = "Right",
		Toggleable = false,
	})

	__profiles_mod:Input({
		Title = "Config Name",
		Flag = "cfg_new_name",
		Default = "",
		Placeholder = "e.g. legit, tournament, main",
	})

	local __initial_profiles: { string } = if __cfg_mod and __st.type(__cfg_mod.__list_profiles) == "function"
		then __cfg_mod.__list_profiles()
		else { "None" }
	local __initial_selected: string = if __st.type(__preloaded_autoload) == "string" and __preloaded_autoload ~= ""
		then (__preloaded_autoload :: string)
		else "None"

	local __profile_dropdown: __controller = __profiles_mod:Dropdown({
		Title = "Saved Configs",
		Flag = "cfg_selected_profile",
		Options = __initial_profiles,
		Default = __initial_selected,
		MaxVisible = 8,
		Multi = false,
	})

	local function __current_autoload(): string
		if __cfg_mod and __st.type(__cfg_mod.__get_autoload) == "function" then
			return __cfg_mod.__get_autoload()
		end
		return "None"
	end

	local __initial_autoload_text: string = "Current: " .. __current_autoload()
	local __autoload_info: __controller = __profiles_mod:Paragraph({
		Title = "Auto-Load Profile",
		Text = __initial_autoload_text,
	})

	local __last_profiles: { string } = __initial_profiles
	local __last_autoload_text: string = __initial_autoload_text

	local function __refresh_ui(__select_name: string?): ()
		local __list: { string } = if __cfg_mod and __st.type(__cfg_mod.__list_profiles) == "function"
			then __cfg_mod.__list_profiles()
			else { "None" }
		local __opt_dd: any = __zenthra.Options.cfg_selected_profile
		if not __lists_equal(__list, __last_profiles) then
			__last_profiles = __list
			local __set_opts = __profile_dropdown.SetOptions or __profile_dropdown.set_options
			if __st.type(__set_opts) == "function" then
				__st.pcall(__set_opts, __profile_dropdown, __list)
			end
			if __opt_dd ~= nil and __opt_dd ~= __profile_dropdown then
				local __opt_set_opts = __opt_dd.SetOptions or __opt_dd.set_options
				if __st.type(__opt_set_opts) == "function" then
					__st.pcall(__opt_set_opts, __opt_dd, __list)
				end
			end
		end
		if __st.type(__select_name) == "string" and __select_name ~= "" then
			__zenthra.Flags.cfg_selected_profile = __select_name
			local __set_val = __profile_dropdown.Set or __profile_dropdown.set
			if __st.type(__set_val) == "function" then
				__st.pcall(__set_val, __profile_dropdown, __select_name, true)
			end
			if __opt_dd ~= nil and __opt_dd ~= __profile_dropdown then
				local __opt_set_val = __opt_dd.Set or __opt_dd.set
				if __st.type(__opt_set_val) == "function" then
					__st.pcall(__opt_set_val, __opt_dd, __select_name, true)
				end
			end
		end
		local __next_autoload_text: string = "Current: " .. __current_autoload()
		if __next_autoload_text ~= __last_autoload_text then
			__last_autoload_text = __next_autoload_text
			local __set_para = __autoload_info.Set or __autoload_info.set
			if __st.type(__set_para) == "function" then
				__st.pcall(__set_para, __autoload_info, __next_autoload_text)
			end
		end
	end

	local function __win_refresh(__first: any, __second: any?): ()
		local __target: any = if __first == __win then __second else __first
		__refresh_ui(if __st.type(__target) == "string" then (__target :: string) else nil)
	end
	__win_any.RefreshConfigs = __win_refresh
	__win_any.refresh_configs = __win_refresh

	local __tab_any: any = __cfg_tab
	__tab_any.OnSelect = function()
		__refresh_ui(nil)
	end
	__tab_any.on_select = __tab_any.OnSelect

	__profiles_mod:Button({
		Title = "Create / Save Config",
		Callback = function()
			local __ok: boolean, __res: any = __cfg_mod.__save_profile(__zenthra.Flags.cfg_new_name or "")
			if not __ok then
				__notify_user("Configs", __st.tostring(__res), "error")
				return
			end
			local __saved_name: string = __st.tostring(__res)
			__refresh_ui(__saved_name)
			__notify_user("Configs", "Saved config '" .. __saved_name .. "'.", "success")
		end,
	})

	__profiles_mod:Button({
		Title = "Load Selected Config",
		Callback = function()
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				__notify_user("Configs", "Select a saved config first.", "error")
				return
			end
			local __ok: boolean, __res: any = __cfg_mod.__load_profile(__selected)
			if not __ok then
				local __msg: string = __st.tostring(__res)
				__notify_user("Configs", __msg, "error")
				if __st.string.find(__msg, "not found", 1, true) ~= nil then
					__refresh_ui("None")
				end
				return
			end
			__notify_user("Configs", "Loaded '" .. __selected .. "' (" .. __st.tostring(__res) .. " settings).", "success")
		end,
	})

	__profiles_mod:Button({
		Title = "Overwrite Selected Config",
		Callback = function()
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				__notify_user("Configs", "Select a saved config to overwrite.", "error")
				return
			end
			local __ok: boolean, __res: any = __cfg_mod.__save_profile(__selected)
			if not __ok then
				__notify_user("Configs", "Failed to overwrite: " .. __st.tostring(__res), "error")
				return
			end
			__refresh_ui(__selected)
			__notify_user("Configs", "Updated config '" .. __selected .. "'.", "success")
		end,
	})

	local __pending_delete: string? = nil
	__profiles_mod:Button({
		Title = "Delete Selected Config",
		Callback = function()
			if __rt.exec.delfile == nil then
				__notify_user("Configs", "Executor does not support delfile.", "error")
				return
			end
			if not __core.config.enabled then
				__notify_user("Configs", "Config saving is disabled.", "error")
				return
			end
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				__pending_delete = nil
				__notify_user("Configs", "Select a saved config first.", "error")
				return
			end
			if __pending_delete ~= __selected then
				__pending_delete = __selected
				__notify_user("Configs", "Click again to delete '" .. __selected .. "'.", "warning")
				__st.task.delay(5, function()
					if __pending_delete == __selected then
						__pending_delete = nil
					end
				end)
				return
			end
			__pending_delete = nil
			local __ok: boolean, __res: any = __cfg_mod.__delete_profile(__selected)
			if not __ok then
				__notify_user("Configs", __st.tostring(__res), "error")
				return
			end
			__refresh_ui("None")
			__notify_user("Configs", "Deleted config '" .. __selected .. "'.", "info")
		end,
	})

	__profiles_mod:Button({
		Title = "Set Selected as Auto-Load",
		Callback = function()
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				local __ok: boolean, __res: any = __cfg_mod.__clear_autoload()
				if not __ok then
					__notify_user("Configs", __st.tostring(__res), "error")
					return
				end
				__refresh_ui(nil)
				__notify_user("Configs", "Cleared Auto-Load config.", "info")
				return
			end
			local __ok: boolean, __res: any = __cfg_mod.__set_autoload(__selected)
			if not __ok then
				__notify_user("Configs", __st.tostring(__res), "error")
				return
			end
			__refresh_ui(__selected)
			__notify_user("Configs", "Set '" .. __selected .. "' as Auto-Load.", "success")
		end,
	})

	__profiles_mod:Button({
		Title = "Refresh Config List",
		Callback = function()
			__refresh_ui(nil)
			__notify_user("Configs", "Config list refreshed.", "info")
		end,
	})

	__share_mod:Dropdown({
		Title = "Export Format",
		Flag = "cfg_export_format",
		Options = { "Share Code (ZENTHRA_CFG)", "Raw JSON" },
		Default = "Share Code (ZENTHRA_CFG)",
		MaxVisible = 2,
		Multi = false,
	})

	__share_mod:Button({
		Title = "Export Config to Clipboard",
		Callback = function()
			local __fmt: any = __zenthra.Flags.cfg_export_format
			local __ok: boolean, __res: any = __cfg_mod.__export_clipboard(
				if __st.type(__fmt) == "string" then (__fmt :: string) else "Share Code (ZENTHRA_CFG)"
			)
			if not __ok then
				__notify_user("Share Config", __st.tostring(__res), "error")
				return
			end
			__notify_user("Share Config", "Config copied to clipboard! Share it anywhere.", "success")
		end,
	})

	__share_mod:Paragraph({
		Title = "Import Shared Config",
		Text = "",
	})
	__share_mod:Divider()

	__share_mod:Input({
		Title = "Config Code / JSON",
		Flag = "cfg_import_code",
		Default = "",
		Placeholder = "Paste ZENTHRA_CFG:... or JSON here",
	})

	__share_mod:Button({
		Title = "Import from Code Box",
		Callback = function()
			local __ok: boolean, __res: any = __cfg_mod.__import_string(__zenthra.Flags.cfg_import_code or "")
			if not __ok then
				__notify_user("Import Config", __st.tostring(__res), "error")
				return
			end
			__notify_user("Import Config", "Imported and applied " .. __st.tostring(__res) .. " settings!", "success")
		end,
	})

	__share_mod:Button({
		Title = "Import from Clipboard",
		Callback = function()
			local __ok: boolean, __res: any = __cfg_mod.__import_clipboard(__zenthra.Flags.cfg_import_code)
			if not __ok then
				__notify_user("Import Config", __st.tostring(__res), "error")
				return
			end
			__notify_user(
				"Import Config",
				"Imported from clipboard (" .. __st.tostring(__res) .. " settings)!",
				"success"
			)
		end,
	})

	__st.task.defer(function()
		if __win_any._destroying then
			return
		end
		local __auto_name: string = __current_autoload()
		if __auto_name == "" or __auto_name == "None" then
			return
		end
		if __auto_name == __preloaded_autoload then
			__refresh_ui(__auto_name)
			if __cfg_mod and __st.type(__cfg_mod.__save) == "function" then
				__st.pcall(__cfg_mod.__save)
			end
			return
		end
		local __ok: boolean = __cfg_mod.__load_profile(__auto_name)
		if __ok then
			__refresh_ui(__auto_name)
		end
	end)

	return __cfg_tab
end

__core.window.__mount_config_tab = __mount_config_tab
__core.window.mount_config_tab = __mount_config_tab

return __mount_config_tab
