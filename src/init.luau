--!strict

local __types = require("./types/zenthra_types")

require("./core/runtime")
local __state: __types.__state_bundle = require("./core/state")
require("./core/env")
require("./core/icons")
require("./core/util")
require("./core/theme")
require("./core/config")
require("./core/notify")
require("./core/binds")

require("./components/option_root")
require("./components/toggle")
require("./components/slider")
require("./components/dropdown")
require("./components/keybind")
require("./components/input")
require("./components/button")
require("./components/colorpicker")
require("./components/display")

require("./layout/module_card")
require("./layout/page")
require("./layout/tab")
require("./media/media_manager")
require("./window/config_tab")
require("./window/window")

type __core_bus = __types.__core_bus
type __core_proxy = __types.__core_proxy
type __zenthra_api = __types.__zenthra_api
type __window_config = __types.__window_config
type __window_api = __types.__window_api
type __theme_overrides = __types.__theme_overrides

local __core: __core_bus = __state.core
local __core_proxy: __core_proxy = __state.core_proxy
local __zenthra: __zenthra_api = __state.zenthra

local function __api<R...>(__fn: (...any) -> R...): (...any) -> R...
	return function(__first: any, ...: any): R...
		if __first == __zenthra then
			return __fn(...)
		end
		return __fn(__first, ...)
	end
end

local __window_open = __api(function(__config: __window_config?): __window_api
	local __open_fn: any = __core.window.__open or __core.window.open
	return __open_fn(__config)
end)

local __notify_push = __api(function(__options: any, __text: string?): any
	local __push_fn: any = __core.notify.__push or __core.notify.push
	return __push_fn(__options, __text)
end)

local __theme_set = __api(function(__overrides: __theme_overrides?): ()
	local __set_fn: any = __core.theme.__set or __core.theme.set
	__set_fn(__overrides)
end)

local __theme_set_accent = __api(function(__color: Color3): ()
	local __accent_fn: any = __core.theme.__set_accent or __core.theme.set_accent
	__accent_fn(__color)
end)

local __theme_reset = __api(function(): ()
	local __reset_fn: any = __core.theme.__reset or __core.theme.reset
	__reset_fn()
end)

local __notify_set_position = __api(function(__name: string): boolean
	local __set_pos_fn: any = __core.notify.__set_position or __core.notify.set_position
	return __set_pos_fn(__name)
end)

local __notify_get_position = __api(function(): string
	local __get_pos_fn: any = __core.notify.__get_position or __core.notify.get_position
	return __get_pos_fn()
end)

local __binds_on_changed = __api(function(__listener: () -> ()): any
	local __on_changed_fn: any = __core.binds.__on_changed or __core.binds.on_changed
	return __on_changed_fn(__listener)
end)

local __config_save = __api(function(): ()
	local __save_fn: any = __core.config.__save or __core.config.save
	__save_fn()
end)

local __config_list = __api(function(): { string }
	local __list_fn: any = __core.config.__list_profiles or __core.config.list_profiles
	return __list_fn()
end)

local __config_save_profile = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__save_profile or __core.config.save_profile
	return __fn(__name)
end)

local __config_load_profile = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__load_profile or __core.config.load_profile
	return __fn(__name)
end)

local __config_delete_profile = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__delete_profile or __core.config.delete_profile
	return __fn(__name)
end)

local __config_get_autoload = __api(function(): string
	local __fn: any = __core.config.__get_autoload or __core.config.get_autoload
	return __fn()
end)

local __config_set_autoload = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__set_autoload or __core.config.set_autoload
	return __fn(__name)
end)

local __config_export = __api(function(__format: string?): (string?, string?)
	local __fn: any = __core.config.__export_string or __core.config.export_string
	return __fn(__format)
end)

local __config_import = __api(function(__raw: any): (boolean, any)
	local __fn: any = __core.config.__import_string or __core.config.import_string
	return __fn(__raw)
end)

local __config_apply = __api(function(__payload: any, __save_after: boolean?): (boolean, any)
	local __fn: any = __core.config.__apply_payload or __core.config.apply_payload
	return __fn(__payload, __save_after)
end)

local __flag_get = __api(function(__flag: string): any
	return __zenthra.Flags[__flag]
end)

local __init_self = __api(function(): __zenthra_api
	return __zenthra
end)

__zenthra.Core = __core_proxy
__zenthra.Window = __window_open
__zenthra.CreateWindow = __window_open
__zenthra.Notify = __notify_push
__zenthra.SetTheme = __theme_set
__zenthra.SetAccent = __theme_set_accent
__zenthra.ResetTheme = __theme_reset
__zenthra.SetNotifyPosition = __notify_set_position
__zenthra.GetNotifyPosition = __notify_get_position
__zenthra.OnBindsChanged = __binds_on_changed
__zenthra.SaveConfig = __config_save
__zenthra.ListConfigs = __config_list
__zenthra.SaveConfigProfile = __config_save_profile
__zenthra.LoadConfigProfile = __config_load_profile
__zenthra.DeleteConfigProfile = __config_delete_profile
__zenthra.GetAutoloadConfig = __config_get_autoload
__zenthra.SetAutoloadConfig = __config_set_autoload
__zenthra.ExportConfig = __config_export
__zenthra.ImportConfig = __config_import
__zenthra.ApplyConfig = __config_apply
__zenthra.GetFlag = __flag_get
__zenthra.Init = __init_self

__zenthra.core = __core_proxy
__zenthra.window = __window_open
__zenthra.create_window = __window_open
__zenthra.notify = __notify_push
__zenthra.set_theme = __theme_set
__zenthra.set_accent = __theme_set_accent
__zenthra.reset_theme = __theme_reset
__zenthra.set_notify_position = __notify_set_position
__zenthra.get_notify_position = __notify_get_position
__zenthra.on_binds_changed = __binds_on_changed
__zenthra.save_config = __config_save
__zenthra.list_configs = __config_list
__zenthra.save_config_profile = __config_save_profile
__zenthra.load_config_profile = __config_load_profile
__zenthra.delete_config_profile = __config_delete_profile
__zenthra.get_autoload_config = __config_get_autoload
__zenthra.set_autoload_config = __config_set_autoload
__zenthra.export_config = __config_export
__zenthra.import_config = __config_import
__zenthra.apply_config = __config_apply
__zenthra.get_flag = __flag_get
__zenthra.init = __init_self

return __zenthra
