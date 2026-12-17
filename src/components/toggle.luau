--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("../core/theme")
require("../core/config")
require("../core/binds")
require("./option_root")

type __toggle_config = __types.__toggle_config
type __controller = __types.__controller

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __v2 = __ctor.v2

local __stdlib = __rt.stdlib
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __enum_truncate_end = __stdlib.enum.TextTruncate.AtEnd

local function __pill_corner(): UICorner
	return __core.util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	})
end

local function __toggle(__parent: Instance, __config: __toggle_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __binds = __core.binds
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Toggle"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __keybind_opt: any = __util.__pick(__cfg, "Keybind", "keybind")
	local __notify_opt: any = __util.__pick(__cfg, "Notify", "notify")
	local __callback: ((value: boolean) -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __state_val: boolean = __default_raw == true
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		__state_val = __core.state.saved[__flag :: string] == true
	end

	local __root: Frame = __core.components.__option_root(__parent, __core.layout.row, __order)

	local __button: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = __u2_scl(1, 1),
		Parent = __root,
	}, {
		__util.__flex_row(7),
	})

	local __title: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		TextTruncate = __enum_truncate_end,
		Size = __u2(0, 0, 1, 0),
		LayoutOrder = 1,
		Parent = __button,
	}, {
		__util.__grow(),
	})

	local __controller: __controller = {
		Type = "Toggle",
		type = "Toggle",
		Value = __state_val,
		value = __state_val,
		Root = __root,
		root = __root,
	}

	if __keybind_opt ~= false and __has_flag then
		__binds.__attach_keybind({
			parent = __button,
			host = __button,
			layout_order = 2,
			flag = __flag,
			label = __title_text,
			max_width = 54,
			on_press = function(): ()
				local __set_fn = __controller.Set
				if __set_fn ~= nil then
					__set_fn(__controller, not (__controller.Value == true))
				end
			end,
		})
	end

	local __bell: any = nil
	if __notify_opt == true and __has_flag then
		__bell = __binds.__attach_bell({
			parent = __button,
			layout_order = 3,
			flag = __flag,
		})
	end

	local __switch: Frame = __util.__create("Frame", {
		Size = __u2_off(30, 16),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		LayoutOrder = 4,
		Parent = __button,
	}, {
		__pill_corner(),
		__util.__stroke("border", 1, 0.2),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__switch, "BackgroundColor3", function(): Color3
			return if __controller.Value == true then __theme.__get("accent") else __theme.__get("surface_alt")
		end)
	else
		__util.__bind_theme(__switch, "BackgroundColor3", "surface_alt")
	end

	local __knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 0.5),
		Position = __u2(0, 3, 0.5, 0),
		Size = __u2_off(10, 10),
		BorderSizePixel = 0,
		Parent = __switch,
	}, {
		__pill_corner(),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__knob, "BackgroundColor3", function(): Color3
			return if __controller.Value == true then __theme.__get("background") else __theme.__get("muted")
		end)
	else
		__util.__bind_theme(__knob, "BackgroundColor3", "muted")
	end

	local function __set_value(
		__self: __controller,
		__raw_value: any,
		__skip_callback: boolean?,
		__instant: boolean?
	): ()
		local __val: boolean = __raw_value == true
		__self.Value = __val
		__self.value = __val
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __val)
		end

		local __switch_color: Color3 = if __val then __theme.__get("accent") else __theme.__get("surface_alt")
		local __switch_transp: number = if __val then 0.06 else 0.5
		local __knob_pos: UDim2 = if __val then __u2(1, -13, 0.5, 0) else __u2(0, 3, 0.5, 0)
		local __knob_color: Color3 = if __val then __theme.__get("background") else __theme.__get("muted")
		local __title_color: Color3 = if __val then __theme.__get("text") else __theme.__get("sub_text")

		if __instant == true then
			__switch.BackgroundColor3 = __switch_color
			__switch.BackgroundTransparency = __switch_transp
			__knob.Position = __knob_pos
			__knob.BackgroundColor3 = __knob_color
			__title.TextColor3 = __title_color
		else
			__util.__tween(__switch, {
				BackgroundColor3 = __switch_color,
				BackgroundTransparency = __switch_transp,
			}, 0.24)
			__util.__tween(__knob, {
				Position = __knob_pos,
				BackgroundColor3 = __knob_color,
			}, 0.3)
			__util.__tween(__title, {
				TextColor3 = __title_color,
			}, 0.24)
		end

		if not __skip_callback then
			if __callback ~= nil then
				__task_spawn(__callback, __val)
			end
			if __bell ~= nil then
				local __announce = __bell.announce or __bell.Announce
				if __announce ~= nil then
					__announce(__title_text, __val)
				end
			end
		end
	end

	local function __get_value(__self: __controller): boolean
		return __self.Value == true
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	__util.__connect(__button.MouseButton1Click, function(): ()
		__set_value(__controller, not (__controller.Value == true))
	end)

	__util.__hover(__button, function(): ()
		if not (__controller.Value == true) then
			__util.__tween(__title, { TextColor3 = __theme.__get("text") }, 0.16)
		end
	end, function(): ()
		if not (__controller.Value == true) then
			__util.__tween(__title, { TextColor3 = __theme.__get("sub_text") }, 0.2)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_value(__controller, __state_val, true, true)
	if __state_val and __callback ~= nil then
		__task_spawn(__callback, __state_val)
	end

	return __controller
end

__core.components.__toggle = __toggle
__core.components.toggle = __toggle

return __toggle
