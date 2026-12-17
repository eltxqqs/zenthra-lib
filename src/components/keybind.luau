--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("../core/theme")
require("../core/config")
require("../core/binds")
require("./option_root")

type __keybind_config = __types.__keybind_config
type __bind_entry = __types.__bind_entry
type __controller = __types.__controller

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __v2 = __ctor.v2

local __stdlib = __rt.stdlib
local __table_insert = __stdlib.table.insert
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type

local __enum = __stdlib.enum
local __enum_align_center = __enum.TextXAlignment.Center
local __enum_input_keyboard = __enum.UserInputType.Keyboard
local __enum_key_escape = __enum.KeyCode.Escape
local __enum_key_backspace = __enum.KeyCode.Backspace
local __enum_key_unknown = __enum.KeyCode.Unknown

local function __keybind(__parent: Instance, __config: __keybind_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __binds = __core.binds
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Keybind"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default", "Key", "key")
	local __callback: (() -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __changed_cb: ((keycode: EnumItem?) -> ())? = __util.__pick(__cfg, "Changed", "changed")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __raw_key: any = __default_raw
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		__raw_key = __core.state.saved[__flag :: string]
	end
	local __current: EnumItem? = __util.__to_key_code(__raw_key)

	local __root: Frame = __core.components.__option_root(__parent, __core.layout.row, __order)

	__util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		Size = __u2(1, -70, 1, 0),
		Parent = __root,
	})

	local __chip: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(64, 20),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__util.__corner(6),
		__util.__stroke("border", 1, 0.25),
	})
	__util.__bind_theme(__chip, "BackgroundColor3", "surface_alt")

	local __chip_text: TextLabel = __util.__label({
		Text = __util.__key_name(__current),
		TextSize = 11,
		ColorKey = if __current ~= nil then "text" else "muted",
		TextXAlignment = __enum_align_center,
		Size = __u2_scl(1, 1),
		Parent = __chip,
	})

	local __listening: boolean = false
	local __controller: __controller = {
		Type = "Keybind",
		type = "Keybind",
		Value = __current,
		value = __current,
		Root = __root,
		root = __root,
	}

	local __entry: __bind_entry = {
		flag = __flag or "",
		label = __title_text,
		key = __current,
		Flag = __flag,
		Label = __title_text,
		Key = __current,
	}
	__table_insert(__zenthra.Binds, __entry)

	local __use_central: boolean = __binds.__register_trigger ~= nil
		and __binds.__update_trigger ~= nil
		and __binds.__begin_capture ~= nil
	local __trigger_handle: any = nil
	if __use_central and __callback ~= nil then
		__trigger_handle = (__binds.__register_trigger :: any)(__current, __callback)
	end

	local function __apply_value(
		__self: __controller,
		__raw_keycode: any,
		__skip_callback: boolean?,
		__initial: boolean?
	): ()
		local __keycode: EnumItem? = if __raw_keycode == nil then nil else __util.__to_key_code(__raw_keycode)
		__self.Value = __keycode
		__self.value = __keycode
		__chip_text.Text = __util.__key_name(__keycode)
		__chip_text.TextColor3 = if __keycode ~= nil then __theme.__get("text") else __theme.__get("muted")
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __keycode)
		end
		__entry.key = __keycode
		__entry.Key = __keycode
		if __trigger_handle ~= nil and __binds.__update_trigger ~= nil then
			__binds.__update_trigger(__trigger_handle, __keycode)
		end
		if __initial == true then
			if __keycode ~= nil then
				if __binds.__queue_changed ~= nil then
					__binds.__queue_changed()
				else
					__binds.__changed()
				end
			end
		else
			__binds.__changed()
		end
		if not __skip_callback and __changed_cb ~= nil then
			__task_spawn(__changed_cb, __keycode)
		end
	end

	local function __set_value(__self: __controller, __raw_keycode: any, __skip_callback: boolean?): ()
		__apply_value(__self, __raw_keycode, __skip_callback, false)
	end

	local function __get_value(__self: __controller): EnumItem?
		return __self.Value :: EnumItem?
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	local function __handle_capture(__input: InputObject): boolean
		if __input.UserInputType ~= __enum_input_keyboard then
			return false
		end
		local __kc = __input.KeyCode
		if __kc == __enum_key_unknown then
			return false
		end
		__listening = false
		__core.binds.binding = false
		if __kc == __enum_key_escape or __kc == __enum_key_backspace then
			__set_value(__controller, nil)
		else
			__set_value(__controller, __kc)
		end
		return true
	end

	__util.__connect(__chip.MouseButton1Click, function(): ()
		if __listening or __core.binds.binding then
			return
		end
		__listening = true
		__core.binds.binding = true
		__chip_text.Text = "..."
		__chip_text.TextColor3 = __theme.__get("accent")
		if __use_central and __binds.__begin_capture ~= nil then
			__binds.__begin_capture(__handle_capture)
		end
	end)

	if not __use_central then
		__util.__connect(__core.services.user_input.InputBegan, function(__input: InputObject, __processed: boolean): ()
			if __listening then
				__handle_capture(__input)
				return
			end
			if __processed or __core.binds.binding or __controller.Value == nil then
				return
			end
			if __input.KeyCode == __controller.Value and __callback ~= nil then
				__task_spawn(__callback)
			end
		end)
	end

	__util.__hover(__chip, function(): ()
		if not __listening then
			__util.__tween(__chip, { BackgroundTransparency = 0.15 }, 0.16)
		end
	end, function(): ()
		__util.__tween(__chip, { BackgroundTransparency = 0.4 }, 0.2)
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__apply_value(__controller, __current, true, true)

	return __controller
end

__core.components.__keybind = __keybind
__core.components.keybind = __keybind

return __keybind
