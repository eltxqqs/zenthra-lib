--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/env")
require("../core/util")
require("../core/theme")
require("../core/config")
require("../core/binds")

type __dropdown_config = __types.__dropdown_config
type __controller = __types.__controller

type __dropdown_row = {
	frame: TextButton,
	text: TextLabel,
	tick: ImageLabel,
}

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __v2 = __ctor.v2

local __stdlib = __rt.stdlib
local __math_min = __stdlib.math.min
local __table_insert = __stdlib.table.insert
local __table_concat = __stdlib.table.concat
local __table_clone = __stdlib.table.clone
local __task_spawn = __stdlib.task.spawn
local __pairs = __stdlib.pairs
local __ipairs = __stdlib.ipairs
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __pcall = __stdlib.pcall

local __enum = __stdlib.enum
local __enum_auto_y = __enum.AutomaticSize.Y
local __enum_truncate_end = __enum.TextTruncate.AtEnd
local __enum_scroll_y = __enum.ScrollingDirection.Y
local __enum_input_mb1 = __enum.UserInputType.MouseButton1
local __enum_input_touch = __enum.UserInputType.Touch

local function __normalize_multi(__raw: any): { [string]: boolean }
	local __set: { [string]: boolean } = {}
	if __type(__raw) == "table" then
		local __tbl: { [any]: any } = __raw
		if #__tbl > 0 then
			for _, __item in __ipairs(__tbl) do
				__set[__item] = true
			end
		else
			for __item, __on in __pairs(__tbl) do
				if __on then
					__set[__item] = true
				end
			end
		end
	end
	return __set
end

local function __ensure_cap(): ()
	local __fn = __core.env.__ensure_plugin_cap
	if __fn ~= nil then
		__fn(false)
	end
end

local function __dropdown(__parent: Instance, __config: __dropdown_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __binds = __core.binds
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Dropdown"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __multi: boolean = __util.__pick(__cfg, "Multi", "multi") == true
	local __options: { string } = __util.__pick(__cfg, "Options", "options", "Values", "values") or {}
	local __max_visible: number = __util.__pick(__cfg, "MaxVisible", "max_visible") or 6
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __keybind_opt: any = __util.__pick(__cfg, "Keybind", "keybind")
	local __notify_opt: any = __util.__pick(__cfg, "Notify", "notify")
	local __callback: ((value: any) -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __on_resize: (() -> ())? = __util.__pick(__cfg, "OnResize", "on_resize")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __selection: any = if __multi then __normalize_multi(__default_raw) else __default_raw
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		local __saved_val: any = __core.state.saved[__flag :: string]
		__selection = if __multi then __normalize_multi(__saved_val) else __saved_val
	end

	local __root: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum_auto_y,
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	}, {
		__util.__list(5),
	})

	local __title_row: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 14),
		BackgroundTransparency = 1,
		Parent = __root,
	}, {
		__util.__flex_row(6),
	})

	__util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		TextTruncate = __enum_truncate_end,
		Size = __u2(0, 0, 1, 0),
		LayoutOrder = 1,
		Parent = __title_row,
	}, {
		__util.__grow(),
	})

	local __bell: any = nil
	if __notify_opt == true and __has_flag then
		__bell = __binds.__attach_bell({
			parent = __title_row,
			layout_order = 2,
			flag = __flag,
		})
	end

	local __box: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __core.layout.field_h),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(0, 0, 10, 10),
	})
	__util.__bind_theme(__box, "BackgroundColor3", "surface_alt")
	local __box_stroke: UIStroke? = __box:FindFirstChildOfClass("UIStroke")

	local __display: TextLabel = __util.__label({
		Text = "None",
		TextSize = 12,
		ColorKey = "text",
		TextTruncate = __enum_truncate_end,
		Size = __u2(1, -18, 1, 0),
		Parent = __box,
	})

	local __arrow: ImageLabel = __util.__image({
		Image = "chevronDown",
		Size = __u2_off(12, 12),
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		ColorKey = "muted",
		Parent = __box,
	})

	local __drawer: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = __root,
	})

	local __scroller: ScrollingFrame = __util.__create("ScrollingFrame", {
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0.4,
		AutomaticCanvasSize = __enum_auto_y,
		CanvasSize = __u2(),
		ScrollingDirection = __enum_scroll_y,
		Parent = __drawer,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(4, 4, 4, 4),
		__util.__list(2),
	})
	__util.__bind_theme(__scroller, "BackgroundColor3", "surface_alt")
	__util.__bind_theme(__scroller, "ScrollBarImageColor3", "muted")

	local __rows: { [any]: __dropdown_row } = {}
	local __open: boolean = false
	local __scroll_dragging: boolean = false

	local __controller: __controller = {
		Type = "Dropdown",
		type = "Dropdown",
		Value = __selection,
		value = __selection,
		Options = __options,
		options = __options,
		Root = __root,
		root = __root,
	}

	local function __is_picked(__item: any): boolean
		if __multi then
			local __map: any = __controller.Value
			return __type(__map) == "table" and __map[__item] == true
		end
		return __controller.Value == __item
	end

	local function __refresh_display(): ()
		__ensure_cap()
		local __opts: { string } = __controller.Options or {}
		if __multi then
			local __picked: { string } = {}
			local __map: any = __controller.Value
			for _, __item in __ipairs(__opts) do
				if __type(__map) == "table" and __map[__item] then
					__table_insert(__picked, __tostring(__item))
				end
			end
			__display.Text = if #__picked > 0 then __table_concat(__picked, ", ") else "None"
			__display.TextColor3 = if #__picked > 0 then __theme.__get("text") else __theme.__get("muted")
		else
			__display.Text = if __controller.Value ~= nil then __tostring(__controller.Value) else "None"
			__display.TextColor3 = if __controller.Value ~= nil then __theme.__get("text") else __theme.__get("muted")
		end

		local __text_col: Color3 = __theme.__get("text")
		local __sub_col: Color3 = __theme.__get("sub_text")
		for __item, __row in __pairs(__rows) do
			local __picked: boolean = __is_picked(__item)
			__util.__tween(__row.text, { TextColor3 = if __picked then __text_col else __sub_col }, 0.16)
			__util.__tween(__row.frame, { BackgroundTransparency = if __picked then 0.86 else 1 }, 0.16)
			__util.__tween(__row.tick, { ImageTransparency = if __picked then 0 else 1 }, 0.16)
		end
	end

	local function __drawer_height(): number
		local __opts: { string } = __controller.Options or {}
		local __count: number = __math_min(#__opts, __max_visible)
		if __count == 0 then
			return 30
		end
		return __count * __core.layout.option_h + (__count - 1) * 2 + 8
	end

	local function __set_open(__next_open: boolean): ()
		__ensure_cap()
		__open = __next_open == true
		__util.__tween(__drawer, { Size = __u2(1, 0, 0, if __open then __drawer_height() else 0) }, 0.28)
		__util.__tween(__arrow, { Rotation = if __open then 180 else 0 }, 0.28)
		if __box_stroke ~= nil then
			__util.__tween(__box_stroke, {
				Color = if __open then __theme.__get("accent") else __theme.__get("border"),
				Transparency = if __open then 0.4 else 0.25,
			}, 0.22)
		end
		if __on_resize ~= nil then
			__pcall(__on_resize)
		end
	end

	local __set_value: (__self: __controller, __value: any, __skip_callback: boolean?) -> ()

	local function __choose(__item: any): ()
		if __multi then
			local __current = __controller.Value
			local __next_set: { [string]: boolean } = if __type(__current) == "table"
				then __table_clone(__current)
				else {}
			if __next_set[__item] then
				__next_set[__item] = nil
			else
				__next_set[__item] = true
			end
			__set_value(__controller, __next_set)
		else
			__set_value(__controller, __item)
			__set_open(false)
		end
	end

	__set_value = function(__self: __controller, __value: any, __skip_callback: boolean?): ()
		__ensure_cap()
		local __resolved: any = if __multi then __normalize_multi(__value) else __value
		__self.Value = __resolved
		__self.value = __resolved
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __resolved)
		end
		__refresh_display()
		if not __skip_callback then
			if __callback ~= nil then
				__task_spawn(__callback, __resolved)
			end
			if __bell ~= nil then
				local __announce = __bell.announce or __bell.Announce
				if __announce ~= nil then
					__announce(__title_text, __display.Text)
				end
			end
		end
	end

	local function __get_value(__self: __controller): any
		return __self.Value
	end

	local function __set_options(__self: __controller, __new_options: { string }): ()
		__ensure_cap()
		local __opts: { string } = __new_options or {}
		__self.Options = __opts
		__self.options = __opts

		for _, __row in __pairs(__rows) do
			if __row ~= nil and __row.frame ~= nil then
				__pcall(function(): ()
					__row.frame:Destroy()
				end)
			end
		end
		__rows = {}

		for __index, __item in __ipairs(__opts) do
			local __row_btn: TextButton = __util.__create("TextButton", {
				Text = "",
				AutoButtonColor = false,
				Size = __u2(1, 0, 0, __core.layout.option_h),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = __index,
				Parent = __scroller,
			}, {
				__util.__corner(5),
				__util.__padding(0, 0, 8, 8),
				__util.__flex_row(6),
			})
			__util.__bind_theme(__row_btn, "BackgroundColor3", "accent")

			local __text: TextLabel = __util.__label({
				Text = __tostring(__item),
				TextSize = 11.5,
				ColorKey = "sub_text",
				TextTruncate = __enum_truncate_end,
				Size = __u2(0, 0, 1, 0),
				LayoutOrder = 1,
				Parent = __row_btn,
			}, {
				__util.__grow(),
			})

			if __keybind_opt == true and __has_flag then
				__binds.__attach_keybind({
					parent = __row_btn,
					host = __row_btn,
					layout_order = 2,
					flag = (__flag :: string) .. "__" .. __tostring(__item),
					label = __title_text .. ": " .. __tostring(__item),
					max_width = 50,
					on_press = function(): ()
						__choose(__item)
					end,
				})
			end

			local __check_icon: ImageLabel = __util.__image({
				Image = "check",
				Size = __u2_off(11, 11),
				ImageTransparency = 1,
				ColorKey = "accent",
				LayoutOrder = 3,
				Parent = __row_btn,
			})

			__rows[__item] = {
				frame = __row_btn,
				text = __text,
				tick = __check_icon,
			}

			__util.__connect(__row_btn.MouseButton1Click, function(): ()
				__choose(__item)
			end)

			__util.__hover(__row_btn, function(): ()
				if not __is_picked(__item) then
					__util.__tween(__row_btn, { BackgroundTransparency = 0.93 }, 0.14)
				end
			end, function(): ()
				if not __is_picked(__item) then
					__util.__tween(__row_btn, { BackgroundTransparency = 1 }, 0.18)
				end
			end)
		end

		if __multi then
			local __filtered: { [string]: boolean } = {}
			if __type(__self.Value) == "table" then
				for __item, __on in __pairs(__self.Value) do
					if __on and __rows[__item] ~= nil then
						__filtered[__item] = true
					end
				end
			end
			__self.Value = __filtered
			__self.value = __filtered
		elseif __self.Value ~= nil and __rows[__self.Value] == nil then
			__self.Value = nil
			__self.value = nil
		end

		__refresh_display()
		if __open then
			__set_open(true)
		end
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value
	__controller.SetOptions = __set_options
	__controller.set_options = __set_options

	__util.__connect(__scroller.InputBegan, function(__input: InputObject): ()
		local __kind = __input.UserInputType
		if __kind ~= __enum_input_mb1 and __kind ~= __enum_input_touch then
			return
		end
		__scroll_dragging = true
		__core.window.block_drag = true
	end)

	__util.__connect(__core.services.user_input.InputEnded, function(__input: InputObject): ()
		if not __scroll_dragging then
			return
		end
		local __kind = __input.UserInputType
		if __kind ~= __enum_input_mb1 and __kind ~= __enum_input_touch then
			return
		end
		__scroll_dragging = false
		__core.window.block_drag = false
	end)

	__util.__connect(__box.MouseButton1Click, function(): ()
		__set_open(not __open)
	end)

	__util.__hover(__box, function(): ()
		if not __open and __box_stroke ~= nil then
			__util.__tween(__box_stroke, { Transparency = 0.05 }, 0.16)
		end
	end, function(): ()
		if not __open and __box_stroke ~= nil then
			__util.__tween(__box_stroke, { Transparency = 0.25 }, 0.2)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_options(__controller, __options)
	__set_value(__controller, __controller.Value, true)
	if __callback ~= nil then
		__task_spawn(__callback, __controller.Value)
	end

	return __controller
end

__core.components.__dropdown = __dropdown
__core.components.dropdown = __dropdown

return __dropdown
