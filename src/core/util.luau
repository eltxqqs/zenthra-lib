--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")
local __env: __types.__env_module = require("./env")
local __icons: __types.__icons_module = require("./icons")
local __theme: __types.__theme_module = require("./theme")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __util_module = __types.__util_module
type __tween_presets = __types.__tween_presets
type __hook_entry = __types.__hook_entry

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __util: __util_module = __core.util

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __layout = __rt.layout
local __presets: __tween_presets = __rt.tween_presets

local __enum = __stdlib.enum
local __pcall = __stdlib.pcall
local __pairs = __stdlib.pairs
local __ipairs = __stdlib.ipairs
local __select = __stdlib.select
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __tostring = __stdlib.tostring
local __rawget = __stdlib.rawget
local __rawset = __stdlib.rawset
local __setmetatable = __stdlib.setmetatable
local __math_floor = __stdlib.math.floor
local __string_gsub = __stdlib.string.gsub
local __string_match = __stdlib.string.match
local __table_insert = __stdlib.table.insert
local __table_create = __stdlib.table.create

local __inst = __ctor.inst
local __u = __ctor.u
local __font_ctor = __ctor.font
local __tween_info = __ctor.tween_info
local __num_seq = __ctor.number_sequence
local __num_seq_kp = __ctor.number_sequence_keypoint

local __ease: EnumItem = __rt.ease
local __ease_in: EnumItem = __rt.ease_in
local __ease_out: EnumItem = __rt.ease_out

local __font_cache: { [any]: Font } = __core.state.font_cache
local __connections: { RBXScriptConnection } = __core.state.connections
local __active_tweens: { [Instance]: { [string]: Tween } } = __setmetatable({}, { __mode = "k" })
local __fallback_hooks: { __hook_entry } = {}

local __preset_out: { [number]: TweenInfo } = {
	[0.16] = __presets.fast,
	[0.18] = __presets.hover,
	[0.22] = __presets.normal,
	[0.28] = __presets.smooth,
	[0.34] = __presets.notify,
}

local __preset_in: { [number]: TweenInfo } = {
	[0.18] = __presets.exit_fast,
	[0.22] = __presets.exit_normal,
}

local function __pick(cfg: { [string]: any }?, ...: string): any
	if __type(cfg) ~= "table" then
		return nil
	end
	local count: number = __select("#", ...)
	local tbl: { [string]: any } = cfg :: { [string]: any }
	for index = 1, count do
		local key: any = __select(index, ...)
		if key ~= nil then
			local value = tbl[key]
			if value ~= nil then
				return value
			end
		end
	end
	return nil
end

local function __connect(signal: RBXScriptSignal, fn: (...any) -> ()): RBXScriptConnection
	local conn: RBXScriptConnection = signal:Connect(fn)
	__table_insert(__connections, conn)
	return conn
end

local function __hook_registry(): { __hook_entry }
	local get_genv = __rt.exec.getgenv
	if get_genv ~= nil then
		local ok_env, genv = __pcall(get_genv)
		if ok_env and __type(genv) == "table" then
			local registry = __rawget(genv, "__ZenthraHooks")
			if __type(registry) ~= "table" then
				registry = {}
				__rawset(genv, "__ZenthraHooks", registry)
			end
			return registry :: { __hook_entry }
		end
	end
	return __fallback_hooks
end

local function __hook_method(
	target: { [any]: any },
	key: any,
	make_replacement: ((...any) -> ...any) -> ((...any) -> ...any)?
): ((...any) -> ...any)?
	if __type(target) ~= "table" or __type(make_replacement) ~= "function" then
		return nil
	end

	local registry: { __hook_entry } = __hook_registry()
	local slot: __hook_entry? = nil
	for _, entry in __ipairs(registry) do
		if entry.target == target and entry.key == key then
			slot = entry
			break
		end
	end

	if slot ~= nil then
		if slot.undo ~= nil then
			__pcall(slot.undo)
			slot.undo = nil
		end
		if __type(slot.original) == "function" then
			target[key] = slot.original
		end
	end

	local original: any = target[key]
	if __type(original) ~= "function" then
		return nil
	end

	local reach_original: (...any) -> ...any = original
	local function __call_original(...: any): ...any
		return reach_original(...)
	end

	local inner_replacement: any = make_replacement(__call_original)
	if __type(inner_replacement) ~= "function" then
		return nil
	end

	local function __replacement(...: any): ...any
		return inner_replacement(...)
	end

	local entry: __hook_entry = slot or {
		target = target,
		key = key,
		original = original,
		undo = nil,
	}
	entry.original = original
	entry.undo = nil

	local hook_fn = __rt.exec.hookfunction
	if __type(hook_fn) == "function" then
		local ok_hook, restored = __pcall(hook_fn, original, __replacement)
		if ok_hook and __type(restored) == "function" then
			reach_original = restored
			entry.undo = function()
				__pcall(hook_fn, original, restored)
			end
			if slot == nil then
				__table_insert(registry, entry)
			end
			return __call_original
		end
	end

	target[key] = __replacement
	entry.undo = function()
		target[key] = original
	end
	if slot == nil then
		__table_insert(registry, entry)
	end
	return __call_original
end

local function __bind_theme(inst: Instance, prop: string, key: string): Instance
	return __theme.__bind(inst, prop, key)
end

local function __bind_theme_dynamic(inst: Instance, prop: string, resolve: () -> any): Instance
	return __theme.__bind_dynamic(inst, prop, resolve)
end

local function __font(weight: Enum.FontWeight?): Font
	local resolved_weight: any = weight or __layout.weight.Medium
	local cached: Font? = __font_cache[resolved_weight]
	if not cached then
		cached = __font_ctor.new(__layout.font_family, resolved_weight)
		__font_cache[resolved_weight] = cached :: Font
	end
	return cached :: Font
end

local function __set_instance_parent(inst: Instance, parent: Instance): ()
	inst.Parent = parent
end

local function __create(
	class_name: string,
	props: { [string]: any }?,
	children: { Instance }?
): Instance
	local instance: Instance = __inst(class_name)
	local target: any = instance
	local parent: Instance? = nil

	if props ~= nil then
		parent = props.Parent
		for property, value in __pairs(props) do
			if property ~= "Parent" then
				target[property] = value
			end
		end
	end

	if children ~= nil then
		for _, child in __ipairs(children) do
			child.Parent = instance
		end
	end

	if parent ~= nil then
		local ok_parent = __pcall(__set_instance_parent, instance, parent)
		if not ok_parent then
			__env.__ensure_plugin_cap(true)
			__pcall(__set_instance_parent, instance, parent)
		end
	end

	return instance
end

local function __create_tween_direct(svc: any, inst: Instance, info: TweenInfo, props: { [string]: any }): Tween
	return svc:Create(inst, info, props)
end

local function __resolve_tween_info(duration: number, style: EnumItem, direction: EnumItem): TweenInfo
	if style == __ease then
		if direction == __ease_out then
			local preset = __preset_out[duration]
			if preset ~= nil then
				return preset
			end
		elseif direction == __ease_in then
			local preset = __preset_in[duration]
			if preset ~= nil then
				return preset
			end
		end
	end
	return __tween_info(duration, style, direction)
end

local function __tween(
	inst: Instance,
	props: { [string]: any },
	duration: number?,
	style: Enum.EasingStyle?,
	direction: Enum.EasingDirection?
): Tween?
	if not inst or __type(props) ~= "table" then
		return nil
	end

	local inst_map = __active_tweens[inst]
	if inst_map ~= nil then
		for prop in __pairs(props) do
			local prev = inst_map[prop]
			if prev ~= nil then
				__pcall(prev.Cancel, prev)
				inst_map[prop] = nil
			end
		end
	end

	local eff_duration: number = duration or 0.22
	local eff_style: EnumItem = (style :: any) or __ease
	local eff_direction: EnumItem = (direction :: any) or __ease_out
	local info: TweenInfo = __resolve_tween_info(eff_duration, eff_style, eff_direction)

	local svc = __svc.tween
	local ok, animation = __pcall(__create_tween_direct, svc, inst, info, props)
	if not ok then
		__env.__ensure_plugin_cap(true)
		ok, animation = __pcall(__create_tween_direct, svc, inst, info, props)
	end
	if not ok or not animation then
		return nil
	end

	local active_map: { [string]: Tween }
	if inst_map == nil then
		active_map = {}
		__active_tweens[inst] = active_map
	else
		active_map = inst_map
	end
	for prop in __pairs(props) do
		active_map[prop] = animation
	end

	local ok_play = __pcall(animation.Play, animation)
	if not ok_play then
		for prop in __pairs(props) do
			if active_map[prop] == animation then
				active_map[prop] = nil
			end
		end
		return nil
	end

	return animation
end

local function __corner(radius: (number | UDim)?): UICorner
	local corner_radius: UDim = (__typeof(radius) == "UDim") and (radius :: UDim) or __u(0, (radius :: number?) or 8)
	return __create("UICorner", {
		CornerRadius = corner_radius,
	}) :: UICorner
end

local function __stroke(key: string?, thickness: number?, transparency: number?): UIStroke
	local outline = __create("UIStroke", {
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
	}) :: UIStroke
	__bind_theme(outline, "Color", key or "border")
	return outline
end

local function __gradient(
	resolve_color: (() -> ColorSequence)?,
	transparency: NumberSequence?,
	rotation: number?
): UIGradient
	local grad = __create("UIGradient", {
		Transparency = transparency or __num_seq.new(0),
		Rotation = rotation or 0,
	}) :: UIGradient
	if resolve_color ~= nil then
		__bind_theme_dynamic(grad, "Color", resolve_color)
	end
	return grad
end

local function __fade(...: any): NumberSequence
	local count: number = __select("#", ...)
	if count <= 0 then
		return __num_seq.new(0)
	end
	if count == 1 then
		local single: number = __select(1, ...)
		return __num_seq.new(single)
	end
	local points = __table_create(count)
	local denom: number = count - 1
	for index = 1, count do
		local value: number = __select(index, ...)
		points[index] = __num_seq_kp.new((index - 1) / denom, value)
	end
	return __num_seq.new(points)
end

local function __padding(top: number?, bottom: number?, left: number?, right: number?): UIPadding
	local t: number = top or 0
	local l: number = left or 0
	return __create("UIPadding", {
		PaddingTop = __u(0, t),
		PaddingBottom = __u(0, bottom or t),
		PaddingLeft = __u(0, l),
		PaddingRight = __u(0, right or l),
	}) :: UIPadding
end

local function __list(gap: number?, alignment: Enum.HorizontalAlignment?): UIListLayout
	return __create("UIListLayout", {
		Padding = __u(0, gap or 0),
		SortOrder = __enum.SortOrder.LayoutOrder,
		HorizontalAlignment = alignment or __enum.HorizontalAlignment.Left,
	}) :: UIListLayout
end

local function __flex_row(gap: number?): UIListLayout
	return __create("UIListLayout", {
		Padding = __u(0, gap or 6),
		FillDirection = __enum.FillDirection.Horizontal,
		VerticalAlignment = __enum.VerticalAlignment.Center,
		SortOrder = __enum.SortOrder.LayoutOrder,
	}) :: UIListLayout
end

local function __grow(): UIFlexItem
	return __create("UIFlexItem", {
		FlexMode = __enum.UIFlexMode.Fill,
	}) :: UIFlexItem
end

local function __label(props: { [string]: any }?, children: { Instance }?): TextLabel
	local cfg: { [string]: any } = props or {}
	local weight: Enum.FontWeight? = (cfg.Weight ~= nil) and cfg.Weight or cfg.weight
	local color_key: string? = (cfg.ColorKey ~= nil) and cfg.ColorKey or cfg.color_key
	cfg.Weight = nil
	cfg.weight = nil
	cfg.ColorKey = nil
	cfg.color_key = nil

	if cfg.BackgroundTransparency == nil then
		cfg.BackgroundTransparency = 1
	end
	cfg.FontFace = __font(weight or __layout.weight.Medium)
	cfg.TextSize = cfg.TextSize or 12
	cfg.TextXAlignment = cfg.TextXAlignment or __enum.TextXAlignment.Left
	cfg.AutoLocalize = false

	local text = __create("TextLabel", cfg, children) :: TextLabel
	__bind_theme(text, "TextColor3", color_key or "text")
	return text
end

local function __image(props: { [string]: any }?, children: { Instance }?): ImageLabel
	local cfg: { [string]: any } = props or {}
	local color_key: string? = (cfg.ColorKey ~= nil) and cfg.ColorKey or cfg.color_key
	cfg.ColorKey = nil
	cfg.color_key = nil

	local requested: any = cfg.Image
	local resolved_entry = __icons.__resolve_entry and __icons.__resolve_entry(requested) or nil
	if __type(resolved_entry) == "table" then
		local tbl: any = resolved_entry
		cfg.Image = (__type(tbl.id) == "string") and tbl.id or ""
		if cfg.ImageRectOffset == nil and tbl.rect_offset ~= nil then
			cfg.ImageRectOffset = tbl.rect_offset
		end
		if cfg.ImageRectSize == nil and tbl.rect_size ~= nil then
			cfg.ImageRectSize = tbl.rect_size
		end
	else
		cfg.Image = __icons.__resolve(requested)
	end

	if cfg.BackgroundTransparency == nil then
		cfg.BackgroundTransparency = 1
	end
	cfg.ScaleType = cfg.ScaleType or __enum.ScaleType.Fit

	local picture = __create("ImageLabel", cfg, children) :: ImageLabel
	if
		cfg.Image == ""
		and __type(requested) == "string"
		and requested ~= ""
		and __icons.pending ~= nil
	then
		__icons.pending[picture] = requested
	end
	if color_key ~= nil then
		__bind_theme(picture, "ImageColor3", color_key)
	end
	return picture
end

local function __hover(button: GuiButton, on_enter: () -> (), on_leave: () -> ()): ()
	__connect(button.MouseEnter, on_enter)
	__connect(button.MouseLeave, on_leave)
end

local function __press(button: GuiButton, scaler: UIScale?): ()
	if not scaler then
		return
	end
	local target_scaler: UIScale = scaler
	__connect(button.MouseButton1Down, function()
		__tween(target_scaler, { Scale = 0.97 }, 0.09)
	end)
	__connect(button.MouseButton1Up, function()
		__tween(target_scaler, { Scale = 1 }, 0.28, __enum.EasingStyle.Back)
	end)
	__connect(button.MouseLeave, function()
		__tween(target_scaler, { Scale = 1 }, 0.2)
	end)
end

local function __round(value: number, decimals: number?): number
	local factor: number = 10 ^ (decimals or 0)
	return __math_floor(value * factor + 0.5) / factor
end

local function __key_name(keycode: Enum.KeyCode?): string
	if __typeof(keycode) == "EnumItem" then
		local raw: string = __tostring(keycode)
		local stripped: string = __string_gsub(raw, "^Enum%.KeyCode%.", "")
		stripped = __string_gsub(stripped, "^Enum%.UserInputType%.", "")
		return stripped
	end
	return "None"
end

local function __lookup_keycode_member(member: string): EnumItem
	return __enum.KeyCode[member]
end

local function __lookup_enum_member(enum_class: string, member: string): EnumItem
	return __enum[enum_class][member]
end

local function __to_key_code(value: any): Enum.KeyCode?
	if __typeof(value) == "EnumItem" then
		return value :: Enum.KeyCode
	end
	if __type(value) ~= "string" then
		return nil
	end
	local raw: string = value :: string
	local enum_class, member = __string_match(raw, "^Enum%.(%w+)%.(%w+)$")
	if enum_class and member then
		local ok_full, item = __pcall(__lookup_enum_member, enum_class, member)
		if ok_full and item ~= nil then
			return item :: Enum.KeyCode
		end
	end
	local ok, keycode = __pcall(__lookup_keycode_member, raw)
	if ok and keycode ~= nil then
		return keycode :: Enum.KeyCode
	end
	return nil
end

__util.__pick = __pick
__util.__connect = __connect
__util.__hook_registry = __hook_registry
__util.__hook_method = __hook_method
__util.__bind_theme = __bind_theme
__util.__bind_theme_dynamic = __bind_theme_dynamic
__util.__font = __font
__util.__create = __create
__util.__tween = __tween
__util.__corner = __corner
__util.__stroke = __stroke
__util.__gradient = __gradient
__util.__fade = __fade
__util.__padding = __padding
__util.__list = __list
__util.__flex_row = __flex_row
__util.__grow = __grow
__util.__label = __label
__util.__image = __image
__util.__hover = __hover
__util.__press = __press
__util.__round = __round
__util.__key_name = __key_name
__util.__to_key_code = __to_key_code

__util.pick = __pick
__util.connect = __connect
__util.hook_registry = __hook_registry
__util.hook_method = __hook_method
__util.bind_theme = __bind_theme
__util.bind_theme_dynamic = __bind_theme_dynamic
__util.font = __font
__util.new = __create
__util.create = __create
__util.tween = __tween :: any
__util.corner = __corner :: any
__util.stroke = __stroke
__util.gradient = __gradient :: any
__util.fade = __fade :: any
__util.padding = __padding
__util.list = __list :: any
__util.flex_row = __flex_row
__util.grow = __grow
__util.label = __label
__util.image = __image
__util.hover = __hover :: any
__util.press = __press :: any
__util.round = __round
__util.key_name = __key_name :: any
__util.to_key_code = __to_key_code :: any

return __util
