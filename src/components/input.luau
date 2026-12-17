--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("../core/theme")
require("../core/config")
require("./option_root")

type __input_config = __types.__input_config
type __controller = __types.__controller

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

local __u2 = __rt.ctor.u2
local __stdlib = __rt.stdlib
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __enum_truncate_end = __stdlib.enum.TextTruncate.AtEnd
local __enum_align_left = __stdlib.enum.TextXAlignment.Left

local function __input(__parent: Instance, __config: __input_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string? = __util.__pick(__cfg, "Title", "title", "Name", "name")
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __placeholder: string = __util.__pick(__cfg, "Placeholder", "placeholder") or ""
	local __clear_on_enter: boolean = __util.__pick(__cfg, "ClearOnEnter", "clear_on_enter") == true
	local __callback: ((text: string) -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __value: string = if __default_raw ~= nil then __tostring(__default_raw) else ""
	if __has_flag and __type(__core.state.saved[__flag :: string]) == "string" then
		__value = __core.state.saved[__flag :: string] :: string
	end

	local __has_title: boolean = __title_text ~= nil and __title_text ~= ""
	local __field_h: number = __core.layout.field_h - 2
	local __total_h: number = if __has_title then (19 + __field_h) else __field_h

	local __root: Frame = __core.components.__option_root(__parent, __total_h, __order)

	if __has_title then
		__util.__label({
			Text = __title_text,
			TextSize = 12,
			ColorKey = "sub_text",
			Position = __u2(0, 0, 0, 0),
			Size = __u2(1, 0, 0, 14),
			Parent = __root,
		})
	end

	local __field: Frame = __util.__create("Frame", {
		Position = __u2(0, 0, 0, if __has_title then 19 else 0),
		Size = __u2(1, 0, 0, __field_h),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = __root,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(0, 0, 10, 10),
	})
	__util.__bind_theme(__field, "BackgroundColor3", "surface_alt")
	local __field_stroke: UIStroke? = __field:FindFirstChildOfClass("UIStroke")

	local __box: TextBox = __util.__create("TextBox", {
		Text = __value,
		PlaceholderText = __placeholder,
		ClearTextOnFocus = false,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		TextWrapped = false,
		TextTruncate = __enum_truncate_end,
		FontFace = __util.__font(__core.layout.weight.Medium),
		TextSize = 12,
		TextXAlignment = __enum_align_left,
		Size = __u2(1, 0, 1, 0),
		Parent = __field,
	})
	__util.__bind_theme(__box, "TextColor3", "text")
	__util.__bind_theme(__box, "PlaceholderColor3", "muted")

	local __controller: __controller = {
		Type = "Input",
		type = "Input",
		Value = __value,
		value = __value,
		Root = __root,
		root = __root,
	}

	local function __set_value(__self: __controller, __text: any, __skip_callback: boolean?): ()
		local __next_text: string = __tostring(__text or "")
		__self.Value = __next_text
		__self.value = __next_text
		__box.Text = __next_text
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __next_text)
		end
		if not __skip_callback and __callback ~= nil then
			__task_spawn(__callback, __next_text)
		end
	end

	local function __get_value(__self: __controller): string
		return __self.Value :: string
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	__util.__connect(__box.Focused, function(): ()
		if __field_stroke ~= nil then
			__util.__tween(__field_stroke, {
				Color = __theme.__get("accent"),
				Transparency = 0.35,
			}, 0.18)
		end
	end)

	__util.__connect(__box.FocusLost, function(__enter: boolean): ()
		if __field_stroke ~= nil then
			__util.__tween(__field_stroke, {
				Color = __theme.__get("border"),
				Transparency = 0.25,
			}, 0.2)
		end
		if __clear_on_enter and __enter then
			local __submitted: string = __box.Text
			__set_value(__controller, "", true)
			if __callback ~= nil then
				__task_spawn(__callback, __submitted)
			end
		else
			__set_value(__controller, __box.Text)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_value(__controller, __value, true)

	return __controller
end

__core.components.__input = __input
__core.components.input = __input

return __input
