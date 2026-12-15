--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __theme_module = __types.__theme_module
type __theme_palette = __types.__theme_palette
type __theme_overrides = __types.__theme_overrides
type __theme_binding = __types.__theme_binding

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __theme: __theme_module = __core.theme

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __c3 = __ctor.c3
local __pcall = __stdlib.pcall
local __pairs = __stdlib.pairs
local __typeof = __stdlib.typeof
local __type = __stdlib.type
local __rawget = __stdlib.rawget
local __rawset = __stdlib.rawset
local __string_lower = __stdlib.string.lower
local __table_insert = __stdlib.table.insert

local __palette: __theme_palette = __theme.palette
local __defaults: __theme_palette = __theme.defaults
local __key_aliases: { [string]: string } = __theme.key_aliases
local __bindings: { __theme_binding } = __core.state.theme_bindings

local __white: Color3 = __c3(1, 1, 1)

local function __resolve_key(key: string): string
	if __type(key) ~= "string" then
		return "text"
	end
	local direct = __key_aliases[key]
	if direct ~= nil then
		return direct
	end
	local lowered = __key_aliases[__string_lower(key)]
	if lowered ~= nil then
		return lowered
	end
	return key
end

local function __get(key: string): Color3
	local canonical: string = __resolve_key(key)
	local color = __rawget(__palette :: any, canonical)
	if __typeof(color) == "Color3" then
		return color :: Color3
	end
	local fallback = (__palette :: any)[key]
	if __typeof(fallback) == "Color3" then
		return fallback :: Color3
	end
	return __palette.text
end

local function __apply_binding_entry(entry: __theme_binding): ()
	local target: any = entry.instance
	if entry.resolve ~= nil then
		target[entry.property] = entry.resolve()
	else
		local key = entry.key
		target[entry.property] = key and __get(key) or __palette.text
	end
end

local function __bind(instance: Instance, property: string, key: string): Instance
	local canonical: string = __resolve_key(key)
	__table_insert(__bindings, {
		instance = instance,
		property = property,
		key = canonical,
	})
	local target: any = instance
	target[property] = __get(canonical)
	return instance
end

local function __bind_dynamic(instance: Instance, property: string, resolve: () -> any): Instance
	__table_insert(__bindings, {
		instance = instance,
		property = property,
		resolve = resolve,
	})
	local target: any = instance
	target[property] = resolve()
	return instance
end

local function __apply_all(): ()
	local write_idx: number = 0
	local total: number = #__bindings
	for read_idx = 1, total do
		local entry: __theme_binding = __bindings[read_idx]
		local ok = __pcall(__apply_binding_entry, entry)
		if ok then
			write_idx += 1
			if write_idx ~= read_idx then
				__bindings[write_idx] = entry
			end
		end
	end
	for clear_idx = write_idx + 1, total do
		__bindings[clear_idx] = nil :: any
	end
end

local function __set(overrides: __theme_overrides?): ()
	if __type(overrides) == "table" then
		for key, color in __pairs(overrides :: __theme_overrides) do
			if __typeof(color) == "Color3" then
				local canonical: string = __resolve_key(key)
				if __rawget(__palette :: any, canonical) ~= nil then
					__rawset(__palette :: any, canonical, color)
				end
			end
		end
	end
	__apply_all()
end

local function __set_accent(color: Color3): ()
	if __typeof(color) ~= "Color3" then
		return
	end
	__set({
		accent = color,
		accent_soft = color:Lerp(__white, 0.28),
	})
end

local function __reset(): ()
	__set(__defaults :: any)
end

__theme.__resolve_key = __resolve_key
__theme.__get = __get
__theme.__bind = __bind
__theme.__bind_dynamic = __bind_dynamic
__theme.__apply_all = __apply_all
__theme.__set = __set
__theme.__set_accent = __set_accent
__theme.__reset = __reset

__theme.resolve_key = __resolve_key
__theme.get = __get
__theme.bind = __bind
__theme.bind_dynamic = __bind_dynamic
__theme.apply_all = __apply_all
__theme.set = __set
__theme.set_accent = __set_accent
__theme.reset = __reset

return __theme
