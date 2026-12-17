--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("../core/theme")
require("../core/config")

type __colorpicker_config = __types.__colorpicker_config
type __controller = __types.__controller

type __rainbow_job = {
	active: boolean,
	tick: (step: number, gui_open: boolean) -> (),
}

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __v2 = __ctor.v2
local __c3 = __ctor.c3
local __c3_rgb = __ctor.c3_rgb
local __c3_hsv = __ctor.c3_hsv
local __color_seq = __ctor.color_sequence
local __color_kp = __ctor.color_sequence_keypoint
local __num_seq = __ctor.number_sequence

local __stdlib = __rt.stdlib
local __math_clamp = __stdlib.math.clamp
local __math_floor = __stdlib.math.floor
local __math_max = __stdlib.math.max
local __string_format = __stdlib.string.format
local __string_gsub = __stdlib.string.gsub
local __string_sub = __stdlib.string.sub
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear
local __table_clone = __stdlib.table.clone
local __task_spawn = __stdlib.task.spawn
local __task_delay = __stdlib.task.delay
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __tonumber = __stdlib.tonumber
local __pcall = __stdlib.pcall

local __enum = __stdlib.enum
local __enum_auto_y = __enum.AutomaticSize.Y
local __enum_align_center = __enum.TextXAlignment.Center
local __enum_input_mb1 = __enum.UserInputType.MouseButton1
local __enum_input_move = __enum.UserInputType.MouseMovement
local __enum_input_touch = __enum.UserInputType.Touch

local __panel_height: number = 167

local __rainbow_jobs: { __rainbow_job } = {}
local __rainbow_job_idx: { [__rainbow_job]: number } = {}
local __rainbow_shared_conn: RBXScriptConnection? = nil
local __rainbow_acc: number = 0

local function __any_window_open(): boolean
	local __wins: any = __zenthra.Windows
	if __wins == nil or #__wins == 0 then
		return true
	end
	for __idx = 1, #__wins do
		local __win: any = __wins[__idx]
		if __win.Open == true then
			local __holder = __win.Holder
			if __holder == nil or __holder.Visible == true then
				return true
			end
		end
	end
	return false
end

local function __disconnect_shared_rainbow(): ()
	if __rainbow_shared_conn == nil then
		return
	end
	local __dead: RBXScriptConnection = __rainbow_shared_conn
	__rainbow_shared_conn = nil
	__rainbow_acc = 0
	if __core.util.__disconnect ~= nil then
		__core.util.__disconnect(__dead)
		return
	end
	__pcall(__dead.Disconnect, __dead)
	local __conns = __core.state.connections
	for __idx = #__conns, 1, -1 do
		if __conns[__idx] == __dead then
			__table_remove(__conns, __idx)
			break
		end
	end
end

local function __step_rainbows(__delta: number): ()
	local __count: number = #__rainbow_jobs
	if __count == 0 then
		__disconnect_shared_rainbow()
		return
	end
	__rainbow_acc = __rainbow_acc + __delta
	if __rainbow_acc < 0.066 then
		return
	end
	local __step: number = __rainbow_acc
	__rainbow_acc = 0
	local __gui_open: boolean = __any_window_open()
	if __count == 1 then
		local __single = __rainbow_jobs[1]
		if __single ~= nil and __single.active then
			__single.tick(__step, __gui_open)
		end
		return
	end
	local __snap: { __rainbow_job } = __table_clone(__rainbow_jobs)
	for __idx = 1, #__snap do
		local __job = __snap[__idx]
		if __job ~= nil and __job.active then
			__job.tick(__step, __gui_open)
		end
	end
end

local function __add_rainbow_job(__job: __rainbow_job): ()
	if __rainbow_shared_conn ~= nil and (__rainbow_shared_conn :: any).Connected ~= true then
		__rainbow_shared_conn = nil
		__rainbow_acc = 0
		for __i = 1, #__rainbow_jobs do
			__rainbow_jobs[__i].active = false
		end
		__table_clear(__rainbow_jobs)
		__table_clear(__rainbow_job_idx)
	end
	if __rainbow_job_idx[__job] ~= nil then
		__job.active = true
		return
	end
	__job.active = true
	local __next_idx: number = #__rainbow_jobs + 1
	__rainbow_jobs[__next_idx] = __job
	__rainbow_job_idx[__job] = __next_idx
	if __next_idx == 1 then
		__rainbow_acc = 0
		__rainbow_shared_conn = __core.util.__connect(__core.services.run.RenderStepped, __step_rainbows)
	end
end

local function __remove_rainbow_job(__job: __rainbow_job): ()
	__job.active = false
	local __idx: number? = __rainbow_job_idx[__job]
	if __idx == nil then
		return
	end
	__rainbow_job_idx[__job] = nil
	local __count: number = #__rainbow_jobs
	if __idx >= 1 and __idx <= __count and __rainbow_jobs[__idx] == __job then
		local __last = __rainbow_jobs[__count]
		__rainbow_jobs[__count] = nil :: any
		if __idx < __count and __last ~= nil then
			__rainbow_jobs[__idx] = __last
			__rainbow_job_idx[__last] = __idx
		end
	end
	if #__rainbow_jobs == 0 then
		__disconnect_shared_rainbow()
	end
end

local function __pill_corner(): UICorner
	return __core.util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	})
end

local function __format_hex(__color: Color3): string
	return __string_format(
		"#%02X%02X%02X",
		__math_floor(__color.R * 255 + 0.5),
		__math_floor(__color.G * 255 + 0.5),
		__math_floor(__color.B * 255 + 0.5)
	)
end

local function __colorpicker(__parent: Instance, __config: __colorpicker_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Color"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default", "Color", "color")
	local __rainbow_default: boolean = __util.__pick(__cfg, "Rainbow", "rainbow") == true
	local __rainbow_speed: number = __util.__pick(__cfg, "RainbowSpeed", "rainbow_speed") or 0.15
	local __callback: ((color: Color3) -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __on_resize: (() -> ())? = __util.__pick(__cfg, "OnResize", "on_resize")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __value: Color3 = if __typeof(__default_raw) == "Color3"
		then (__default_raw :: Color3)
		else __c3_rgb(255, 255, 255)
	if __has_flag and __typeof(__core.state.saved[__flag :: string]) == "Color3" then
		__value = __core.state.saved[__flag :: string] :: Color3
	end

	local __hue: number, __saturation: number, __brightness: number = __value:ToHSV()

	local __root: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum_auto_y,
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	}, {
		__util.__list(6),
	})

	local __head: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __core.layout.row),
		BackgroundTransparency = 1,
		Parent = __root,
	})

	local __title: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		Size = __u2(1, -50, 1, 0),
		Parent = __head,
	})

	local __swatch: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(34, 18),
		BackgroundColor3 = __value,
		BorderSizePixel = 0,
		Parent = __head,
	}, {
		__util.__corner(6),
		__util.__stroke("border", 1, 0.15),
	})

	local __drawer: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		Parent = __root,
	})

	local __panel: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, __panel_height),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __drawer,
	}, {
		__util.__corner(8),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(8, 8, 8, 8),
		__util.__list(7),
	})
	__util.__bind_theme(__panel, "BackgroundColor3", "surface_alt")

	local __field: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 78),
		BackgroundColor3 = __c3_hsv(__hue, 1, 1),
		BorderSizePixel = 0,
		Parent = __panel,
	}, {
		__util.__corner(6),
		__util.__create("Frame", {
			Size = __u2_scl(1, 1),
			BackgroundColor3 = __c3(1, 1, 1),
			BorderSizePixel = 0,
		}, {
			__util.__corner(6),
			__util.__create("UIGradient", {
				Color = __color_seq.new(__c3(1, 1, 1)),
				Transparency = __num_seq.new(0, 1),
			}),
		}),
		__util.__create("Frame", {
			Size = __u2_scl(1, 1),
			BackgroundColor3 = __c3(0, 0, 0),
			BorderSizePixel = 0,
			ZIndex = 2,
		}, {
			__util.__corner(6),
			__util.__create("UIGradient", {
				Rotation = 90,
				Transparency = __num_seq.new(1, 0),
			}),
		}),
	})

	local __cursor: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0.5, 0.5),
		Size = __u2_off(9, 9),
		BackgroundTransparency = 1,
		ZIndex = 4,
		Parent = __field,
	}, {
		__pill_corner(),
		__util.__create("UIStroke", {
			Color = __c3(1, 1, 1),
			Thickness = 2,
		}),
	})

	local __hue_bar: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 10),
		BorderSizePixel = 0,
		Parent = __panel,
	}, {
		__pill_corner(),
		__util.__create("UIGradient", {
			Color = __color_seq.new({
				__color_kp.new(0.00, __c3_rgb(255, 0, 0)),
				__color_kp.new(0.17, __c3_rgb(255, 255, 0)),
				__color_kp.new(0.33, __c3_rgb(0, 255, 0)),
				__color_kp.new(0.50, __c3_rgb(0, 255, 255)),
				__color_kp.new(0.67, __c3_rgb(0, 0, 255)),
				__color_kp.new(0.83, __c3_rgb(255, 0, 255)),
				__color_kp.new(1.00, __c3_rgb(255, 0, 0)),
			}),
		}),
	})

	local __hue_knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0.5, 0.5),
		Position = __u2(__hue, 0, 0.5, 0),
		Size = __u2_off(6, 14),
		BackgroundColor3 = __c3(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = __hue_bar,
	}, {
		__util.__corner(3),
	})

	local __hex_box: TextBox = __util.__create("TextBox", {
		Text = "#FFFFFF",
		ClearTextOnFocus = false,
		BackgroundTransparency = 0.5,
		FontFace = __util.__font(__core.layout.weight.Medium),
		TextSize = 11,
		TextXAlignment = __enum_align_center,
		Size = __u2(1, 0, 0, 22),
		BorderSizePixel = 0,
		Parent = __panel,
	}, {
		__util.__corner(6),
		__util.__stroke("border_soft", 1, 0.3),
	})
	__util.__bind_theme(__hex_box, "BackgroundColor3", "surface")
	__util.__bind_theme(__hex_box, "TextColor3", "sub_text")

	local __rainbow_row: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, 20),
		BackgroundTransparency = 1,
		Parent = __panel,
	})

	local __rainbow_label: TextLabel = __util.__label({
		Text = "Rainbow",
		TextSize = 11,
		ColorKey = "sub_text",
		Size = __u2(1, -34, 1, 0),
		Parent = __rainbow_row,
	})

	local __open: boolean = false
	local __open_token: number = 0
	local __rainbow: boolean = false

	local __rainbow_switch: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(28, 15),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		Parent = __rainbow_row,
	}, {
		__pill_corner(),
		__util.__stroke("border", 1, 0.2),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__rainbow_switch, "BackgroundColor3", function(): Color3
			return if __rainbow then __theme.__get("accent") else __theme.__get("surface")
		end)
	else
		__util.__bind_theme(__rainbow_switch, "BackgroundColor3", "surface")
	end

	local __rainbow_knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 0.5),
		Position = __u2(0, 3, 0.5, 0),
		Size = __u2_off(9, 9),
		BorderSizePixel = 0,
		Parent = __rainbow_switch,
	}, {
		__pill_corner(),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__rainbow_knob, "BackgroundColor3", function(): Color3
			return if __rainbow then __theme.__get("background") else __theme.__get("muted")
		end)
	else
		__util.__bind_theme(__rainbow_knob, "BackgroundColor3", "muted")
	end

	local __controller: __controller = {
		Type = "Colorpicker",
		type = "Colorpicker",
		Value = __value,
		value = __value,
		Root = __root,
		root = __root,
	}
	local __ctrl_any: any = __controller
	__ctrl_any.Rainbow = false
	__ctrl_any.rainbow = false

	local function __sync_drawer_visuals(__color: Color3): ()
		__field.BackgroundColor3 = __c3_hsv(__hue, 1, 1)
		__cursor.Position = __u2_scl(__saturation, 1 - __brightness)
		__hue_knob.Position = __u2(__hue, 0, 0.5, 0)
		__hex_box.Text = __format_hex(__color)
	end

	local function __refresh(__skip_callback: boolean?, __skip_save: boolean?): ()
		local __color: Color3 = __c3_hsv(__hue, __saturation, __brightness)
		__controller.Value = __color
		__controller.value = __color
		__swatch.BackgroundColor3 = __color
		__sync_drawer_visuals(__color)

		if __has_flag then
			__zenthra.Flags[__flag :: string] = __color
			if not __skip_save then
				__cfg_mod.__queue()
			end
		end
		if not __skip_callback and __callback ~= nil then
			__task_spawn(__callback, __color)
		end
	end

	local __rainbow_job: __rainbow_job = {
		active = false,
		tick = function(__step: number, __gui_open: boolean): ()
			__hue = (__hue + __step * __rainbow_speed) % 1
			local __color: Color3 = __c3_hsv(__hue, __saturation, __brightness)
			__controller.Value = __color
			__controller.value = __color
			if __gui_open then
				__swatch.BackgroundColor3 = __color
				if __open then
					__sync_drawer_visuals(__color)
				end
			end
			if __has_flag then
				__zenthra.Flags[__flag :: string] = __color
			end
			if __callback ~= nil then
				__pcall(__callback, __color)
			end
		end,
	}

	local function __apply_rainbow(__self: __controller, __next_state: boolean, __instant: boolean?): ()
		local __on: boolean = __next_state == true
		if __on == __rainbow then
			return
		end
		__rainbow = __on
		local __self_any: any = __self
		__self_any.Rainbow = __on
		__self_any.rainbow = __on

		if __has_flag then
			__cfg_mod.__set_flag((__flag :: string) .. "__rainbow", __on)
		end

		local __sw_col: Color3 = if __on then __theme.__get("accent") else __theme.__get("surface")
		local __sw_tr: number = if __on then 0.06 else 0.5
		local __kn_pos: UDim2 = if __on then __u2(1, -12, 0.5, 0) else __u2(0, 3, 0.5, 0)
		local __kn_col: Color3 = if __on then __theme.__get("background") else __theme.__get("muted")
		local __lb_col: Color3 = if __on then __theme.__get("text") else __theme.__get("sub_text")

		if __instant == true then
			__rainbow_switch.BackgroundColor3 = __sw_col
			__rainbow_switch.BackgroundTransparency = __sw_tr
			__rainbow_knob.Position = __kn_pos
			__rainbow_knob.BackgroundColor3 = __kn_col
			__rainbow_label.TextColor3 = __lb_col
		else
			__util.__tween(__rainbow_switch, {
				BackgroundColor3 = __sw_col,
				BackgroundTransparency = __sw_tr,
			}, 0.24)
			__util.__tween(__rainbow_knob, {
				Position = __kn_pos,
				BackgroundColor3 = __kn_col,
			}, 0.3)
			__util.__tween(__rainbow_label, {
				TextColor3 = __lb_col,
			}, 0.24)
		end

		if __on then
			__saturation = 1
			__brightness = 1
			__add_rainbow_job(__rainbow_job)
		else
			__remove_rainbow_job(__rainbow_job)
			__cfg_mod.__queue()
		end
	end

	local function __set_rainbow(__self: __controller, __next_state: boolean): ()
		__apply_rainbow(__self, __next_state, false)
	end

	local function __set_value(__self: __controller, __color: any, __skip_callback: boolean?): ()
		if __typeof(__color) ~= "Color3" then
			return
		end
		__apply_rainbow(__self, false, false)
		__hue, __saturation, __brightness = (__color :: Color3):ToHSV()
		__refresh(__skip_callback)
	end

	local function __get_value(__self: __controller): Color3
		return __self.Value :: Color3
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value
	__controller.SetRainbow = __set_rainbow
	__controller.set_rainbow = __set_rainbow

	__util.__connect(__rainbow_row.MouseButton1Click, function(): ()
		__apply_rainbow(__controller, not __rainbow, false)
	end)

	local function __set_open(__next_open: boolean): ()
		__open = __next_open == true
		__open_token += 1
		local __tok: number = __open_token
		local __resized_sync: boolean = false
		if __open then
			local __cur_color: Color3 = __controller.Value :: Color3
			__swatch.BackgroundColor3 = __cur_color
			__sync_drawer_visuals(__cur_color)
			__drawer.Visible = true
			__util.__tween(__drawer, { Size = __u2(1, 0, 0, __panel_height) }, 0.3)
		else
			local __tw: any = __util.__tween(__drawer, { Size = __u2(1, 0, 0, 0) }, 0.3)
			local __closed_done: boolean = false
			local function __finalize_close(): ()
				if __closed_done or __open_token ~= __tok or __open then
					return
				end
				__closed_done = true
				__drawer.Visible = false
				if __on_resize ~= nil then
					__pcall(__on_resize)
				end
			end
			if __tw == nil then
				__resized_sync = true
				__finalize_close()
			elseif __tw.Completed ~= nil then
				local __ps: any = __tw.PlaybackState
				if __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				else
					local __once_fn: any = __tw.Completed.Once
					if __type(__once_fn) == "function" then
						__once_fn(__tw.Completed, __finalize_close)
					else
						local __conn_fn: any = __tw.Completed.Connect
						if __type(__conn_fn) == "function" then
							local __c: any = nil
							__c = __conn_fn(__tw.Completed, function()
								if __c ~= nil then
									__pcall(__c.Disconnect, __c)
									__c = nil
								end
								__finalize_close()
							end)
						end
					end
					if __task_delay ~= nil then
						__task_delay(0.34, __finalize_close)
					end
				end
			else
				local __ps: any = __tw.PlaybackState
				if __ps == nil or __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				elseif __task_delay ~= nil then
					__task_delay(0.34, __finalize_close)
				else
					__resized_sync = true
					__finalize_close()
				end
			end
		end
		if not __resized_sync and __on_resize ~= nil then
			__pcall(__on_resize)
		end
	end

	__util.__connect(__head.MouseButton1Click, function(): ()
		__set_open(not __open)
	end)

	__util.__hover(__head, function(): ()
		__util.__tween(__title, { TextColor3 = __theme.__get("text") }, 0.16)
	end, function(): ()
		__util.__tween(__title, { TextColor3 = __theme.__get("sub_text") }, 0.2)
	end)

	local function __queue_after_drag(): ()
		__cfg_mod.__queue()
	end

	local function __bind_drag(__surface: GuiObject, __on_move: (position: Vector3) -> ()): ()
		__util.__connect(__surface.InputBegan, function(__input: InputObject): ()
			local __kind = __input.UserInputType
			if __kind ~= __enum_input_mb1 and __kind ~= __enum_input_touch then
				return
			end
			if __util.__begin_drag ~= nil then
				__util.__begin_drag(__on_move, __queue_after_drag)
			else
				local __active: boolean = true
				__core.window.block_drag = true
				local __move_c: RBXScriptConnection? = nil
				local __end_c: RBXScriptConnection? = nil
				__move_c = __util.__connect(__core.services.user_input.InputChanged, function(__ev: InputObject): ()
					if not __active then
						return
					end
					local __k = __ev.UserInputType
					if __k == __enum_input_move or __k == __enum_input_touch then
						__on_move(__ev.Position)
					end
				end)
				__end_c = __util.__connect(__core.services.user_input.InputEnded, function(__ev: InputObject): ()
					if not __active then
						return
					end
					local __k = __ev.UserInputType
					if __k ~= __enum_input_mb1 and __k ~= __enum_input_touch then
						return
					end
					__active = false
					if __move_c ~= nil then
						__move_c:Disconnect()
						__move_c = nil
					end
					if __end_c ~= nil then
						__end_c:Disconnect()
						__end_c = nil
					end
					__core.window.block_drag = false
					__cfg_mod.__queue()
				end)
			end
			__on_move(__input.Position)
		end)
	end

	__bind_drag(__field, function(__pos: Vector3): ()
		__apply_rainbow(__controller, false, false)
		local __size: Vector2 = __field.AbsoluteSize
		local __origin: Vector2 = __field.AbsolutePosition
		__saturation = __math_clamp((__pos.X - __origin.X) / __math_max(__size.X, 1), 0, 1)
		__brightness = 1 - __math_clamp((__pos.Y - __origin.Y) / __math_max(__size.Y, 1), 0, 1)
		__refresh()
	end)

	__bind_drag(__hue_bar, function(__pos: Vector3): ()
		__apply_rainbow(__controller, false, false)
		local __width: number = __math_max(__hue_bar.AbsoluteSize.X, 1)
		__hue = __math_clamp((__pos.X - __hue_bar.AbsolutePosition.X) / __width, 0, 1)
		__refresh()
	end)

	__util.__connect(__hex_box.FocusLost, function(): ()
		local __trimmed: string = __string_gsub(__string_gsub(__hex_box.Text, "^%s+", ""), "%s+$", "")
		local __hex: string = __string_gsub(__trimmed, "#", "")
		if #__hex == 6 and __tonumber(__hex, 16) ~= nil then
			local __r: number = __tonumber(__string_sub(__hex, 1, 2), 16) or 255
			local __g: number = __tonumber(__string_sub(__hex, 3, 4), 16) or 255
			local __b: number = __tonumber(__string_sub(__hex, 5, 6), 16) or 255
			__set_value(__controller, __c3_rgb(__r, __g, __b))
		else
			__refresh(true)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__refresh(true)
	local __initial_rainbow: boolean = __rainbow_default
	if __has_flag then
		local __saved_rb: any = __core.state.saved[(__flag :: string) .. "__rainbow"]
		if __saved_rb ~= nil then
			__initial_rainbow = (__saved_rb == true)
		end
	end
	if __initial_rainbow then
		__apply_rainbow(__controller, true, true)
	elseif __has_flag then
		__zenthra.Flags[(__flag :: string) .. "__rainbow"] = false
	end
	if __callback ~= nil then
		__task_spawn(__callback, __controller.Value :: Color3)
	end

	return __controller
end

__core.components.__colorpicker = __colorpicker
__core.components.colorpicker = __colorpicker

return __colorpicker
