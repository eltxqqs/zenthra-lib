--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")
local __util: __types.__util_module = require("./util")
local __theme: __types.__theme_module = require("./theme")
local __config: __types.__config_module = require("./config")
local __icons: __types.__icons_module = require("./icons")
local __notify: __types.__notify_module = require("./notify")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __binds_module = __types.__binds_module
type __bind_entry = __types.__bind_entry
type __keybind_handle = __types.__keybind_handle

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __binds: __binds_module = __core.binds

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __layout = __rt.layout
local __enum = __stdlib.enum

local __v2 = __ctor.v2
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off

local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __task_defer = __stdlib.task.defer
local __task_spawn = __stdlib.task.spawn

local __listeners: { () -> () } = __binds.listeners

local function __changed(): ()
	for index = 1, #__listeners do
		local listener = __listeners[index]
		if listener ~= nil then
			__pcall(listener)
		end
	end
end

local function __on_changed(listener: () -> ()): () -> ()
	__table_insert(__listeners, listener)
	local active: boolean = true
	return function()
		if not active then
			return
		end
		active = false
		for index = #__listeners, 1, -1 do
			if __listeners[index] == listener then
				__table_remove(__listeners, index)
				break
			end
		end
	end
end

local function __attach_keybind(settings: { [string]: any }): __keybind_handle?
	local flag: string? = __util.__pick(settings, "Flag", "flag")
	if __core.env.mobile or not flag then
		return nil
	end

	local parent: Instance? = __util.__pick(settings, "Parent", "parent")
	local host: GuiObject? = __util.__pick(settings, "Host", "host")
	local anchor_opt: Vector2? = __util.__pick(settings, "AnchorPoint", "anchor_point")
	local position_opt: UDim2? = __util.__pick(settings, "Position", "position")
	local layout_order_opt: number? = __util.__pick(settings, "LayoutOrder", "layout_order")
	local label: string = __util.__pick(settings, "Label", "label") or "Bind"
	local max_width: number = __util.__pick(settings, "MaxWidth", "max_width") or 58
	local on_press: (() -> ())? = __util.__pick(settings, "OnPress", "on_press")

	local store: string = (flag :: string) .. "__key"
	local key: EnumItem? = __util.__to_key_code(__core.state.saved[store])

	local chip = __util.__create("TextButton", {
		Name = "Keybind",
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = (layout_order_opt ~= nil) and __v2(0, 0) or (anchor_opt or __v2(1, 0.5)),
		Position = position_opt or __u2(),
		LayoutOrder = layout_order_opt or 0,
		Size = __u2_off(0, __layout.chip_h),
		AutomaticSize = __enum.AutomaticSize.X,
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		Parent = parent,
	}, {
		__util.__corner(5),
		__util.__padding(0, 0, 6, 6),
		__util.__create("UISizeConstraint", {
			MaxSize = __v2(max_width, __layout.chip_h),
		}),
	}) :: TextButton
	chip.ClipsDescendants = true
	__theme.__bind(chip, "BackgroundColor3", "surface_alt")

	local chip_stroke = __util.__create("UIStroke", {
		Thickness = 1,
		Transparency = 0.25,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
		Parent = chip,
	}) :: UIStroke

	local text: TextLabel = __util.__label({
		Text = "-",
		TextSize = 10,
		Weight = __layout.weight.SemiBold,
		ColorKey = "muted",
		TextXAlignment = __enum.TextXAlignment.Center,
		AutomaticSize = __enum.AutomaticSize.X,
		Size = __u2_off(0, __layout.chip_h),
		Parent = chip,
	})

	local entry: __bind_entry = {
		flag = flag :: string,
		label = label,
		key = key,
		Flag = flag :: string,
		Label = label,
		Key = key,
	}
	__table_insert(__zenthra.Binds, entry)

	local listening: boolean = false

	__theme.__bind_dynamic(text, "TextColor3", function(): Color3
		return (listening or key ~= nil) and __theme.__get("text") or __theme.__get("muted")
	end)
	__theme.__bind_dynamic(chip_stroke, "Color", function(): Color3
		return listening and __theme.__get("accent") or __theme.__get("border")
	end)

	local function __render(): ()
		text.Text = listening and "?" or (key ~= nil and __util.__key_name(key :: any) or "-")
		text.TextColor3 = (listening or key ~= nil) and __theme.__get("text") or __theme.__get("muted")
		__util.__tween(chip_stroke, {
			Color = listening and __theme.__get("accent") or __theme.__get("border"),
			Transparency = listening and 0.3 or 0.25,
		}, 0.18)
		entry.key = key
		entry.Key = key
		__changed()
	end
	local function __sync_key(next_raw: any): ()
		key = if next_raw == nil then nil else __util.__to_key_code(next_raw)
		__render()
	end
	entry._sync = __sync_key
	__render()

	local function __begin_choose(): ()
		if __binds.binding then
			return
		end
		__binds.binding = true
		listening = true
		__render()

		local choose: RBXScriptConnection
		choose = __util.__connect(__svc.user_input.InputBegan, function(input: InputObject)
			if input.UserInputType ~= __enum.UserInputType.Keyboard then
				return
			end
			if input.KeyCode == __enum.KeyCode.Unknown then
				return
			end
			choose:Disconnect()
			listening = false
			local clear: boolean = input.KeyCode == __enum.KeyCode.Backspace or input.KeyCode == __enum.KeyCode.Escape
			key = (not clear) and input.KeyCode or nil
			__config.__set_flag(store, key)
			__render()
			__task_defer(function()
				__binds.binding = false
			end)
		end)
	end

	__util.__connect(chip.InputBegan, function(input: InputObject)
		if
			input.UserInputType == __enum.UserInputType.MouseButton1
			or input.UserInputType == __enum.UserInputType.MouseButton2
		then
			__begin_choose()
		end
	end)

	if host ~= nil then
		__util.__connect(host.InputBegan, function(input: InputObject)
			if input.UserInputType == __enum.UserInputType.MouseButton2 then
				__begin_choose()
			end
		end)
	end

	__util.__connect(
		__svc.user_input.InputBegan,
		function(input: InputObject, processed: boolean)
			if processed or __binds.binding or key == nil then
				return
			end
			if input.KeyCode == key and on_press ~= nil then
				__task_spawn(on_press)
			end
		end
	)

	__util.__hover(chip, function()
		__util.__tween(chip, { BackgroundTransparency = 0.1 }, 0.16)
	end, function()
		__util.__tween(chip, { BackgroundTransparency = 0.4 }, 0.2)
	end)

	local function __get_key(): EnumItem?
		return key
	end

	return {
		chip = chip,
		get = __get_key,
		Chip = chip,
		Get = __get_key,
	}
end

local function __attach_bell(settings: { [string]: any }): any
	local flag: string = __util.__pick(settings, "Flag", "flag") or ""
	local parent: Instance? = __util.__pick(settings, "Parent", "parent")
	local anchor_opt: Vector2? = __util.__pick(settings, "AnchorPoint", "anchor_point")
	local position_opt: UDim2? = __util.__pick(settings, "Position", "position")
	local layout_order_opt: number? = __util.__pick(settings, "LayoutOrder", "layout_order")
	local size: number = __util.__pick(settings, "Size", "size") or 13

	local store: string = flag .. "__notify"
	local on: boolean = __core.state.saved[store] == true

	local bell = __util.__create("ImageButton", {
		Name = "Bell",
		Image = __icons.__resolve("bell"),
		ScaleType = __enum.ScaleType.Fit,
		AnchorPoint = (layout_order_opt ~= nil) and __v2(0, 0) or (anchor_opt or __v2(1, 0.5)),
		Position = position_opt or __u2(),
		LayoutOrder = layout_order_opt or 0,
		Size = __u2_off(size, size),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = parent,
	}) :: ImageButton

	if bell.Image == "" and __icons.pending ~= nil then
		__icons.pending[bell] = "bell"
	end

	__theme.__bind_dynamic(bell, "ImageColor3", function(): Color3
		return on and __theme.__get("accent") or __theme.__get("sub_text")
	end)
	bell.ImageTransparency = on and 0.05 or 0.5

	local function __sync_bell(next_on: boolean): ()
		on = next_on == true
		__util.__tween(bell, {
			ImageColor3 = on and __theme.__get("accent") or __theme.__get("sub_text"),
			ImageTransparency = on and 0.05 or 0.5,
		}, 0.26)
	end

	if flag ~= "" and __binds.bells ~= nil then
		__binds.bells[store] = __sync_bell
	end

	__util.__connect(bell.MouseButton1Click, function()
		on = not on
		if flag ~= "" then
			__config.__set_flag(store, on)
		end
		__sync_bell(on)
	end)

	local function __is_on(): boolean
		return on
	end

	local function __announce(title: string, state_value: any): ()
		if not on then
			return
		end
		local is_bool: boolean = __type(state_value) == "boolean"
		__notify.__push({
			Title = title,
			Text = is_bool and (state_value and "Enabled" or "Disabled") or __tostring(state_value),
			Type = (is_bool and state_value) and "success" or "info",
			Duration = 2.5,
		})
	end

	return {
		bell = bell,
		is_on = __is_on,
		is_enabled = __is_on,
		announce = __announce,
		Bell = bell,
		IsOn = __is_on,
		IsEnabled = __is_on,
		Announce = __announce,
	}
end

__binds.__changed = __changed
__binds.__on_changed = __on_changed
__binds.__attach_keybind = __attach_keybind
__binds.__attach_bell = __attach_bell

__binds.changed = __changed
__binds.on_changed = __on_changed :: any
__binds.attach_keybind = __attach_keybind :: any
__binds.attach_bell = __attach_bell :: any

return __binds
