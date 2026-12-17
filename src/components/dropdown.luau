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
	picked: boolean,
}

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __enum = __stdlib.enum

local function __normalize_multi(
	__raw: any,
	__prev_order: { string }?,
	__options: { string }?
): ({ [string]: boolean }, { string })
	local __set: { [string]: boolean } = {}
	local __order: { string } = {}
	local __raw_type: string = __stdlib.type(__raw)
	if __raw_type == "string" then
		if __raw ~= "" then
			__set[__raw] = true
			__order[1] = __raw
		end
	elseif __raw_type == "table" then
		local __tbl: { [any]: any } = __raw
		if #__tbl > 0 then
			for _, __item in __stdlib.ipairs(__tbl) do
				if __item ~= nil and not __set[__item] then
					__set[__item] = true
					__stdlib.table.insert(__order, __item)
				end
			end
		else
			if __prev_order ~= nil then
				for _, __existing in __stdlib.ipairs(__prev_order) do
					if __tbl[__existing] and not __set[__existing] then
						__set[__existing] = true
						__stdlib.table.insert(__order, __existing)
					end
				end
			end
			if __options ~= nil then
				for _, __opt in __stdlib.ipairs(__options) do
					if __tbl[__opt] and not __set[__opt] then
						__set[__opt] = true
						__stdlib.table.insert(__order, __opt)
					end
				end
			end
			for __item, __on in __stdlib.pairs(__tbl) do
				if __on and not __set[__item] then
					__set[__item] = true
					__stdlib.table.insert(__order, __item)
				end
			end
		end
	end
	return __set, __order
end

local function __ensure_cap(): ()
	local __fn = __core.env.__ensure_plugin_cap
	if __fn ~= nil then
		__fn(false)
	end
end

local function __disconnect_list(__conns: { RBXScriptConnection }): ()
	if #__conns == 0 then
		return
	end
	local __disc = __core.util.__disconnect
	if __disc ~= nil then
		for __idx = 1, #__conns do
			__disc(__conns[__idx])
		end
		__stdlib.table.clear(__conns)
		return
	end
	local __drop: { [RBXScriptConnection]: boolean } = {}
	for _, __conn in __stdlib.ipairs(__conns) do
		__drop[__conn] = true
		__stdlib.pcall(__conn.Disconnect, __conn)
	end
	__stdlib.table.clear(__conns)
	local __all_conns: { RBXScriptConnection } = __core.state.connections
	for __idx = #__all_conns, 1, -1 do
		if __drop[__all_conns[__idx]] then
			__stdlib.table.remove(__all_conns, __idx)
		end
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
	local __max_visible_raw: any = __util.__pick(
		__cfg,
		"MaxVisible",
		"max_visible",
		"Maximum_options",
		"maximum_options",
		"MaximumOptions"
	)
	local __max_visible: number = __stdlib.tonumber(__max_visible_raw) or 6
	local __has_search: boolean = __util.__pick(__cfg, "Search", "search") == true
	local __search_ph_raw: any = __util.__pick(__cfg, "SearchPlaceholder", "search_placeholder")
	local __search_placeholder: string = if __stdlib.type(__search_ph_raw) == "string" and __search_ph_raw ~= ""
		then __search_ph_raw
		else "Search..."
	local __lazy: boolean = __util.__pick(__cfg, "Lazy", "lazy") == true
	local __max_render_num: number? = __stdlib.tonumber(__util.__pick(__cfg, "MaxRender", "max_render"))
	local __max_render: number? = if __max_render_num ~= nil and __max_render_num > 0
		then __max_render_num
		else nil
	local __on_open_raw: any = __util.__pick(__cfg, "OnOpen", "on_open")
	local __on_open: (() -> ())? = if __stdlib.type(__on_open_raw) == "function" then __on_open_raw else nil
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __keybind_opt: any = __util.__pick(__cfg, "Keybind", "keybind")
	local __notify_opt: any = __util.__pick(__cfg, "Notify", "notify")
	local __callback: ((value: any) -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __on_resize: (() -> ())? = __util.__pick(__cfg, "OnResize", "on_resize")

	local __has_flag: boolean = __stdlib.type(__flag) == "string" and __flag ~= ""
	local __selection: any
	local __selection_order: { string } = {}
	if __multi then
		__selection, __selection_order = __normalize_multi(__default_raw, nil, __options)
	else
		__selection = __default_raw
	end
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		local __saved_val: any = __core.state.saved[__flag :: string]
		if __multi then
			__selection, __selection_order = __normalize_multi(__saved_val, nil, __options)
		else
			__selection = __saved_val
		end
	end

	local __root: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __ctor.u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	}, {
		__util.__list(5),
	})

	local __title_row: Frame = __util.__create("Frame", {
		Size = __ctor.u2(1, 0, 0, 14),
		BackgroundTransparency = 1,
		Parent = __root,
	}, {
		__util.__flex_row(6),
	})

	__util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		TextTruncate = __enum.TextTruncate.AtEnd,
		Size = __ctor.u2(0, 0, 1, 0),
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
		Size = __ctor.u2(1, 0, 0, __core.layout.field_h),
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
		TextTruncate = __enum.TextTruncate.AtEnd,
		Size = __ctor.u2(1, -18, 1, 0),
		Parent = __box,
	})

	local __arrow: ImageLabel = __util.__image({
		Image = "chevronDown",
		Size = __ctor.u2_off(12, 12),
		AnchorPoint = __ctor.v2(1, 0.5),
		Position = __ctor.u2(1, 0, 0.5, 0),
		ColorKey = "muted",
		Parent = __box,
	})

	local __drawer: Frame = __util.__create("Frame", {
		Size = __ctor.u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		Parent = __root,
	})

	local __search_box: TextBox? = nil
	if __has_search then
		local __search_wrap: Frame = __util.__create("Frame", {
			Size = __ctor.u2(1, 0, 0, 24),
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			Parent = __drawer,
		}, {
			__util.__corner(6),
			__util.__stroke("border", 1, 0.3),
		})
		__util.__bind_theme(__search_wrap, "BackgroundColor3", "surface_alt")

		__util.__image({
			Image = "search",
			Size = __ctor.u2_off(11, 11),
			AnchorPoint = __ctor.v2(0, 0.5),
			Position = __ctor.u2(0, 8, 0.5, 0),
			ImageTransparency = 0.2,
			ColorKey = "muted",
			Parent = __search_wrap,
		})

		local __sb: TextBox = __util.__create("TextBox", {
			Text = "",
			PlaceholderText = __search_placeholder,
			ClearTextOnFocus = false,
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			TextWrapped = false,
			TextTruncate = __enum.TextTruncate.AtEnd,
			FontFace = __util.__font(__core.layout.weight.Medium),
			TextSize = 11,
			TextXAlignment = __enum.TextXAlignment.Left,
			Position = __ctor.u2(0, 24, 0, 0),
			Size = __ctor.u2(1, -30, 1, 0),
			Parent = __search_wrap,
		})
		__util.__bind_theme(__sb, "TextColor3", "text")
		__util.__bind_theme(__sb, "PlaceholderColor3", "muted")
		__search_box = __sb
	end

	local __scroller: ScrollingFrame = __util.__create("ScrollingFrame", {
		Position = __ctor.u2_off(0, if __has_search then 28 else 0),
		Size = __ctor.u2(1, 0, 1, if __has_search then -28 else 0),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0.4,
		AutomaticCanvasSize = __enum.AutomaticSize.Y,
		CanvasSize = __ctor.u2(),
		ScrollingDirection = __enum.ScrollingDirection.Y,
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
	local __row_conns: { RBXScriptConnection } = {}
	local __row_keybinds: { any } = {}
	local __option_set: { [any]: boolean } = {}
	local __search_query: string = ""
	local __open: boolean = false
	local __open_token: number = 0
	local __rows_dirty: boolean = true
	local __rendered_count: number = 0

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
			return __stdlib.type(__map) == "table" and __map[__item] == true
		end
		return __controller.Value == __item
	end

	local function __visible_count(): number
		if __max_render ~= nil then
			return __rendered_count
		end
		if not __has_search or __search_query == "" then
			return #(__controller.Options or {})
		end
		local __count: number = 0
		for _, __row in __stdlib.pairs(__rows) do
			if __row.frame.Visible then
				__count += 1
			end
		end
		return __count
	end

	local function __update_display_text(): ()
		local __opts: { string } = __controller.Options or {}
		if __multi then
			local __picked: { string } = {}
			local __map: any = __controller.Value
			if #__selection_order > 0 then
				for _, __item in __stdlib.ipairs(__selection_order) do
					if __stdlib.type(__map) == "table" and __map[__item] then
						__stdlib.table.insert(__picked, __stdlib.tostring(__item))
					end
				end
			else
				for _, __item in __stdlib.ipairs(__opts) do
					if __stdlib.type(__map) == "table" and __map[__item] then
						__stdlib.table.insert(__picked, __stdlib.tostring(__item))
					end
				end
			end
			__display.Text = if #__picked > 0 then __stdlib.table.concat(__picked, ", ") else "None"
			__display.TextColor3 = if #__picked > 0 then __theme.__get("text") else __theme.__get("muted")
		else
			__display.Text = if __controller.Value ~= nil then __stdlib.tostring(__controller.Value) else "None"
			__display.TextColor3 = if __controller.Value ~= nil then __theme.__get("text") else __theme.__get("muted")
		end
	end

	local function __refresh_display(__animate: boolean?): ()
		__ensure_cap()
		__update_display_text()

		local __text_col: Color3 = __theme.__get("text")
		local __sub_col: Color3 = __theme.__get("sub_text")
		local __accent_col: Color3 = __theme.__get("accent")
		local __use_tween: boolean = (__animate ~= false) and __open
		local __bind_each: boolean = __max_render == nil
		for __item, __row in __stdlib.pairs(__rows) do
			local __picked: boolean = __is_picked(__item)
			if not __bind_each then
				if __row.frame.BackgroundColor3 ~= __accent_col then
					__row.frame.BackgroundColor3 = __accent_col
				end
				if __row.tick.ImageColor3 ~= __accent_col then
					__row.tick.ImageColor3 = __accent_col
				end
			end
			if __row.picked ~= __picked then
				__row.picked = __picked
				local __t_col: Color3 = if __picked then __text_col else __sub_col
				local __bg_tr: number = if __picked then 0.86 else 1
				local __tk_tr: number = if __picked then 0 else 1
				if __use_tween and __row.frame.Visible then
					__util.__tween(__row.text, { TextColor3 = __t_col }, 0.16)
					__util.__tween(__row.frame, { BackgroundTransparency = __bg_tr }, 0.16)
					__util.__tween(__row.tick, { ImageTransparency = __tk_tr }, 0.16)
				else
					__row.text.TextColor3 = __t_col
					__row.frame.BackgroundTransparency = __bg_tr
					__row.tick.ImageTransparency = __tk_tr
				end
			end
		end
	end

	local function __drawer_height(): number
		local __count: number = __stdlib.math.min(__visible_count(), __max_visible)
		local __list_h: number = if __count == 0
			then 30
			else (__count * __core.layout.option_h + (__count - 1) * 2 + 8)
		return __list_h + (if __has_search then 28 else 0)
	end

	local function __clear_rows(): ()
		__disconnect_list(__row_conns)
		for __idx = 1, #__row_keybinds do
			local __kb = __row_keybinds[__idx]
			if __kb ~= nil then
				local __disc_kb = __kb.disconnect or __kb.Disconnect
				if __stdlib.type(__disc_kb) == "function" then
					__stdlib.pcall(__disc_kb)
				end
			end
		end
		__stdlib.table.clear(__row_keybinds)
		local __unbind = __theme.__unbind
		for _, __row in __stdlib.pairs(__rows) do
			if __row ~= nil and __row.frame ~= nil then
				if __unbind ~= nil then
					__stdlib.pcall(__unbind, __row.frame)
				end
				__stdlib.pcall(__row.frame.Destroy, __row.frame)
			end
		end
		__stdlib.table.clear(__rows)
		__rendered_count = 0
	end

	local __choose: (__item: any) -> ()

	local function __build_rows(): ()
		__ensure_cap()
		__clear_rows()
		local __opts: { string } = __controller.Options or {}
		local __q: string = if __has_search then __stdlib.string.lower(__search_query) else ""
		local __limit: number = __max_render or __stdlib.math.huge
		local __built: number = 0
		local __text_col: Color3 = __theme.__get("text")
		local __sub_col: Color3 = __theme.__get("sub_text")
		local __accent_col: Color3 = __theme.__get("accent")
		local __bind_each: boolean = __max_render == nil

		for _, __item in __stdlib.ipairs(__opts) do
			local __item_str: string = __stdlib.tostring(__item)
			local __matched: boolean = __q == ""
				or __stdlib.string.find(__stdlib.string.lower(__item_str), __q, 1, true) ~= nil
			if __matched or __max_render == nil then
				if __built >= __limit then
					break
				end
				__built += 1
				local __picked: boolean = __is_picked(__item)
				local __row_btn: TextButton = __util.__create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Size = __ctor.u2(1, 0, 0, __core.layout.option_h),
					BackgroundColor3 = __accent_col,
					BackgroundTransparency = if __picked then 0.86 else 1,
					BorderSizePixel = 0,
					Visible = __matched,
					LayoutOrder = __built,
					Parent = __scroller,
				}, {
					__util.__corner(5),
					__util.__padding(0, 0, 8, 8),
					__util.__flex_row(6),
				})
				if __bind_each then
					__util.__bind_theme(__row_btn, "BackgroundColor3", "accent")
				end

				local __text: TextLabel
				if __bind_each then
					__text = __util.__label({
						Text = __item_str,
						TextSize = 11.5,
						ColorKey = "sub_text",
						TextTruncate = __enum.TextTruncate.AtEnd,
						Size = __ctor.u2(0, 0, 1, 0),
						LayoutOrder = 1,
						Parent = __row_btn,
					}, {
						__util.__grow(),
					})
					if __picked then
						__text.TextColor3 = __text_col
					end
				else
					__text = __util.__create("TextLabel", {
						Text = __item_str,
						TextSize = 11.5,
						FontFace = __util.__font(__core.layout.weight.Medium),
						TextXAlignment = __enum.TextXAlignment.Left,
						AutoLocalize = false,
						BackgroundTransparency = 1,
						TextColor3 = if __picked then __text_col else __sub_col,
						TextTruncate = __enum.TextTruncate.AtEnd,
						Size = __ctor.u2(0, 0, 1, 0),
						LayoutOrder = 1,
						Parent = __row_btn,
					}, {
						__util.__grow(),
					})
				end

				if __keybind_opt == true and __has_flag then
					local __kb_handle = __binds.__attach_keybind({
						parent = __row_btn,
						host = __row_btn,
						layout_order = 2,
						flag = (__flag :: string) .. "__" .. __item_str,
						label = __title_text .. ": " .. __item_str,
						max_width = 50,
						on_press = function(): ()
							__choose(__item)
						end,
					})
					if __kb_handle ~= nil then
						__row_keybinds[#__row_keybinds + 1] = __kb_handle
					end
				end

				local __check_icon: ImageLabel = __util.__image({
					Image = "check",
					Size = __ctor.u2_off(11, 11),
					ImageTransparency = if __picked then 0 else 1,
					ColorKey = if __bind_each then "accent" else nil,
					LayoutOrder = 3,
					Parent = __row_btn,
				})
				if not __bind_each then
					__check_icon.ImageColor3 = __accent_col
				end

				__rows[__item] = {
					frame = __row_btn,
					text = __text,
					tick = __check_icon,
					picked = __picked,
				}

				__stdlib.table.insert(__row_conns, __util.__connect(__row_btn.MouseButton1Click, function(): ()
					__choose(__item)
				end))
				__stdlib.table.insert(__row_conns, __util.__connect(__row_btn.MouseEnter, function(): ()
					if __core.window.dragging or __core.window.block_drag then
						return
					end
					if not __is_picked(__item) then
						__util.__tween(__row_btn, { BackgroundTransparency = 0.93 }, 0.14)
					end
				end))
				__stdlib.table.insert(__row_conns, __util.__connect(__row_btn.MouseLeave, function(): ()
					if __core.window.dragging then
						return
					end
					if not __is_picked(__item) then
						__util.__tween(__row_btn, { BackgroundTransparency = 1 }, 0.18)
					end
				end))
			end
		end

		__rendered_count = __built
		__rows_dirty = false
	end

	local function __apply_search_filter(): ()
		if not __has_search then
			return
		end
		if __max_render ~= nil then
			if __open then
				__build_rows()
				__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.18)
				if __on_resize ~= nil then
					__stdlib.pcall(__on_resize)
				end
			else
				__rows_dirty = true
			end
			return
		end

		local __q: string = __stdlib.string.lower(__search_query)
		for __item, __row in __stdlib.pairs(__rows) do
			local __item_l: string = __stdlib.string.lower(__stdlib.tostring(__item))
			__row.frame.Visible = (__q == "" or __stdlib.string.find(__item_l, __q, 1, true) ~= nil)
		end
		if __open then
			__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.16)
			if __on_resize ~= nil then
				__stdlib.pcall(__on_resize)
			end
		end
	end

	if __search_box ~= nil then
		local __sb_ref: TextBox = __search_box
		__util.__connect(__sb_ref:GetPropertyChangedSignal("Text"), function(): ()
			__search_query = __sb_ref.Text or ""
			__apply_search_filter()
		end)
	end

	local function __set_open(__next_open: boolean): ()
		__ensure_cap()
		__open = __next_open == true
		__open_token += 1
		local __tok: number = __open_token
		local __resized_sync: boolean = false
		if __open then
			if __on_open ~= nil then
				__stdlib.pcall(__on_open)
			end
			if __rows_dirty or (__lazy and __rendered_count == 0 and #(__controller.Options or {}) > 0) then
				__build_rows()
			end
			__drawer.Visible = true
			__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.28)
		else
			if __has_search and __search_box ~= nil and __search_box.Text ~= "" then
				__search_query = ""
				__search_box.Text = ""
				if __max_render ~= nil then
					__rows_dirty = true
				else
					for _, __row in __stdlib.pairs(__rows) do
						__row.frame.Visible = true
					end
				end
			end
			local __tw: any = __util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, 0) }, 0.28)
			local __closed_done: boolean = false
			local function __finalize_close(): ()
				if __closed_done or __open_token ~= __tok or __open then
					return
				end
				__closed_done = true
				__drawer.Visible = false
				if __on_resize ~= nil then
					__stdlib.pcall(__on_resize)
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
					if __stdlib.type(__once_fn) == "function" then
						__once_fn(__tw.Completed, __finalize_close)
					else
						local __conn_fn: any = __tw.Completed.Connect
						if __stdlib.type(__conn_fn) == "function" then
							local __c: any = nil
							__c = __conn_fn(__tw.Completed, function()
								if __c ~= nil then
									__stdlib.pcall(__c.Disconnect, __c)
									__c = nil
								end
								__finalize_close()
							end)
						end
					end
					local __task_delay = __stdlib.task.delay
					if __task_delay ~= nil then
						__task_delay(0.32, __finalize_close)
					end
				end
			else
				local __ps: any = __tw.PlaybackState
				if __ps == nil or __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				else
					local __task_delay = __stdlib.task.delay
					if __task_delay ~= nil then
						__task_delay(0.32, __finalize_close)
					else
						__resized_sync = true
						__finalize_close()
					end
				end
			end
		end
		__util.__tween(__arrow, { Rotation = if __open then 180 else 0 }, 0.28)
		if __box_stroke ~= nil then
			__util.__tween(__box_stroke, {
				Color = if __open then __theme.__get("accent") else __theme.__get("border"),
				Transparency = if __open then 0.4 else 0.25,
			}, 0.22)
		end
		if not __resized_sync and __on_resize ~= nil then
			__stdlib.pcall(__on_resize)
		end
	end

	local __set_value: (__self: __controller, __value: any, __skip_callback: boolean?, __instant: boolean?) -> ()

	__choose = function(__item: any): ()
		if __multi then
			local __current = __controller.Value
			local __next_set: { [string]: boolean } = if __stdlib.type(__current) == "table"
				then __stdlib.table.clone(__current)
				else {}
			if __next_set[__item] then
				__next_set[__item] = nil
				for __idx, __existing in __stdlib.ipairs(__selection_order) do
					if __existing == __item then
						__stdlib.table.remove(__selection_order, __idx)
						break
					end
				end
				__set_value(__controller, __next_set)
			else
				local __ordered: { string } = {}
				local __seen: { [string]: boolean } = {}
				for _, __existing in __stdlib.ipairs(__selection_order) do
					if __next_set[__existing] and not __seen[__existing] then
						__seen[__existing] = true
						__stdlib.table.insert(__ordered, __existing)
					end
				end
				for __existing, __on in __stdlib.pairs(__next_set) do
					if __on and not __seen[__existing] then
						__seen[__existing] = true
						__stdlib.table.insert(__ordered, __existing)
					end
				end
				if not __seen[__item] then
					__stdlib.table.insert(__ordered, __item)
				end
				__set_value(__controller, __ordered)
			end
		else
			__set_value(__controller, __item)
			__set_open(false)
		end
	end

	__set_value = function(
		__self: __controller,
		__value: any,
		__skip_callback: boolean?,
		__instant: boolean?
	): ()
		__ensure_cap()
		local __resolved: any
		if __multi then
			local __next_map, __next_order = __normalize_multi(__value, __selection_order, __self.Options)
			__selection_order = __next_order
			__resolved = __next_map
		else
			__resolved = __value
		end
		__self.Value = __resolved
		__self.value = __resolved
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __resolved)
		end
		__refresh_display((not __skip_callback) and (__instant ~= true))
		if not __skip_callback then
			if __callback ~= nil then
				__stdlib.task.spawn(__callback, __resolved)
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

	local function __is_open(_self: __controller): boolean
		return __open
	end

	local function __get_order(__self: __controller): { any }
		if not __multi then
			if __self.Value ~= nil then
				return { __self.Value }
			end
			return {}
		end
		local __ordered: { any } = {}
		local __map: any = __self.Value
		if __stdlib.type(__map) == "table" then
			for _, __item in __stdlib.ipairs(__selection_order) do
				if __map[__item] then
					__stdlib.table.insert(__ordered, __item)
				end
			end
		end
		return __ordered
	end

	local function __set_options(__self: __controller, __new_options: { string }): ()
		__ensure_cap()
		local __opts: { string } = __new_options or {}
		__self.Options = __opts
		__self.options = __opts

		__stdlib.table.clear(__option_set)
		for _, __item in __stdlib.ipairs(__opts) do
			__option_set[__item] = true
		end

		if __multi then
			local __filtered: { [string]: boolean } = {}
			local __next_order: { string } = {}
			local __map: any = __self.Value
			if __stdlib.type(__map) == "table" then
				for _, __existing in __stdlib.ipairs(__selection_order) do
					if __map[__existing] and __option_set[__existing] and not __filtered[__existing] then
						__filtered[__existing] = true
						__stdlib.table.insert(__next_order, __existing)
					end
				end
				for __item, __on in __stdlib.pairs(__map) do
					if __on and __option_set[__item] and not __filtered[__item] then
						__filtered[__item] = true
						__stdlib.table.insert(__next_order, __item)
					end
				end
			end
			__selection_order = __next_order
			__self.Value = __filtered
			__self.value = __filtered
		elseif __self.Value ~= nil and not __option_set[__self.Value] then
			__self.Value = nil
			__self.value = nil
		end

		if __lazy and not __open then
			__rows_dirty = true
			__update_display_text()
			return
		end

		__build_rows()
		__update_display_text()
		if __open then
			__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.18)
			if __on_resize ~= nil then
				__stdlib.pcall(__on_resize)
			end
		end
	end

	local __ctrl_any: any = __controller
	__ctrl_any.Set = __set_value
	__ctrl_any.set = __set_value
	__ctrl_any.Get = __get_value
	__ctrl_any.get = __get_value
	__ctrl_any.SetOptions = __set_options
	__ctrl_any.set_options = __set_options
	__ctrl_any.IsOpen = __is_open
	__ctrl_any.is_open = __is_open
	__ctrl_any.GetOrder = __get_order
	__ctrl_any.get_order = __get_order

	__util.__connect(__scroller.InputBegan, function(__input: InputObject): ()
		local __kind = __input.UserInputType
		if __kind ~= __enum.UserInputType.MouseButton1 and __kind ~= __enum.UserInputType.Touch then
			return
		end
		if __util.__begin_drag ~= nil then
			__util.__begin_drag(nil, nil)
		else
			local __scroll_dragging: boolean = true
			__core.window.block_drag = true
			local __end_c: RBXScriptConnection? = nil
			__end_c = __util.__connect(__core.services.user_input.InputEnded, function(__ev: InputObject): ()
				if not __scroll_dragging then
					return
				end
				local __k = __ev.UserInputType
				if __k ~= __enum.UserInputType.MouseButton1 and __k ~= __enum.UserInputType.Touch then
					return
				end
				__scroll_dragging = false
				if __end_c ~= nil then
					__end_c:Disconnect()
					__end_c = nil
				end
				__core.window.block_drag = false
			end)
		end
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

	if not (__lazy and #__options == 0) then
		__set_options(__controller, __options)
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __controller.Value)
		end
	else
		__rows_dirty = true
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __controller.Value)
		end
		__update_display_text()
	end
	if __callback ~= nil then
		__stdlib.task.spawn(__callback, __controller.Value)
	end

	return __controller
end

__core.components.__dropdown = __dropdown
__core.components.dropdown = __dropdown

return __dropdown
