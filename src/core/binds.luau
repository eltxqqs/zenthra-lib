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

type __trigger_record = {
	key: EnumItem?,
	callback: () -> (),
	idx: number?,
}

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
local __u2_scl = __ctor.u2_scl

local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __math_clamp = __stdlib.math.clamp
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear
local __table_clone = __stdlib.table.clone
local __task_defer = __stdlib.task.defer
local __task_spawn = __stdlib.task.spawn

local __listeners: { () -> () } = __binds.listeners
local __by_keycode: { [EnumItem]: { __trigger_record } } = {}
local __active_key_count: number = 0
local __active_capture: ((input: InputObject) -> boolean)? = nil
local __dispatch_conn: RBXScriptConnection? = nil

local __changed_batch_depth: number = 0
local __changed_dirty: boolean = false
local __changed_deferred: boolean = false

local function __fire_changed(): ()
	for index = 1, #__listeners do
		local listener = __listeners[index]
		if listener ~= nil then
			__pcall(listener)
		end
	end
end

local function __changed(): ()
	if __changed_batch_depth > 0 then
		__changed_dirty = true
		return
	end
	__fire_changed()
end

local function __queue_changed(): ()
	if __changed_batch_depth > 0 then
		__changed_dirty = true
		return
	end
	if __changed_deferred then
		return
	end
	__changed_deferred = true
	__task_defer(function()
		__changed_deferred = false
		__fire_changed()
	end)
end

local function __set_batching(enabled: boolean): ()
	if enabled == true then
		__changed_batch_depth += 1
		return
	end
	if __changed_batch_depth > 0 then
		__changed_batch_depth -= 1
	end
	if __changed_batch_depth == 0 and __changed_dirty then
		__changed_dirty = false
		__fire_changed()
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

local function __drop_dispatch_conn(): ()
	if __dispatch_conn ~= nil then
		local c = __dispatch_conn
		__dispatch_conn = nil
		if __util.__disconnect ~= nil then
			__util.__disconnect(c)
		else
			__pcall((c :: any).Disconnect, c)
		end
	end
end

local function __sync_dispatcher_alive(): ()
	if __dispatch_conn ~= nil and (__dispatch_conn :: any).Connected ~= true then
		__dispatch_conn = nil
		__table_clear(__by_keycode)
		__active_key_count = 0
		__active_capture = nil
	end
end

local function __maybe_disconnect_dispatcher(): ()
	if __active_key_count <= 0 and __active_capture == nil and __dispatch_conn ~= nil then
		__drop_dispatch_conn()
	end
end

local function __ensure_dispatcher(): ()
	__sync_dispatcher_alive()
	if __dispatch_conn ~= nil or __svc.user_input == nil then
		return
	end
	__dispatch_conn = __util.__connect(
		__svc.user_input.InputBegan,
		function(input: InputObject, processed: boolean)
			if __active_capture ~= nil then
				local cap = __active_capture
				if cap(input) == true then
					if __active_capture == cap then
						__active_capture = nil
					end
					__maybe_disconnect_dispatcher()
				end
				return
			end
			if processed or __binds.binding then
				return
			end
			local bucket = __by_keycode[input.KeyCode]
			if bucket == nil then
				return
			end
			local count: number = #bucket
			if count == 1 then
				local rec = bucket[1]
				if rec ~= nil then
					__task_spawn(rec.callback)
				end
				return
			end
			local snap = __table_clone(bucket)
			for idx = 1, #snap do
				local rec = snap[idx]
				if rec ~= nil then
					__task_spawn(rec.callback)
				end
			end
		end
	)
end

local function __detach_record(rec: __trigger_record): ()
	local old_key = rec.key
	local old_idx = rec.idx
	rec.key = nil
	rec.idx = nil
	if old_key == nil or old_idx == nil then
		return
	end
	local bucket = __by_keycode[old_key]
	if bucket == nil then
		return
	end
	local count: number = #bucket
	if old_idx >= 1 and old_idx <= count and bucket[old_idx] == rec then
		local last = bucket[count]
		bucket[count] = nil :: any
		if old_idx < count and last ~= nil then
			bucket[old_idx] = last
			last.idx = old_idx
		end
		if count == 1 then
			__by_keycode[old_key] = nil
		end
		if __active_key_count > 0 then
			__active_key_count -= 1
		end
	end
end

local function __attach_record(rec: __trigger_record, next_key: EnumItem?): ()
	if next_key == nil then
		return
	end
	local bucket = __by_keycode[next_key]
	if bucket == nil then
		bucket = {}
		__by_keycode[next_key] = bucket
	end
	local next_idx: number = #bucket + 1
	bucket[next_idx] = rec
	rec.key = next_key
	rec.idx = next_idx
	__active_key_count += 1
	__ensure_dispatcher()
end

local function __register_trigger(key: EnumItem?, callback: () -> ()): __trigger_record
	__sync_dispatcher_alive()
	local rec: __trigger_record = {
		key = nil,
		callback = callback,
		idx = nil,
	}
	if key ~= nil then
		__attach_record(rec, key)
	end
	return rec
end

local function __update_trigger(handle: any, next_key: EnumItem?): ()
	__sync_dispatcher_alive()
	if handle == nil then
		return
	end
	local rec: __trigger_record = handle :: __trigger_record
	if rec.key == next_key then
		if next_key ~= nil then
			__ensure_dispatcher()
		end
		return
	end
	__detach_record(rec)
	if next_key ~= nil then
		__attach_record(rec, next_key)
	else
		__maybe_disconnect_dispatcher()
	end
end

local function __unregister_trigger(handle: any): ()
	if handle == nil then
		return
	end
	__detach_record(handle :: __trigger_record)
	__maybe_disconnect_dispatcher()
end

local function __begin_capture(callback: (input: InputObject) -> boolean): ()
	__sync_dispatcher_alive()
	__active_capture = callback
	__ensure_dispatcher()
end

local function __cancel_capture(callback: ((input: InputObject) -> boolean)?): ()
	if callback == nil or __active_capture == callback then
		__active_capture = nil
		__maybe_disconnect_dispatcher()
	end
end

local function __reset(): ()
	__active_capture = nil
	__table_clear(__by_keycode)
	__active_key_count = 0
	__changed_batch_depth = 0
	__changed_dirty = false
	__changed_deferred = false
	__binds.binding = false
	__drop_dispatch_conn()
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
	local last_width: number = 0

	local function __chip_width_for(text_str: string): number
		return __math_clamp(#text_str * 6 + 14, 20, max_width)
	end

	local init_label: string = if key ~= nil then __util.__key_name(key :: any) else "-"
	last_width = __chip_width_for(init_label)

	local chip = __util.__create("TextButton", {
		Name = "Keybind",
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = (layout_order_opt ~= nil) and __v2(0, 0) or (anchor_opt or __v2(1, 0.5)),
		Position = position_opt or __u2(),
		LayoutOrder = layout_order_opt or 0,
		Size = __u2_off(last_width, __layout.chip_h),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = parent,
	}, {
		__util.__corner(5),
	}) :: TextButton
	__theme.__bind(chip, "BackgroundColor3", "surface_alt")

	local chip_stroke = __util.__create("UIStroke", {
		Thickness = 1,
		Transparency = 0.25,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
		Parent = chip,
	}) :: UIStroke

	local text: TextLabel = __util.__label({
		Text = init_label,
		TextSize = 10,
		Weight = __layout.weight.SemiBold,
		ColorKey = "muted",
		TextXAlignment = __enum.TextXAlignment.Center,
		TextTruncate = __enum.TextTruncate.AtEnd,
		Size = __u2_scl(1, 1),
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
	local disposed: boolean = false
	local trigger_handle: __trigger_record? = if on_press ~= nil then __register_trigger(key, on_press) else nil

	__theme.__bind_dynamic(text, "TextColor3", function(): Color3
		return (listening or key ~= nil) and __theme.__get("text") or __theme.__get("muted")
	end)
	__theme.__bind_dynamic(chip_stroke, "Color", function(): Color3
		return listening and __theme.__get("accent") or __theme.__get("border")
	end)

	local function __render(initial: boolean?): ()
		local next_text: string = listening and "?" or (key ~= nil and __util.__key_name(key :: any) or "-")
		if text.Text ~= next_text then
			text.Text = next_text
		end
		local next_w: number = __chip_width_for(next_text)
		if next_w ~= last_width then
			last_width = next_w
			chip.Size = __u2_off(next_w, __layout.chip_h)
		end
		local next_text_col: Color3 = (listening or key ~= nil) and __theme.__get("text") or __theme.__get("muted")
		if text.TextColor3 ~= next_text_col then
			text.TextColor3 = next_text_col
		end
		local next_stroke_col: Color3 = listening and __theme.__get("accent") or __theme.__get("border")
		local next_stroke_tr: number = listening and 0.3 or 0.25
		if initial == true then
			chip_stroke.Color = next_stroke_col
			chip_stroke.Transparency = next_stroke_tr
		else
			__util.__tween(chip_stroke, {
				Color = next_stroke_col,
				Transparency = next_stroke_tr,
			}, 0.18)
		end
		entry.key = key
		entry.Key = key
		if trigger_handle ~= nil then
			__update_trigger(trigger_handle, key)
		end
		if initial == true then
			if key ~= nil then
				__queue_changed()
			end
		else
			__changed()
		end
	end

	local function __sync_key(next_raw: any): ()
		key = if next_raw == nil then nil else __util.__to_key_code(next_raw)
		__render(false)
	end
	entry._sync = __sync_key
	__render(true)

	local active_cap_fn: ((input: InputObject) -> boolean)? = nil

	local function __begin_choose(): ()
		if disposed or __binds.binding then
			return
		end
		__binds.binding = true
		listening = true
		__render(false)

		local function __capture(input: InputObject): boolean
			if disposed then
				return true
			end
			if input.UserInputType ~= __enum.UserInputType.Keyboard then
				return false
			end
			if input.KeyCode == __enum.KeyCode.Unknown then
				return false
			end
			active_cap_fn = nil
			listening = false
			local clear: boolean = input.KeyCode == __enum.KeyCode.Backspace or input.KeyCode == __enum.KeyCode.Escape
			key = (not clear) and input.KeyCode or nil
			__config.__set_flag(store, key)
			__render(false)
			__task_defer(function()
				__binds.binding = false
			end)
			return true
		end
		active_cap_fn = __capture
		__begin_capture(__capture)
	end

	local chip_in_conn: RBXScriptConnection = __util.__connect(chip.InputBegan, function(input: InputObject)
		if
			input.UserInputType == __enum.UserInputType.MouseButton1
			or input.UserInputType == __enum.UserInputType.MouseButton2
		then
			__begin_choose()
		end
	end)

	local host_in_conn: RBXScriptConnection? = nil
	if host ~= nil then
		host_in_conn = __util.__connect(host.InputBegan, function(input: InputObject)
			if input.UserInputType == __enum.UserInputType.MouseButton2 then
				__begin_choose()
			end
		end)
	end

	local hover_enter, hover_leave = (__util.__hover :: any)(chip, function()
		__util.__tween(chip, { BackgroundTransparency = 0.1 }, 0.16)
	end, function()
		__util.__tween(chip, { BackgroundTransparency = 0.4 }, 0.2)
	end)

	local function __get_key(): EnumItem?
		return key
	end

	local function __disconnect_handle(): ()
		if disposed then
			return
		end
		disposed = true
		if listening then
			listening = false
			__cancel_capture(active_cap_fn)
			active_cap_fn = nil
			__binds.binding = false
		end
		if trigger_handle ~= nil then
			__unregister_trigger(trigger_handle)
			trigger_handle = nil
		end
		if __util.__disconnect ~= nil then
			__util.__disconnect(chip_in_conn)
			if host_in_conn ~= nil then
				__util.__disconnect(host_in_conn)
			end
			if hover_enter ~= nil then
				__util.__disconnect(hover_enter)
			end
			if hover_leave ~= nil then
				__util.__disconnect(hover_leave)
			end
		end
		if __theme.__unbind ~= nil then
			__theme.__unbind(chip)
		end
		local had_key: boolean = key ~= nil
		local list = __zenthra.Binds
		for idx = #list, 1, -1 do
			if list[idx] == entry then
				__table_remove(list, idx)
				break
			end
		end
		if had_key then
			__queue_changed()
		end
	end

	return {
		chip = chip,
		get = __get_key,
		disconnect = __disconnect_handle,
		Chip = chip,
		Get = __get_key,
		Disconnect = __disconnect_handle,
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
__binds.__queue_changed = __queue_changed
__binds.__set_batching = __set_batching
__binds.__on_changed = __on_changed
__binds.__attach_keybind = __attach_keybind
__binds.__attach_bell = __attach_bell
__binds.__register_trigger = __register_trigger
__binds.__update_trigger = __update_trigger
__binds.__unregister_trigger = __unregister_trigger
__binds.__begin_capture = __begin_capture
__binds.__cancel_capture = __cancel_capture
__binds.__reset = __reset

__binds.changed = __changed
__binds.set_batching = __set_batching
__binds.on_changed = __on_changed :: any
__binds.attach_keybind = __attach_keybind :: any
__binds.attach_bell = __attach_bell :: any
__binds.register_trigger = __register_trigger :: any
__binds.update_trigger = __update_trigger
__binds.unregister_trigger = __unregister_trigger
__binds.begin_capture = __begin_capture
__binds.cancel_capture = __cancel_capture
__binds.reset = __reset

return __binds
