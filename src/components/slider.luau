--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("../core/theme")
require("../core/config")
require("./option_root")

type __slider_config = __types.__slider_config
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
local __color_seq = __ctor.color_sequence
local __color_kp = __ctor.color_sequence_keypoint

local __stdlib = __rt.stdlib
local __math_clamp = __stdlib.math.clamp
local __math_floor = __stdlib.math.floor
local __math_huge = __stdlib.math.huge
local __math_min = __stdlib.math.min
local __string_match = __stdlib.string.match
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __tonumber = __stdlib.tonumber
local __enum_align_right = __stdlib.enum.TextXAlignment.Right
local __enum_input_mb1 = __stdlib.enum.UserInputType.MouseButton1
local __enum_input_move = __stdlib.enum.UserInputType.MouseMovement
local __enum_input_touch = __stdlib.enum.UserInputType.Touch

local function __infer_decimals(__step: number): number
	if __step % 1 == 0 then
		return 0
	end
	local __frac: string? = __string_match(__tostring(__step), "%.(%d+)")
	if __frac ~= nil then
		return __math_min(#__frac, 6)
	end
	return 2
end

local function __pill_corner(): UICorner
	return __core.util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	})
end

local function __slider(__parent: Instance, __config: __slider_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Slider"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __min_val: number = __util.__pick(__cfg, "Min", "min") or 0
	local __max_val: number = __util.__pick(__cfg, "Max", "max") or 100
	local __inc_num: number? = __tonumber(__util.__pick(__cfg, "Increment", "increment"))
	local __increment: number? = if __inc_num ~= nil and __inc_num > 0 and __inc_num < __math_huge and __inc_num == __inc_num
		then __inc_num
		else nil
	local __dec_raw: any = __util.__pick(__cfg, "Decimals", "decimals")
	local __decimals: number = if __dec_raw ~= nil
		then (__tonumber(__dec_raw) or 0)
		elseif __increment ~= nil then __infer_decimals(__increment)
		else 0
	local __suffix: string = __util.__pick(__cfg, "Suffix", "suffix") or ""
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __callback: ((value: number) -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local function __snap_value(__raw_num: number): number
		local __n: number = __raw_num
		if __increment ~= nil then
			local __steps: number = __math_floor((__n - __min_val) / __increment + 0.5)
			__n = __min_val + __steps * __increment
		end
		return __math_clamp(__util.__round(__n, __decimals), __min_val, __max_val)
	end

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __value: number = if __type(__default_raw) == "number" then (__default_raw :: number) else __min_val
	if __has_flag and __type(__core.state.saved[__flag :: string]) == "number" then
		__value = __core.state.saved[__flag :: string] :: number
	end
	__value = __snap_value(__value)

	local __root: Frame = __core.components.__option_root(__parent, __core.env.mobile and 38 or 32, __order)

	local __title: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		Size = __u2(1, -60, 0, 14),
		Parent = __root,
	})

	local __readout: TextLabel = __util.__label({
		Text = __tostring(__value) .. __suffix,
		TextSize = 11,
		ColorKey = "text",
		TextXAlignment = __enum_align_right,
		AnchorPoint = __v2(1, 0),
		Position = __u2(1, 0, 0, 0),
		Size = __u2_off(60, 14),
		Parent = __root,
	})

	local __track: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 1),
		Position = __u2(0, 0, 1, -2),
		Size = __u2(1, 0, 0, 5),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__pill_corner(),
		__util.__stroke("border_soft", 1, 0.3),
	})
	__util.__bind_theme(__track, "BackgroundColor3", "surface_alt")

	local __fill: Frame = __util.__create("Frame", {
		Size = __u2_scl(0, 1),
		BorderSizePixel = 0,
		Parent = __track,
	}, {
		__pill_corner(),
		__util.__gradient(function(): ColorSequence
			return __color_seq.new({
				__color_kp.new(0, __theme.__get("accent_dim")),
				__color_kp.new(0.55, __theme.__get("accent_soft")),
				__color_kp.new(1, __theme.__get("accent")),
			})
		end),
	})
	__util.__bind_theme(__fill, "BackgroundColor3", "accent")

	local __knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0.5, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(9, 9),
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = __fill,
	}, {
		__pill_corner(),
	})
	__util.__bind_theme(__knob, "BackgroundColor3", "accent_soft")

	local __hit: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		AnchorPoint = __v2(0, 1),
		Position = __u2(0, 0, 1, 0),
		Size = __u2(1, 0, 0, __core.env.mobile and 26 or 16),
		Parent = __root,
	})

	local __controller: __controller = {
		Type = "Slider",
		type = "Slider",
		Value = __value,
		value = __value,
		Root = __root,
		root = __root,
	}

	local function __set_value(
		__self: __controller,
		__new_raw: any,
		__skip_callback: boolean?,
		__instant: boolean?
	): ()
		local __parsed: number = __tonumber(__new_raw) or __min_val
		local __clamped: number = __snap_value(__parsed)
		__self.Value = __clamped
		__self.value = __clamped
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __clamped)
		end

		local __alpha: number = if __max_val > __min_val then (__clamped - __min_val) / (__max_val - __min_val) else 0
		__readout.Text = __tostring(__clamped) .. __suffix
		if __instant == true then
			__fill.Size = __u2_scl(__alpha, 1)
		else
			__util.__tween(__fill, { Size = __u2_scl(__alpha, 1) }, 0.16)
		end

		if not __skip_callback and __callback ~= nil then
			__task_spawn(__callback, __clamped)
		end
	end

	local function __get_value(__self: __controller): number
		return __self.Value :: number
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	local __dragging: boolean = false

	local function __apply_pos(__pos: Vector3): ()
		local __width: number = __track.AbsoluteSize.X
		if __width < 1 then
			return
		end
		local __alpha: number = __math_clamp((__pos.X - __track.AbsolutePosition.X) / __width, 0, 1)
		local __next_val: number = __snap_value(__min_val + (__max_val - __min_val) * __alpha)
		if __next_val == __controller.Value then
			return
		end
		__set_value(__controller, __next_val, false, true)
	end

	local function __finish_drag(): ()
		__dragging = false
		__util.__tween(__knob, { Size = __u2_off(9, 9) }, 0.24)
		__cfg_mod.__queue()
	end

	__util.__connect(__hit.InputBegan, function(__input: InputObject): ()
		local __kind = __input.UserInputType
		if __kind ~= __enum_input_mb1 and __kind ~= __enum_input_touch then
			return
		end
		__dragging = true
		__util.__tween(__knob, { Size = __u2_off(12, 12) }, 0.18)
		if __util.__begin_drag ~= nil then
			__util.__begin_drag(__apply_pos, __finish_drag)
		else
			__core.window.block_drag = true
			local __move_c: RBXScriptConnection? = nil
			local __end_c: RBXScriptConnection? = nil
			__move_c = __util.__connect(__core.services.user_input.InputChanged, function(__ev: InputObject): ()
				if not __dragging then
					return
				end
				local __k = __ev.UserInputType
				if __k == __enum_input_move or __k == __enum_input_touch then
					__apply_pos(__ev.Position)
				end
			end)
			__end_c = __util.__connect(__core.services.user_input.InputEnded, function(__ev: InputObject): ()
				if not __dragging then
					return
				end
				local __k = __ev.UserInputType
				if __k ~= __enum_input_mb1 and __k ~= __enum_input_touch then
					return
				end
				if __move_c ~= nil then
					__move_c:Disconnect()
					__move_c = nil
				end
				if __end_c ~= nil then
					__end_c:Disconnect()
					__end_c = nil
				end
				__core.window.block_drag = false
				__finish_drag()
			end)
		end
		__apply_pos(__input.Position)
	end)

	__util.__hover(__hit, function(): ()
		__util.__tween(__title, { TextColor3 = __theme.__get("text") }, 0.16)
	end, function(): ()
		if not __dragging then
			__util.__tween(__title, { TextColor3 = __theme.__get("sub_text") }, 0.2)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_value(__controller, __value, true, true)
	if __callback ~= nil then
		__task_spawn(__callback, __value)
	end

	return __controller
end

__core.components.__slider = __slider
__core.components.slider = __slider

return __slider
