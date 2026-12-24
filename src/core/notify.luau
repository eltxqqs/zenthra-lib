--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")
local __env: __types.__env_module = require("./env")
local __util: __types.__util_module = require("./util")
local __theme: __types.__theme_module = require("./theme")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __notify_module = __types.__notify_module
type __notify_profile = __types.__notify_profile
type __notify_kind = __types.__notify_kind
type __notify_entry = __types.__notify_entry

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __notify: __notify_module = __core.notify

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
local __ipairs = __stdlib.ipairs
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __math_max = __stdlib.math.max
local __math_abs = __stdlib.math.abs
local __string_lower = __stdlib.string.lower
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __task_defer = __stdlib.task.defer
local __task_delay = __stdlib.task.delay

local __notify_gui: ScreenGui? = nil
local __notify_layer: Frame? = nil
local __notify_scale: UIScale? = nil

local function __read_gui_inset_y(): number
	local inset = __svc.gui:GetGuiInset()
	return inset.Y
end

local function __destroy_card(card: CanvasGroup): ()
	card:Destroy()
end

local function __ensure_layer(): (ScreenGui, Frame, UIScale)
	local existing_gui = __notify_gui
	local existing_layer = __notify_layer
	local existing_scale = __notify_scale

	if
		existing_gui ~= nil
		and existing_layer ~= nil
		and existing_scale ~= nil
		and existing_layer.Parent == existing_gui
		and existing_scale.Parent == existing_layer
	then
		return existing_gui, existing_layer, existing_scale
	end

	local screen = __env.__adopt(__util.__create("ScreenGui", {
		Name = __env.__random_name(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		AutoLocalize = false,
		DisplayOrder = __core.env.notify_display_order,
		ZIndexBehavior = __enum.ZIndexBehavior.Sibling,
	}) :: ScreenGui)
	__env.__promote_gui(screen, __core.env.notify_display_order)

	local layer = __util.__create("Frame", {
		Name = __env.__random_name(),
		AnchorPoint = __v2(0.5, 0.5),
		Position = __u2_scl(0.5, 0.5),
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		Parent = screen,
	}) :: Frame

	local scaler = __util.__create("UIScale", {
		Scale = 1,
		Parent = layer,
	}) :: UIScale

	__notify_gui = screen
	__notify_layer = layer
	__notify_scale = scaler

	__core.env.notify_gui = screen
	__notify.gui = screen
	__notify.layer = layer
	__notify.scale = scaler

	return screen, layer, scaler
end

local function __profile(): __notify_profile
	return __notify.profiles[__notify.position] or __notify.profiles["Right Bottom"]
end

local function __base_offset(profile: __notify_profile): number
	if profile.sign > 0 then
		local ok, inset_y = __pcall(__read_gui_inset_y)
		return __notify.edge + ((ok and __type(inset_y) == "number") and (inset_y :: number) or 0)
	end
	return __notify.edge
end

local function __restack(animate: boolean?): ()
	local profile: __notify_profile = __profile()
	local offset: number = __base_offset(profile)
	local anchor: Vector2 = __v2(profile.ax, profile.ay)

	for _, entry in __ipairs(__notify.active) do
		local card = entry.card
		if not entry.dismissing and card.Parent ~= nil then
			card.AnchorPoint = anchor
			local goal: UDim2 = __u2(profile.xs, profile.shown, profile.ys, profile.sign * offset)
			if animate == false then
				card.Position = goal
			else
				__util.__tween(card, { Position = goal }, 0.34)
			end
			offset = offset + (entry.height + __notify.gap)
		end
	end
end

local function __set_position(name: string): boolean
	if not __notify.profiles[name] then
		return false
	end
	__notify.position = name
	__restack(true)
	return true
end

local function __get_position(): string
	return __notify.position
end

local function __push(options: any, text: string?): __notify_entry
	__env.__ensure_plugin_cap(false)
	local screen, layer, scaler = __ensure_layer()
	if screen.Parent == nil then
		__env.__promote_gui(screen, __core.env.notify_display_order)
	end

	local opts: { [string]: any }
	if __type(options) == "string" then
		opts = { Title = options, Text = text }
	elseif __type(options) == "table" then
		opts = options
	else
		opts = {}
	end

	local raw_kind = __util.__pick(opts, "Type", "type", "Kind", "kind")
	local kind_key: string = __string_lower(__tostring(raw_kind or "info"))
	local kind: __notify_kind = __notify.kinds[kind_key] or __notify.kinds.info

	local raw_duration = __util.__pick(opts, "Duration", "duration")
	local duration: number = (__type(raw_duration) == "number") and (raw_duration :: number) or 4
	local profile: __notify_profile = __profile()

	local title_val = __util.__pick(opts, "Title", "title", "Header", "header")
	local title: string = (title_val ~= nil) and __tostring(title_val) or "Notification"

	local raw_body = __util.__pick(
		opts,
		"Text",
		"text",
		"Content",
		"content",
		"Description",
		"description",
		"Message",
		"message"
	)
	local body_text: string? = nil
	if raw_body ~= nil then
		local str_body: string = __tostring(raw_body)
		if str_body ~= "" then
			body_text = str_body
		end
	end

	local icon_name = __util.__pick(opts, "Icon", "icon")
	local rich_text: boolean = __util.__pick(opts, "RichText", "rich_text") == true

	local card = __util.__create("CanvasGroup", {
		Name = "Notification",
		AnchorPoint = __v2(profile.ax, profile.ay),
		Size = __u2_off(__notify.width, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		GroupTransparency = 1,
		BackgroundTransparency = 0.02,
		BorderSizePixel = 0,
		Parent = layer,
	}, {
		__util.__corner(10),
		__util.__stroke("border", 1, 0.3),
		__util.__padding(12, 12, 12, 12),
	}) :: CanvasGroup
	__theme.__bind(card, "BackgroundColor3", "surface")

	local badge = __util.__create("Frame", {
		Size = __u2_off(26, 26),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		Parent = card,
	}, {
		__util.__corner(8),
	}) :: Frame
	__theme.__bind(badge, "BackgroundColor3", kind.key)

	__util.__image({
		Image = icon_name or kind.glyph,
		Size = __u2_off(14, 14),
		Position = __u2_scl(0.5, 0.5),
		AnchorPoint = __v2(0.5, 0.5),
		ColorKey = kind.key,
		Parent = badge,
	})

	local body = __util.__create("Frame", {
		Position = __u2_off(36, 0),
		Size = __u2(1, -36, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = card,
	}, {
		__util.__list(3),
	}) :: Frame

	__util.__label({
		Text = title,
		TextSize = 13,
		Weight = __layout.weight.Bold,
		Size = __u2(1, 0, 0, 15),
		Parent = body,
	})

	if body_text ~= nil then
		__util.__label({
			Text = body_text,
			TextSize = 12,
			ColorKey = "sub_text",
			TextWrapped = true,
			RichText = rich_text,
			AutomaticSize = __enum.AutomaticSize.Y,
			Size = __u2(1, 0, 0, 0),
			Parent = body,
		})
	end

	local track_area = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 11),
		BackgroundTransparency = 1,
		LayoutOrder = 9,
		Parent = body,
	}) :: Frame

	local track = __util.__create("Frame", {
		AnchorPoint = __v2(0, 1),
		Position = __u2(0, 0, 1, 0),
		Size = __u2(1, 0, 0, 3),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		Parent = track_area,
	}, {
		__util.__corner(2),
	}) :: Frame
	__theme.__bind(track, "BackgroundColor3", "muted")

	local fill = __util.__create("Frame", {
		Size = __u2(1, 0, 1, 0),
		BorderSizePixel = 0,
		Parent = track,
	}, {
		__util.__corner(2),
	}) :: Frame
	__theme.__bind(fill, "BackgroundColor3", kind.key)

	local entry: any = {
		card = card,
		height = 64,
		dismissing = false,
		Card = card,
		Height = 64,
		Dismissing = false,
	}
	__table_insert(__notify.active, 1, entry)

	local function __measured_height(): number
		return card.AbsoluteSize.Y / __math_max(scaler.Scale, 0.01)
	end

	local resize_conn: RBXScriptConnection = card:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local height: number = __measured_height()
		if height > 1 and __math_abs(height - entry.height) > 0.5 then
			entry.height = height
			entry.Height = height
			if not entry.dismissing then
				__restack(true)
			end
		end
	end)
	entry.resize = resize_conn
	entry.Resize = resize_conn

	card.Position = __u2(profile.xs, profile.hidden, profile.ys, profile.sign * __base_offset(profile))
	__task_defer(function()
		if card.Parent == nil then
			return
		end
		local measured: number = __math_max(__measured_height(), 1)
		entry.height = measured
		entry.Height = measured
		__restack(true)
		__util.__tween(card, { GroupTransparency = 0 }, 0.3)
		__util.__tween(fill, { Size = __u2(0, 0, 1, 0) }, duration, __enum.EasingStyle.Linear)
	end)

	local function __dismiss(): ()
		if entry.dismissing or card.Parent == nil then
			return
		end
		entry.dismissing = true
		entry.Dismissing = true
		if entry.resize ~= nil then
			entry.resize:Disconnect()
			entry.resize = nil
			entry.Resize = nil
		end

		for index, active in __ipairs(__notify.active) do
			if active == entry then
				__table_remove(__notify.active, index)
				break
			end
		end
		__restack(true)

		local exit: __notify_profile = __profile()
		__util.__tween(card, {
			Position = __u2(exit.xs, exit.hidden, card.Position.Y.Scale, card.Position.Y.Offset),
		}, 0.28, __layout.ease :: any, __layout.ease_in :: any)
		__util.__tween(card, { GroupTransparency = 1 }, 0.24, __enum.EasingStyle.Quad, __layout.ease_in :: any)
		__task_delay(0.3, function()
			if __theme.__unbind ~= nil then
				__pcall(__theme.__unbind, card)
			end
			__pcall(__destroy_card, card)
		end)
	end

	entry.dismiss = __dismiss
	entry.Dismiss = __dismiss
	__task_delay(duration, __dismiss)
	return entry :: __notify_entry
end

__pcall(__ensure_layer)

__notify.__ensure_layer = __ensure_layer
__notify.__profile = __profile
__notify.__base_offset = __base_offset
__notify.__restack = __restack
__notify.__set_position = __set_position
__notify.__get_position = __get_position
__notify.__push = __push

__notify.profile = __profile
__notify.base_offset = __base_offset
__notify.restack = __restack
__notify.set_position = __set_position
__notify.get_position = __get_position
__notify.push = __push :: any

return __notify
