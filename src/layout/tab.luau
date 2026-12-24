--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __layout_metrics = __types.__layout_metrics
type __tab_config = __types.__tab_config
type __tab_api = __types.__tab_api
type __tab_factory = __types.__tab_factory
type __module_config = __types.__module_config
type __module_api = __types.__module_api
type __window_api = __types.__window_api

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __layout: __layout_metrics = __core.layout

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __enum = __stdlib.enum
local __ipairs = __stdlib.ipairs
local __pcall = __stdlib.pcall
local __string_format = __stdlib.string.format
local __string_gsub = __stdlib.string.gsub
local __string_lower = __stdlib.string.lower
local __table_clone = __stdlib.table.clone
local __table_insert = __stdlib.table.insert
local __table_sort = __stdlib.table.sort
local __task_defer = __stdlib.task.defer
local __tostring = __stdlib.tostring
local __type = __stdlib.type

local __section_methods: { { string } } = {
	{ "Toggle", "toggle" },
	{ "Slider", "slider" },
	{ "Dropdown", "dropdown" },
	{ "Keybind", "keybind" },
	{ "Input", "input" },
	{ "Textbox", "textbox" },
	{ "TextBox", "text_box" },
	{ "Button", "button" },
	{ "Colorpicker", "colorpicker" },
	{ "ColorPicker", "color_picker" },
	{ "Paragraph", "paragraph" },
	{ "Divider", "divider" },
}

local function __slug(__raw: string): string
	local __out: string = __string_gsub(__string_lower(__raw), "[^%w_]", "_")
	return __out
end

local function __theme_get(key: string): Color3
	local __theme: any = __core.theme
	if __theme.__get ~= nil then
		return __theme.__get(key)
	end
	return __theme.palette[key]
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
	local __util: any = __core.util
	if __util.__bind_theme ~= nil then
		__util.__bind_theme(inst, prop, fallback_key)
	elseif __theme.__bind ~= nil then
		__theme.__bind(inst, prop, fallback_key)
	elseif __theme.bind ~= nil then
		__theme.bind(inst, prop, fallback_key)
	end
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

local function __indicator_position(window: __window_api, tab: __tab_api): UDim2
	local __win: any = window
	local __tabs: { __tab_api }? = __win.Tabs or __win.tabs
	local __pad: number = __layout.tab_pad
	if __type(__tabs) ~= "table" then
		return __u2_off(__pad, __pad)
	end

	local __sorted: { __tab_api } = {}
	for _, __entry in __ipairs(__tabs :: { __tab_api }) do
		__table_insert(__sorted, __entry)
	end
	__table_sort(__sorted, function(a: __tab_api, b: __tab_api): boolean
		local __btn_a: any = (a :: any).Button or (a :: any).button
		local __btn_b: any = (b :: any).Button or (b :: any).button
		local __ord_a: number = (__btn_a ~= nil and __btn_a.LayoutOrder) or 0
		local __ord_b: number = (__btn_b ~= nil and __btn_b.LayoutOrder) or 0
		return __ord_a < __ord_b
	end)

	local __offset_y: number = __pad
	local __step: number = __layout.tab_h + __layout.tab_gap
	for _, __entry in __ipairs(__sorted) do
		if __entry == tab then
			return __u2_off(__pad, __offset_y)
		end
		__offset_y += __step
	end

	return __u2_off(__pad, __pad)
end

local function __slide_indicator(window: __window_api, tab: __tab_api, animate: boolean?): ()
	local __win: any = window
	local __indicator: Frame? = __win.Indicator or __win.indicator
	if __indicator == nil or tab == nil then
		return
	end

	local __util: any = __core.util
	local __target: UDim2 = __indicator_position(window, tab)
	__indicator.Visible = true
	__indicator.Size = __u2(1, -(__layout.tab_pad * 2), 0, __layout.tab_h)

	local __prev_tween: Tween? = __win.TabIndicatorTween or __win.tab_indicator_tween
	if __prev_tween ~= nil then
		__pcall(__prev_tween.Cancel, __prev_tween)
		__win.TabIndicatorTween = nil
		__win.tab_indicator_tween = nil
	end

	if not animate then
		__indicator.Position = __target
		return
	end

	local __tween: Tween? = __util.__tween(
		__indicator,
		{ Position = __target },
		__layout.tab_indicator_slide
	)
	__win.TabIndicatorTween = __tween
	__win.tab_indicator_tween = __tween
end

local function __create_tab(window: __window_api, config: __tab_config?): __tab_api
	local __util: any = __core.util
	local __page_factory: any = __core.page
	local __win: any = window
	local __cfg: { [string]: any } = (config or {}) :: { [string]: any }

	local __tabs: { __tab_api } = __win.Tabs or __win.tabs
	if __type(__tabs) ~= "table" then
		__tabs = {}
		__win.Tabs = __tabs
		__win.tabs = __tabs
	end

	local __title_raw: any = __pick_field(__cfg, "Title", "title", "Name", "name")
	local __title: string = if __title_raw ~= nil then __tostring(__title_raw) else "Tab"
	local __icon: any = __pick_field(__cfg, "Icon", "icon")
	local __internal: boolean = __pick_field(__cfg, "Internal", "internal") == true
	local __order_opt: any = __pick_field(__cfg, "LayoutOrder", "layout_order")
	local __on_select_raw: any = __pick_field(__cfg, "OnSelect", "on_select")
	local __on_select: ((tab: __tab_api) -> ())? = if __type(__on_select_raw) == "function"
		then __on_select_raw
		else nil
	local __index: number = #__tabs + 1
	local __layout_order: number = if __type(__order_opt) == "number"
		then (__order_opt :: number)
		else (__internal and 9999 or __index)
	local __modules: { __module_api } = {}

	local __tab_holder: Instance = __win.TabHolder or __win.tab_holder
	local __content_host: Instance = __win.Content or __win.content

	local __button: TextButton = __util.__create("TextButton", {
		Name = "Tab",
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __layout.tab_h),
		BackgroundTransparency = 1,
		ZIndex = 2,
		LayoutOrder = __layout_order,
		Parent = __tab_holder,
	}) :: TextButton

	local __row: Frame = __util.__create("Frame", {
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		Parent = __button,
	}, {
		__util.__flex_row(9),
		__util.__padding(0, 0, 12, 12),
	}) :: Frame

	local __glyph: ImageLabel? = nil
	if __icon ~= nil and __icon ~= "" then
		__glyph = __util.__image({
			Image = __icon,
			Size = __u2_off(15, 15),
			ImageTransparency = 0.35,
			LayoutOrder = 1,
			Parent = __row,
		}) :: ImageLabel
	end

	local __text_props: { [string]: any } = {
		Text = __title,
		TextSize = 12.5,
		TextXAlignment = __enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		AutoLocalize = false,
		AutomaticSize = __enum.AutomaticSize.X,
		Size = __u2(0, 0, 1, 0),
		LayoutOrder = 2,
		Parent = __row,
	}
	if __util.__font ~= nil then
		__text_props.FontFace = __util.__font(__layout.weight.Medium)
	end
	local __text: TextLabel = __util.__create("TextLabel", __text_props) :: TextLabel

	local __page_ctor: any = __page_factory.__create or __page_factory.create
	local __page: Frame, __scroller: ScrollingFrame, __left: Frame, __right: Frame =
		__page_ctor(nil)

	local __self: any = {
		Window = window,
		window = window,
		Title = __title,
		title = __title,
		Modules = __modules,
		modules = __modules,
		Index = __index,
		index = __index,
		Internal = __internal,
		internal = __internal,
		OnSelect = __on_select,
		on_select = __on_select,
		Button = __button,
		button = __button,
		Glyph = __glyph,
		glyph = __glyph,
		Text = __text,
		text = __text,
		Page = __page,
		page = __page,
		Scroller = __scroller,
		scroller = __scroller,
		Left = __left,
		left = __left,
		Right = __right,
		right = __right,
	}

	if __glyph ~= nil then
		__bind_theme_dynamic(__glyph, "ImageColor3", function(): Color3
			local __active: any = __win.ActiveTab or __win.active_tab
			return if __active == __self then __theme_get("accent") else __theme_get("sub_text")
		end, "sub_text")
	end

	__bind_theme_dynamic(__text, "TextColor3", function(): Color3
		local __active: any = __win.ActiveTab or __win.active_tab
		return if __active == __self then __theme_get("text") else __theme_get("sub_text")
	end, "sub_text")

	local function __sync_indicator(self: __tab_api, animate: boolean?): ()
		local __active: any = __win.ActiveTab or __win.active_tab
		if __active ~= self then
			return
		end
		__slide_indicator(window, self, animate == true)
	end

	local function __select_tab(self: __tab_api, instant: boolean?): ()
		local __env_mod: any = __core.env
		if __env_mod ~= nil then
			local __cap_fn: any = __env_mod.__ensure_plugin_cap or __env_mod.ensure_plugin_cap
			if __type(__cap_fn) == "function" then
				__cap_fn(false)
			end
		end
		local __search_box: TextBox? = __win.SearchBox or __win.search_box
		if __search_box ~= nil and __search_box.Text ~= "" then
			__search_box.Text = ""
		end

		local __previous: any = __win.ActiveTab or __win.active_tab
		if __previous == self then
			if __page.Parent ~= __content_host then
				__page.Parent = __content_host
			end
			__page.Visible = true
			return
		end
		__win.ActiveTab = self
		__win.active_tab = self

		local __animate: boolean = instant ~= true

		if __previous ~= nil then
			local __prev_page: Frame? = __previous.Page or __previous.page
			local __prev_text: TextLabel? = __previous.Text or __previous.text
			local __prev_glyph: ImageLabel? = __previous.Glyph or __previous.glyph

			if __prev_page ~= nil then
				__prev_page.Visible = false
				__prev_page.Parent = nil
			end
			if __animate then
				if __prev_text ~= nil then
					__util.__tween(__prev_text, { TextColor3 = __theme_get("sub_text") }, 0.2)
				end
				if __prev_glyph ~= nil then
					__util.__tween(__prev_glyph, {
						ImageColor3 = __theme_get("sub_text"),
						ImageTransparency = 0.35,
					}, 0.2)
				end
			else
				if __prev_text ~= nil then
					__prev_text.TextColor3 = __theme_get("sub_text")
				end
				if __prev_glyph ~= nil then
					__prev_glyph.ImageColor3 = __theme_get("sub_text")
					__prev_glyph.ImageTransparency = 0.35
				end
			end
		end

		if __page.Parent ~= __content_host then
			__page.Parent = __content_host
		end
		__page.Visible = true
		if __animate then
			__page.Position = __u2_off(0, 8)
			__util.__tween(__page, { Position = __u2_off(0, 0) }, 0.22)
			__util.__tween(__text, { TextColor3 = __theme_get("text") }, 0.22)
			if __glyph ~= nil then
				__util.__tween(__glyph, {
					ImageColor3 = __theme_get("accent"),
					ImageTransparency = 0,
				}, 0.22)
			end
		else
			__page.Position = __u2_off(0, 0)
			__text.TextColor3 = __theme_get("text")
			if __glyph ~= nil then
				__glyph.ImageColor3 = __theme_get("accent")
				__glyph.ImageTransparency = 0
			end
		end

		__sync_indicator(self, __animate and __previous ~= nil)
		for _, __mod in __ipairs(__modules) do
			local __mod_any: any = __mod
			local __is_exp: boolean = __mod_any.Expanded == true or __mod_any.expanded == true
			local __is_ao: boolean = __mod_any.AlwaysOpen == true or __mod_any.always_open == true
			if __is_exp then
				local __res_fn: any = __mod_any.Resize or __mod_any.resize
				if __type(__res_fn) == "function" then
					__res_fn(__mod, false)
				end
			elseif __is_ao then
				local __set_exp: any = __mod_any.SetExpanded or __mod_any.set_expanded
				if __type(__set_exp) == "function" then
					__set_exp(__mod, true, false)
				end
			end
		end
		local __select_cb: any = __self.OnSelect or __self.on_select or __on_select
		if __type(__select_cb) == "function" then
			__pcall(__select_cb, self)
		end
	end

	local function __create_module(self: __tab_api, mod_config: __module_config?): __module_api
		local __mod_factory: any = __core.module
		local __ctor_fn: any = __mod_factory.__create or __mod_factory.create
		return __ctor_fn(self, mod_config or {})
	end

	local function __create_section(self: __tab_api, section_options: { [string]: any }?): { [string]: any }
		local __opts: { [string]: any } = if __type(section_options) == "table"
			then (section_options :: { [string]: any })
			else {}
		local __sec_title_raw: any = __pick_field(__opts, "Title", "title", "Name", "name")
		local __sec_title: string = if __sec_title_raw ~= nil then __tostring(__sec_title_raw) else "Section"
		local __sec_side: any = __pick_field(__opts, "Side", "side") or "Left"
		local __sec_col: any = __pick_field(__opts, "Column", "column")
		local __sec_toggleable: boolean = __pick_field(__opts, "Toggleable", "toggleable") == true
		local __sec_always_open: boolean = __pick_field(__opts, "AlwaysOpen", "always_open") ~= false
		local __auto_flag: boolean = __pick_field(__opts, "AutoFlag", "auto_flag") ~= false
		local __prefix_raw: any = __pick_field(__opts, "FlagPrefix", "flag_prefix")
			or __win.SectionFlagPrefix
			or __win.section_flag_prefix
		local __flag_prefix: string = if __type(__prefix_raw) == "string" and __prefix_raw ~= ""
			then __prefix_raw
			else "sec"
		local __sec_slug: string = __slug(__sec_title)

		local __mod_cfg: { [string]: any } = {
			Title = __sec_title,
			Side = __sec_side,
			Column = __sec_col,
			Toggleable = __sec_toggleable,
			AlwaysOpen = __sec_always_open,
		}
		local __mod: __module_api = __create_module(self, __mod_cfg :: any)
		local __mod_any: any = __mod

		local function __map_cfg(__raw_cfg: any): { [string]: any }
			local __mapped: { [string]: any } = if __type(__raw_cfg) == "table"
				then __table_clone(__raw_cfg)
				else {}
			if __mapped.Title == nil then
				local __n: any = __pick_field(__mapped, "title", "Name", "name")
				if __n ~= nil then
					__mapped.Title = __n
				end
			end
			if __mapped.MaxVisible == nil then
				local __mv: any = __pick_field(
					__mapped,
					"max_visible",
					"Maximum_options",
					"maximum_options",
					"MaximumOptions"
				)
				if __mv ~= nil then
					__mapped.MaxVisible = __mv
				end
			end
			if __auto_flag and __mapped.Flag == nil and __mapped.flag == nil and __mapped.Title ~= nil then
				__mapped.Flag = __string_format("%s_%s_%s", __flag_prefix, __sec_slug, __slug(__tostring(__mapped.Title)))
			end
			return __mapped
		end

		local __section: { [string]: any } = {
			Module = __mod,
			module = __mod,
		}

		for _, __pair in __ipairs(__section_methods) do
			local __pascal_name: string = __pair[1]
			local __snake_name: string = __pair[2]
			local __target_fn: any = __mod_any[__pascal_name] or __mod_any[__snake_name]
			if __type(__target_fn) == "function" then
				local function __wrapper(_sec: any, __cfg_arg: any): any
					return __target_fn(__mod, __map_cfg(__cfg_arg))
				end
				__section[__pascal_name] = __wrapper
				__section[__snake_name] = __wrapper
			end
		end

		local function __sec_label(_sec: any, __text_arg: any): any
			return __mod:Label(__text_arg)
		end
		__section.Label = __sec_label
		__section.label = __sec_label

		return __section
	end

	__self.Select = __select_tab
	__self.select = __select_tab
	__self.SyncIndicator = __sync_indicator
	__self.sync_indicator = __sync_indicator
	__self.Module = __create_module
	__self.module = __create_module
	__self.CreateModule = __create_module
	__self.create_module = __create_module
	__self.Section = __create_section
	__self.section = __create_section

	__util.__connect(__button.MouseButton1Click, function()
		__select_tab(__self)
	end)

	__util.__hover(__button, function()
		if __core.window.dragging == true then
			return
		end
		if (__win.ActiveTab or __win.active_tab) ~= __self then
			__util.__tween(__text, { TextColor3 = __theme_get("text") }, 0.16)
			if __glyph ~= nil then
				__util.__tween(__glyph, { ImageTransparency = 0.1 }, 0.16)
			end
		end
	end, function()
		if __core.window.dragging == true then
			return
		end
		if (__win.ActiveTab or __win.active_tab) ~= __self then
			__util.__tween(__text, { TextColor3 = __theme_get("sub_text") }, 0.2)
			if __glyph ~= nil then
				__util.__tween(__glyph, { ImageTransparency = 0.35 }, 0.2)
			end
		end
	end)

	__table_insert(__tabs, __self)

	local __current_active: any = __win.ActiveTab or __win.active_tab
	if not __internal
		and (__current_active == nil or __current_active.Internal == true or __current_active.internal == true)
	then
		__select_tab(__self, true)
	end

	__task_defer(function()
		if not __win._destroying and (__win.ActiveTab or __win.active_tab) == __self then
			__sync_indicator(__self, false)
		end
	end)

	return __self :: __tab_api
end

local __tab_mod: __tab_factory = __core.tab
local __tab_any: any = __tab_mod
__tab_any.__indicator_position = __indicator_position
__tab_any.indicator_position = __indicator_position
__tab_any.IndicatorPosition = __indicator_position
__tab_any.__slide_indicator = __slide_indicator
__tab_any.slide_indicator = __slide_indicator
__tab_any.SlideIndicator = __slide_indicator
__tab_any.__create = __create_tab
__tab_any.create = __create_tab
__tab_any.Create = __create_tab

return __tab_mod
