--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __layout_metrics = __types.__layout_metrics
type __tab_api = __types.__tab_api
type __module_config = __types.__module_config
type __module_api = __types.__module_api
type __module_factory = __types.__module_factory
type __controller = __types.__controller

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __layout: __layout_metrics = __core.layout

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __v2 = __ctor.v2
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __enum = __stdlib.enum
local __ipairs = __stdlib.ipairs
local __math_abs = __stdlib.math.abs
local __math_ceil = __stdlib.math.ceil
local __math_clamp = __stdlib.math.clamp
local __math_max = __stdlib.math.max
local __pcall = __stdlib.pcall
local __setmetatable = __stdlib.setmetatable
local __string_gsub = __stdlib.string.gsub
local __string_lower = __stdlib.string.lower
local __table_insert = __stdlib.table.insert
local __table_isfrozen = __stdlib.table.isfrozen
local __task_defer = __stdlib.task.defer
local __task_delay = __stdlib.task.delay
local __task_spawn = __stdlib.task.spawn
local __tonumber = __stdlib.tonumber
local __tostring = __stdlib.tostring
local __type = __stdlib.type
local __typeof = __stdlib.typeof

local __module_base_transparency: number = 0.15

local function __theme_get(key: string): Color3
	local __theme: any = __core.theme
	if __theme.__get ~= nil then
		return __theme.__get(key)
	end
	return __theme.palette[key]
end

local function __bind_theme(inst: Instance, prop: string, key: string): ()
	local __util: any = __core.util
	if __util.__bind_theme ~= nil then
		__util.__bind_theme(inst, prop, key)
		return
	end
	local __theme: any = __core.theme
	if __theme.__bind ~= nil then
		__theme.__bind(inst, prop, key)
	elseif __theme.bind ~= nil then
		__theme.bind(inst, prop, key)
	end
end

local function __bind_theme_dynamic(
	inst: Instance,
	prop: string,
	resolve: () -> Color3,
	fallback_key: string
): ()
	local __theme: any = __core.theme
	local __dyn: any = __theme.__bind_dynamic or __theme.bind_dynamic
	if __dyn == nil then
		local __util: any = __core.util
		__dyn = __util.__bind_theme_dynamic or __util.bind_theme_dynamic
	end
	if __type(__dyn) == "function" then
		__dyn(inst, prop, resolve)
		return
	end
	__bind_theme(inst, prop, fallback_key)
end

local function __pick_field(cfg: { [string]: any }?, ...: string): any
	local __util: any = __core.util
	if __util.__pick ~= nil then
		return __util.__pick(cfg, ...)
	end
	if __type(cfg) ~= "table" then
		return nil
	end
	local __keys: { string } = { ... }
	for _, __k in __ipairs(__keys) do
		local __v: any = (cfg :: { [string]: any })[__k]
		if __v ~= nil then
			return __v
		end
	end
	return nil
end

local function __ensure_cap(): ()
	local __env: any = __core.env
	local __fn: any = __env.__ensure_plugin_cap or __env.ensure_plugin_cap
	if __type(__fn) == "function" then
		__fn(false)
	end
end

local function __set_flag(flag: string?, value: any): ()
	local __cfg_mod: any = __core.config
	local __fn: any = __cfg_mod.__set_flag or __cfg_mod.set_flag
	if __type(__fn) == "function" then
		__fn(flag, value)
	end
end

local function __pill_corner(): UICorner
	local __util: any = __core.util
	return __util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	}) :: UICorner
end

local function __make_component_method(primary_key: string, fallback_key: string): (self: __module_api, config: any?) -> __controller
	return function(self: __module_api, config: any?): __controller
		__ensure_cap()
		local __cfg: { [string]: any } = if __type(config) == "table" then (config :: { [string]: any }) else {}
		if __cfg.Title == nil then
			local __compat_title: any = __pick_field(__cfg, "title", "Name", "name")
			if __compat_title ~= nil and (__table_isfrozen == nil or not __table_isfrozen(__cfg)) then
				__cfg.Title = __compat_title
			end
		end

		local __self_any: any = self
		local __next_order: number = (__self_any.Order or 0) + 1
		__self_any.Order = __next_order
		__self_any.order = __next_order

		local __components: any = __core.components
		local __builder: any = __components[primary_key] or __components[fallback_key]
		local __control: __controller = __builder(__self_any.Content, __cfg, __next_order)

		local __ctrl_flag: any = __pick_field(__cfg, "Flag", "flag")
		if __type(__ctrl_flag) == "string" and __ctrl_flag ~= "" then
			__zenthra.Options[__ctrl_flag] = __control
		end

		local __options_list: { __controller } = __self_any.Options
		if __type(__options_list) == "table" then
			__table_insert(__options_list, __control)
		end

		local __ctrl_title: any = __pick_field(__cfg, "Title", "title", "Name", "name")
		local __title_str: string = if __ctrl_title ~= nil then __tostring(__ctrl_title) else ""
		local __next_kw: string = (__self_any.Keyword or "") .. " " .. __string_lower(__title_str)
		__self_any.Keyword = __next_kw
		__self_any.keyword = __next_kw

		if not __self_any.Expanded then
			__self_any:SetExpanded(true, false)
		end
		return __control
	end
end

local __module_proto: { [string]: any } = {}
__module_proto.__index = __module_proto

local __component_bindings: { { string } } = {
	{ "Toggle", "toggle", "__toggle" },
	{ "Slider", "slider", "__slider" },
	{ "Dropdown", "dropdown", "__dropdown" },
	{ "Keybind", "keybind", "__keybind" },
	{ "Input", "input", "__input" },
	{ "Button", "button", "__button" },
	{ "Colorpicker", "colorpicker", "__colorpicker" },
	{ "Paragraph", "paragraph", "__paragraph" },
	{ "Divider", "divider", "__divider" },
}

for _, __spec in __ipairs(__component_bindings) do
	local __pascal: string = __spec[1]
	local __snake: string = __spec[2]
	local __comp_key: string = __spec[3]
	local __method = __make_component_method(__comp_key, __snake)
	__module_proto[__pascal] = __method
	__module_proto[__snake] = __method
	__module_proto["Create" .. __pascal] = __method
	__module_proto["create_" .. __snake] = __method
end

__module_proto.ColorPicker = __module_proto.Colorpicker
__module_proto.color_picker = __module_proto.colorpicker
__module_proto.CreateColorPicker = __module_proto.Colorpicker
__module_proto.create_color_picker = __module_proto.colorpicker
__module_proto.Textbox = __module_proto.Input
__module_proto.TextBox = __module_proto.Input
__module_proto.textbox = __module_proto.input
__module_proto.text_box = __module_proto.input
__module_proto.CreateTextbox = __module_proto.Input
__module_proto.CreateTextBox = __module_proto.Input
__module_proto.create_textbox = __module_proto.input
__module_proto.create_text_box = __module_proto.input

local function __label_method(self: __module_api, text: any): __controller
	if __type(text) == "table" then
		local __tbl: { [string]: any } = text :: { [string]: any }
		local __text_val: any = __pick_field(__tbl, "Text", "text", "Content", "content", "Description", "description")
		local __title_val: any = __pick_field(__tbl, "Title", "title", "Name", "name")
		local __rich: any = __pick_field(__tbl, "RichText", "rich_text")
		local __color_key: any = __pick_field(__tbl, "ColorKey", "color_key")
		local __flag_val: any = __pick_field(__tbl, "Flag", "flag")
		local __para_cfg: { [string]: any } = {
			Title = if __text_val ~= nil then __title_val else nil,
			Text = if __text_val ~= nil
				then __tostring(__text_val)
				elseif __title_val ~= nil then __tostring(__title_val)
				else "",
			RichText = __rich == true,
			ColorKey = __color_key,
			Flag = __flag_val,
		}
		return self:Paragraph(__para_cfg :: any)
	end
	return self:Paragraph({
		Text = if text ~= nil then __tostring(text) else "",
		RichText = false,
	})
end

__module_proto.Label = __label_method
__module_proto.label = __label_method
__module_proto.CreateLabel = __label_method
__module_proto.create_label = __label_method

local function __resolve_column(tab: any, cfg: { [string]: any }): (string, Frame)
	local __left_col: Frame = tab.Left or tab.left
	local __right_col: Frame = tab.Right or tab.right
	local __col_opt: any = __pick_field(cfg, "Column", "column")

	if __typeof(__col_opt) == "Instance" then
		local __inst_col: Frame = __col_opt :: Frame
		local __side_label: string = if __inst_col == __right_col then "right" else "left"
		return __side_label, __inst_col
	end

	local __side_raw: any = nil
	if __type(__col_opt) == "number" then
		__side_raw = if __col_opt == 2 then "right" else "left"
	elseif __type(__col_opt) == "string" then
		__side_raw = __col_opt
	else
		__side_raw = __pick_field(cfg, "Side", "side") or "Left"
	end

	local __side: string = __string_lower(__tostring(__side_raw))
	if __side == "right" then
		return "right", __right_col
	elseif __side == "auto" then
		local __page_mod: any = __core.page
		local __picker: any = __page_mod.__next_column or __page_mod.next_column
		if __type(__picker) == "function" then
			local __picked: Frame = __picker(__left_col, __right_col)
			return if __picked == __right_col then "right" else "left", __picked
		end
	end
	return "left", __left_col
end

local function __create_module(tab: __tab_api, config: __module_config?): __module_api
	local __util: any = __core.util
	local __binds: any = __core.binds
	local __cfg: { [string]: any } = (config or {}) :: { [string]: any }
	local __tab_any: any = tab
	local __win: any = __tab_any.Window or __tab_any.window

	local __self: any = __setmetatable({}, __module_proto)

	local __title_raw: any = __pick_field(__cfg, "Title", "title", "Name", "name")
	local __title_str: string = if __title_raw ~= nil then __tostring(__title_raw) else "Module"
	local __desc_raw: any = __pick_field(__cfg, "Description", "description")
	local __desc_str: string = if __desc_raw ~= nil then __tostring(__desc_raw) else ""
	local __has_description: boolean = __desc_str ~= ""

	local __flag_raw: any = __pick_field(__cfg, "Flag", "flag")
	local __flag: string? = if __type(__flag_raw) == "string" and __flag_raw ~= "" then (__flag_raw :: string) else nil

	local __toggleable_opt: any = __pick_field(__cfg, "Toggleable", "toggleable")
	local __toggleable: boolean = (__toggleable_opt ~= false) and (__flag ~= nil)

	local __always_open_opt: any = __pick_field(__cfg, "AlwaysOpen", "always_open")
	local __always_open: boolean = (__always_open_opt == true) or (not __toggleable)

	local __expanded_opt: any = __pick_field(__cfg, "Expanded", "expanded")
	local __initial_expanded: boolean = __always_open or (__expanded_opt == true)

	local __keybind_opt: any = __pick_field(__cfg, "Keybind", "keybind")
	local __key_opt: any = __pick_field(__cfg, "Key", "key")
	if __key_opt == nil and (__typeof(__keybind_opt) == "EnumItem" or __type(__keybind_opt) == "string") then
		__key_opt = __keybind_opt
	end
	local __has_control_row: boolean = __toggleable
		and (__keybind_opt ~= false)
		and (__flag ~= nil)
		and (not __core.env.mobile)

	local __bell_opt: any = __pick_field(__cfg, "Notify", "notify", "Bell", "bell")
	local __has_bell: boolean = __toggleable and (__bell_opt == true) and (__flag ~= nil)

	local __rich_text: boolean = __pick_field(__cfg, "RichText", "rich_text") == true
	local __callback: ((state: boolean) -> ())? = __pick_field(__cfg, "Callback", "callback")

	local __header_top: number = __layout.header_top
	local __control_h: number = __layout.control_h
	local __header_height: number = if __has_control_row then (__header_top + __control_h) else __header_top
	local __control_y: number = if __has_control_row then (__header_top + __control_h / 2) else (__header_top / 2)

	local __text_inset: number = 26
	if __toggleable and not __has_control_row then
		__text_inset = 34 + (__has_bell and 23 or 0) + 25
	end

	local __side: string, __column: Frame = __resolve_column(__tab_any, __cfg)
	local __order_opt: any = __pick_field(__cfg, "Order", "order")
	local __card_layout_order: number = if __type(__order_opt) == "number"
		then (__order_opt :: number)
		else #__column:GetChildren()

	local __stripped_title: string = __string_gsub(__title_str, "<[^>]+>", "")
	local __keyword: string = __string_lower(__stripped_title .. " " .. __desc_str)
	local __options_list: { __controller } = {}

	__self.Tab = tab
	__self.tab = tab
	__self.Config = __cfg
	__self.config = __cfg
	__self.Title = __title_str
	__self.title = __title_str
	__self.Flag = __flag
	__self.flag = __flag
	__self.Side = __side
	__self.side = __side
	__self.Column = __column
	__self.column = __column
	__self.Toggleable = __toggleable
	__self.toggleable = __toggleable
	__self.AlwaysOpen = __always_open
	__self.always_open = __always_open
	__self.Enabled = false
	__self.enabled = false
	__self.Expanded = __initial_expanded
	__self.expanded = __initial_expanded
	__self.Order = 0
	__self.order = 0
	__self.LayoutOrder = __card_layout_order
	__self.layout_order = __card_layout_order
	__self.Keyword = __keyword
	__self.keyword = __keyword
	__self.Options = __options_list
	__self.options = __options_list

	local __mod_trans_raw: any = (__zenthra.Flags and __zenthra.Flags.gui_module_transparency)
		or (__win and (__win.ModuleTransparency or __win.module_transparency))
		or 0
	local __mod_trans: number = __math_clamp(__tonumber(__mod_trans_raw) or 0, 0, 1)
	local __card_transparency: number = __module_base_transparency + (1 - __module_base_transparency) * __mod_trans

	local __stroke: UIStroke = __util.__create("UIStroke", {
		Thickness = 1,
		Transparency = 0.3,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
	}) :: UIStroke

	local __card: Frame = __util.__create("Frame", {
		Name = "Module",
		Size = __u2(1, 0, 0, __header_height),
		AutomaticSize = __enum.AutomaticSize.None,
		BackgroundTransparency = __card_transparency,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = __card_layout_order,
		Parent = __column,
	}, {
		__util.__corner(10),
		__stroke,
		__util.__list(0),
	}) :: Frame
	__bind_theme(__card, "BackgroundColor3", "surface")
	__bind_theme_dynamic(__stroke, "Color", function(): Color3
		return if __self.Enabled == true then __theme_get("accent") else __theme_get("border")
	end, "border")

	__self.Frame = __card
	__self.frame = __card
	__self.Card = __card
	__self.card = __card
	__self.Stroke = __stroke
	__self.stroke = __stroke

	local __header: TextButton = __util.__create("TextButton", {
		Name = "Header",
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __header_height),
		BackgroundTransparency = 1,
		Parent = __card,
	}) :: TextButton
	__self.Header = __header
	__self.header = __header

	local __title_props: { [string]: any } = {
		Text = __title_str,
		TextSize = 13,
		TextXAlignment = __enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		AutoLocalize = false,
		RichText = __rich_text,
		TextTruncate = __enum.TextTruncate.AtEnd,
		Position = __u2(0, 13, 0, __has_description and 10 or 0),
		Size = __u2(1, -__text_inset, 0, __has_description and 15 or __header_top),
		Parent = __header,
	}
	if __util.__font ~= nil then
		__title_props.FontFace = __util.__font(__layout.weight.SemiBold)
	end
	local __title_label: TextLabel = __util.__create("TextLabel", __title_props) :: TextLabel
	__bind_theme_dynamic(__title_label, "TextColor3", function(): Color3
		return if (__self.Enabled == true or not __toggleable) then __theme_get("text") else __theme_get("sub_text")
	end, "text")

	if __has_description then
		__util.__label({
			Text = __desc_str,
			TextSize = 11,
			ColorKey = "muted",
			TextTruncate = __enum.TextTruncate.AtEnd,
			Position = __u2(0, 13, 0, 26),
			Size = __u2(1, -__text_inset, 0, 13),
			Parent = __header,
		})
	end

	local __body: Frame = __util.__create("Frame", {
		Name = "Body",
		Size = __u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		LayoutOrder = 2,
		Parent = __card,
	}) :: Frame
	__self.Body = __body
	__self.body = __body

	local __content: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = __body,
	}, {
		__util.__padding(10, 13, 13, 13),
		__util.__list(9),
	}) :: Frame
	__self.Content = __content
	__self.content = __content

	local __list_layout: UIListLayout = __content:FindFirstChildOfClass("UIListLayout") :: UIListLayout

	local __divider: Frame = __util.__create("Frame", {
		Size = __u2(1, -26, 0, 1),
		Position = __u2(0, 13, 0, 0),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		Parent = __body,
	}) :: Frame
	__bind_theme(__divider, "BackgroundColor3", "border")

	local function __content_height(): number
		local __scale_inst: any = __win and (__win.Scale or __win.scale) or nil
		local __scale: number = (__scale_inst ~= nil and __scale_inst.Scale) or 1
		local __root_scale: any = __win and (__win.RootScale or __win.root_scale) or nil
		if __root_scale ~= nil then
			__scale = __scale * __root_scale.Scale
		end
		local __inv_scale: number = __math_max(__scale, 0.01)
		local __raw_h: number = (__list_layout ~= nil and __list_layout.AbsoluteContentSize.Y or 0) / __inv_scale
		if __raw_h <= 0 then
			local __fallback_h: number = 0
			local __child_count: number = 0
			for _, __child in __ipairs(__content:GetChildren()) do
				if __child:IsA("GuiObject") and (__child :: GuiObject).Visible then
					__child_count += 1
					local __gui_child: GuiObject = __child :: GuiObject
					__fallback_h += __math_max(
						__gui_child.Size.Y.Offset,
						__gui_child.AbsoluteSize.Y / __inv_scale,
						__layout.row
					)
				end
			end
			if __child_count > 0 then
				__raw_h = __fallback_h + __math_max(0, __child_count - 1) * 9
			end
		end
		if __raw_h <= 0 then
			return 0
		end
		return __math_ceil(__raw_h + 23)
	end

	local __size_state: {
		last_h: number,
		queued: boolean,
		token: number,
		body_tw: Tween?,
		card_tw: Tween?,
	} = {
		last_h = 0,
		queued = false,
		token = 0,
		body_tw = nil,
		card_tw = nil,
	}

	local function __cancel_size_tweens(): ()
		if __size_state.body_tw ~= nil then
			__pcall(__size_state.body_tw.Cancel, __size_state.body_tw)
			__size_state.body_tw = nil
		end
		if __size_state.card_tw ~= nil then
			__pcall(__size_state.card_tw.Cancel, __size_state.card_tw)
			__size_state.card_tw = nil
		end
	end

	local function __apply_size(
		__height: number,
		__animate: boolean?,
		__hide_on_done: boolean,
		__tok: number,
		__dur: number
	): ()
		__size_state.last_h = __height
		local __target_body: UDim2 = __u2(1, 0, 0, __height)
		local __target_card: UDim2 = __u2(1, 0, 0, __header_height + __height)
		__cancel_size_tweens()

		if __animate == false then
			__body.Size = __target_body
			__body.Visible = not __hide_on_done
			__card.Size = __target_card
			return
		end

		if __hide_on_done then
			if __body.Size.Y.Offset <= 0 and __card.Size.Y.Offset <= __header_height then
				__body.Size = __target_body
				__body.Visible = false
				__card.Size = __target_card
				return
			end
		else
			__body.Visible = true
		end

		local __tw_b: Tween? = __util.__tween(__body, { Size = __target_body }, __dur)
		local __tw_c: Tween? = __util.__tween(__card, { Size = __target_card }, __dur)
		__size_state.body_tw = __tw_b
		__size_state.card_tw = __tw_c

		if __hide_on_done then
			local function __finalize_collapse(): ()
				if __size_state.token ~= __tok or __self.Expanded == true then
					return
				end
				__body.Visible = false
				__body.Size = __u2(1, 0, 0, 0)
				__card.Size = __u2(1, 0, 0, __header_height)
			end

			local __finish_tw: any = __tw_b or __tw_c
			if __finish_tw == nil then
				__finalize_collapse()
			elseif __finish_tw.Completed ~= nil then
				local __ps: any = __finish_tw.PlaybackState
				if __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__finalize_collapse()
				else
					local __once_fn: any = __finish_tw.Completed.Once
					if __type(__once_fn) == "function" then
						__once_fn(__finish_tw.Completed, __finalize_collapse)
					end
					__task_delay(__dur + 0.06, __finalize_collapse)
				end
			else
				__task_delay(__dur + 0.06, __finalize_collapse)
			end
		end
	end

	local function __resize(self: __module_api, animate: boolean?): ()
		local __s: any = self
		if __s.AlwaysOpen == true or __s.always_open == true then
			__s.Expanded = true
			__s.expanded = true
		end
		if not __s.Expanded then
			return
		end
		local __height: number = __content_height()
		if
			__body.Visible
			and __math_abs(__height - __size_state.last_h) < 1
			and __math_abs(__body.Size.Y.Offset - __height) < 1
			and __math_abs(__card.Size.Y.Offset - (__header_height + __height)) < 1
		then
			return
		end
		__size_state.token += 1
		__apply_size(__height, animate, false, __size_state.token, 0.3)
	end

	__self.Resize = __resize
	__self.resize = __resize

	__util.__connect(__list_layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
		if __size_state.queued then
			return
		end
		__size_state.queued = true
		__task_defer(function()
			__size_state.queued = false
			if __card.Parent ~= nil then
				__resize(__self, true)
			end
		end)
	end)

	local function __set_expanded_core(self: __module_api, state: boolean, animate: boolean?): ()
		local __s: any = self
		local __target_state: boolean = state == true
		if __s.AlwaysOpen == true or __s.always_open == true then
			__target_state = true
		end
		if #__content:GetChildren() <= 2 then
			__target_state = false
		end
		__s.Expanded = __target_state
		__s.expanded = __target_state

		local __height: number = if __target_state then __content_height() else 0
		local __hide_on_done: boolean = not __target_state
		if
			__body.Visible == (not __hide_on_done)
			and __math_abs(__height - __size_state.last_h) < 1
			and __math_abs(__body.Size.Y.Offset - __height) < 1
			and __math_abs(__card.Size.Y.Offset - (__header_height + __height)) < 1
		then
			return
		end
		__size_state.token += 1
		__apply_size(__height, animate, __hide_on_done, __size_state.token, 0.34)
	end

	local function __set_expanded(self: __module_api, state: boolean, animate: boolean?): ()
		local __s: any = self
		if __s.AlwaysOpen == true or __s.always_open == true then
			__set_expanded_core(self, true, animate)
			return
		end
		__set_expanded_core(self, state, animate)
	end

	__self.SetExpanded = __set_expanded
	__self.set_expanded = __set_expanded

	local __switch: Frame? = nil
	local __knob: Frame? = nil
	local __bell: any = nil

	if __toggleable then
		if __has_control_row then
			local __header_divider: Frame = __util.__create("Frame", {
				Position = __u2(0, 13, 0, __header_top),
				Size = __u2(1, -26, 0, 1),
				BackgroundTransparency = 0.6,
				BorderSizePixel = 0,
				Parent = __header,
			}) :: Frame
			__bind_theme(__header_divider, "BackgroundColor3", "border")
		end

		local __controls: Frame = __util.__create("Frame", {
			AnchorPoint = __v2(1, 0.5),
			Position = __u2(1, -13, 0, __control_y),
			Size = __u2_off(0, 20),
			AutomaticSize = __enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Parent = __header,
		}, { __util.__flex_row(9) }) :: Frame

		if __has_bell and __flag ~= nil then
			local __attach_bell: any = __binds.__attach_bell or __binds.attach_bell
			if __type(__attach_bell) == "function" then
				__bell = __attach_bell({
					Parent = __controls,
					LayoutOrder = 1,
					Flag = __flag,
					Size = 14,
				})
			end
		end

		local __switch_inst: Frame = __util.__create("Frame", {
			Size = __u2_off(34, 18),
			BackgroundTransparency = 0.45,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			Parent = __controls,
		}, {
			__pill_corner(),
			__util.__stroke("border", 1, 0.2),
		}) :: Frame
		__bind_theme_dynamic(__switch_inst, "BackgroundColor3", function(): Color3
			return if __self.Enabled == true then __theme_get("accent") else __theme_get("surface_alt")
		end, "surface_alt")
		__switch = __switch_inst

		local __knob_inst: Frame = __util.__create("Frame", {
			AnchorPoint = __v2(0, 0.5),
			Position = __u2(0, 3, 0.5, 0),
			Size = __u2_off(12, 12),
			BorderSizePixel = 0,
			Parent = __switch_inst,
		}, { __pill_corner() }) :: Frame
		__bind_theme_dynamic(__knob_inst, "BackgroundColor3", function(): Color3
			return if __self.Enabled == true then __theme_get("background") else __theme_get("muted")
		end, "muted")
		__knob = __knob_inst

		local __switch_hit: TextButton = __util.__create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			AnchorPoint = __v2(0.5, 0.5),
			Position = __u2_scl(0.5, 0.5),
			Size = __u2(1, __core.env.mobile and 24 or 12, 1, __core.env.mobile and 18 or 8),
			Parent = __switch_inst,
		}) :: TextButton

		__util.__connect(__switch_hit.MouseButton1Click, function()
			__self:SetEnabled(not __self.Enabled)
		end)
	end

	local function __set_enabled(
		self: __module_api,
		state: boolean,
		skip_callback: boolean?,
		instant: boolean?
	): ()
		local __next_state: boolean = state == true
		local __s: any = self
		__s.Enabled = __next_state
		__s.enabled = __next_state
		__set_flag(__flag, __next_state)

		local __is_instant: boolean = instant == true
		local __sw_bg: Color3 = __next_state and __theme_get("accent") or __theme_get("surface_alt")
		local __sw_tr: number = __next_state and 0.05 or 0.45
		local __knob_pos: UDim2 = __next_state and __u2(1, -15, 0.5, 0) or __u2(0, 3, 0.5, 0)
		local __knob_bg: Color3 = __next_state and __theme_get("background") or __theme_get("muted")
		local __stroke_col: Color3 = __next_state and __theme_get("accent") or __theme_get("border")
		local __stroke_tr: number = __next_state and 0.55 or 0.3
		local __title_col: Color3 = (__next_state or not __toggleable) and __theme_get("text") or __theme_get("sub_text")

		if __is_instant then
			if __switch ~= nil and __knob ~= nil then
				__switch.BackgroundColor3 = __sw_bg
				__switch.BackgroundTransparency = __sw_tr
				__knob.Position = __knob_pos
				__knob.BackgroundColor3 = __knob_bg
			end
			if __stroke ~= nil then
				__stroke.Color = __stroke_col
				__stroke.Transparency = __stroke_tr
			end
			__title_label.TextColor3 = __title_col
		else
			if __switch ~= nil and __knob ~= nil then
				__util.__tween(__switch, {
					BackgroundColor3 = __sw_bg,
					BackgroundTransparency = __sw_tr,
				}, 0.26)
				__util.__tween(__knob, {
					Position = __knob_pos,
					BackgroundColor3 = __knob_bg,
				}, 0.32)
			end
			if __stroke ~= nil then
				__util.__tween(__stroke, {
					Color = __stroke_col,
					Transparency = __stroke_tr,
				}, 0.3)
			end
			__util.__tween(__title_label, {
				TextColor3 = __title_col,
			}, 0.26)
		end

		if __toggleable then
			__set_expanded(self, true, not instant)
		end

		if not skip_callback then
			if __callback ~= nil then
				__task_spawn(__callback, __next_state)
			end
			if __bell ~= nil then
				local __announce_fn: any = __bell.announce or __bell.Announce
				if __type(__announce_fn) == "function" then
					__announce_fn(__title_str, __next_state)
				else
					local __is_on_fn: any = __bell.is_enabled or __bell.IsEnabled or __bell.is_on or __bell.IsOn
					if __type(__is_on_fn) == "function" and __is_on_fn() == true then
						local __notify: any = __core.notify
						local __push_fn: any = __notify.__push or __notify.push
						if __type(__push_fn) == "function" then
							__push_fn({
								Title = __title_str,
								Text = __next_state and "Enabled" or "Disabled",
								Type = __next_state and "success" or "info",
								Duration = 2.5,
							})
						end
					end
				end
			end
		end
	end

	local function __get_enabled(self: __module_api): boolean
		return (self :: any).Enabled == true
	end

	__self.SetEnabled = __set_enabled
	__self.set_enabled = __set_enabled
	__self.Get = __get_enabled
	__self.get = __get_enabled

	if __has_control_row and __flag ~= nil then
		if __key_opt ~= nil then
			local __key_store: string = __flag .. "__key"
			if __core.state.saved[__key_store] == nil then
				local __to_kc: any = __util.__to_key_code or __util.to_key_code
				local __resolved_key: any = if __type(__to_kc) == "function" then __to_kc(__key_opt) else __key_opt
				if __resolved_key ~= nil then
					__core.state.saved[__key_store] = __resolved_key
				end
			end
		end

		local __attach_kb: any = __binds.__attach_keybind or __binds.attach_keybind
		if __type(__attach_kb) == "function" then
			__attach_kb({
				Parent = __header,
				Host = __header,
				AnchorPoint = __v2(0, 0.5),
				Position = __u2(0, 13, 0, __control_y),
				Flag = __flag,
				Label = __title_str,
				MaxWidth = 84,
				OnPress = function()
					__set_enabled(__self, not __self.Enabled)
				end,
			})
		end
	end

	__util.__connect(__header.MouseButton1Click, function()
		if not __toggleable then
			return
		end
		__set_enabled(__self, not __self.Enabled)
	end)

	__util.__hover(__header, function()
		if __core.window.dragging == true then
			return
		end
		if not __self.Enabled and __stroke ~= nil then
			__util.__tween(__stroke, { Color = __theme_get("muted"), Transparency = 0.55 }, 0.18)
		end
		__util.__tween(__title_label, { TextColor3 = __theme_get("text") }, 0.18)
	end, function()
		if __core.window.dragging == true then
			return
		end
		if not __self.Enabled then
			if __stroke ~= nil then
				__util.__tween(__stroke, { Color = __theme_get("border"), Transparency = 0.3 }, 0.22)
			end
			if __toggleable then
				__util.__tween(__title_label, { TextColor3 = __theme_get("sub_text") }, 0.22)
			end
		end
	end)

	local __initial_state: boolean = __pick_field(__cfg, "Default", "default") == true
	if __flag ~= nil and __core.state.saved[__flag] ~= nil then
		__initial_state = __core.state.saved[__flag] == true
	end
	__set_enabled(__self, __initial_state, true, true)
	if __expanded_opt == true and not __self.Expanded then
		__set_expanded(__self, true, false)
	end
	if __self.Enabled and __callback ~= nil then
		__task_spawn(__callback, true)
	end

	local __tab_modules: { __module_api }? = __tab_any.Modules or __tab_any.modules
	if __type(__tab_modules) == "table" then
		__table_insert(__tab_modules :: { __module_api }, __self)
	end

	return __self :: __module_api
end

local __mod_factory: __module_factory = __core.module
local __mod_any: any = __mod_factory
__mod_any.__create = __create_module
__mod_any.create = __create_module
__mod_any.Create = __create_module

return __mod_factory
