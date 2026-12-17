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
local __setmetatable = __stdlib.setmetatable
local __string_lower = __stdlib.string.lower
local __table_clear = __stdlib.table.clear

local __palette: __theme_palette = __theme.palette
local __defaults: __theme_palette = __theme.defaults
local __key_aliases: { [string]: string } = __theme.key_aliases
local __bindings: { __theme_binding } = __core.state.theme_bindings

local __by_key: { [string]: { __theme_binding } } = {}
local __dynamic_bindings: { __theme_binding } = {}
local __by_inst: { [Instance]: { __theme_binding } } = __setmetatable({}, { __mode = "k" })
local __indexed_count: number = 0

local __batch_depth: number = 0
local __batch_dirty: boolean = false
local __batch_full: boolean = false
local __batch_keys: { [string]: boolean } = {}

local __white: Color3 = __c3(1, 1, 1)

local function __clear_indices(): ()
	__table_clear(__by_key)
	__table_clear(__dynamic_bindings)
	__table_clear(__by_inst)
	__indexed_count = 0
	__batch_dirty = false
	__batch_full = false
	__table_clear(__batch_keys)
end

local function __sync_if_cleared(): ()
	if #__bindings == 0 and __indexed_count > 0 then
		__clear_indices()
	end
end

local function __clear(): ()
	__table_clear(__bindings)
	__clear_indices()
end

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

local function __remove_entry(entry: __theme_binding, unlink_inst: boolean): ()
	local entry_any: any = entry
	local all_idx: number? = entry_any._all_idx
	local total: number = #__bindings
	if all_idx ~= nil and all_idx >= 1 and all_idx <= total and __bindings[all_idx] == entry then
		local last: any = __bindings[total]
		__bindings[total] = nil :: any
		if all_idx < total and last ~= nil then
			__bindings[all_idx] = last
			last._all_idx = all_idx
		end
	end
	entry_any._all_idx = nil

	local bucket: { __theme_binding }? = if entry.resolve ~= nil
		then __dynamic_bindings
		elseif entry.key ~= nil then __by_key[entry.key]
		else nil
	local bkt_idx: number? = entry_any._bkt_idx
	if bucket ~= nil and bkt_idx ~= nil then
		local b_total: number = #bucket
		if bkt_idx >= 1 and bkt_idx <= b_total and bucket[bkt_idx] == entry then
			local b_last: any = bucket[b_total]
			bucket[b_total] = nil :: any
			if bkt_idx < b_total and b_last ~= nil then
				bucket[bkt_idx] = b_last
				b_last._bkt_idx = bkt_idx
			end
		end
	end
	entry_any._bkt_idx = nil

	if __indexed_count > 0 then
		__indexed_count -= 1
	end

	if unlink_inst then
		local list = __by_inst[entry.instance]
		if list ~= nil then
			local list_len: number = #list
			for idx = list_len, 1, -1 do
				if list[idx] == entry then
					if idx < list_len then
						list[idx] = list[list_len]
					end
					list[list_len] = nil :: any
					if list_len == 1 then
						__by_inst[entry.instance] = nil
					end
					break
				end
			end
		end
	end
end

local function __unbind_instance(inst: Instance): ()
	local list = __by_inst[inst]
	if list == nil then
		return
	end
	__by_inst[inst] = nil
	for idx = #list, 1, -1 do
		__remove_entry(list[idx], false)
	end
end

local function __unbind(root: Instance): ()
	__sync_if_cleared()
	if __typeof(root) ~= "Instance" then
		return
	end
	__unbind_instance(root)
	local ok_desc, descs = __pcall(root.GetDescendants, root)
	if ok_desc and __type(descs) == "table" then
		local arr: { Instance } = descs :: { Instance }
		for idx = 1, #arr do
			__unbind_instance(arr[idx])
		end
	end
end

local function __prune_roots(roots: { Instance }): ()
	__sync_if_cleared()
	if __type(roots) ~= "table" then
		return
	end
	for idx = 1, #roots do
		local root = roots[idx]
		if __typeof(root) == "Instance" then
			__unbind(root)
		end
	end
end

local function __register_entry(entry: __theme_binding): ()
	__sync_if_cleared()
	local entry_any: any = entry
	local next_all: number = #__bindings + 1
	__bindings[next_all] = entry
	entry_any._all_idx = next_all

	if entry.resolve ~= nil then
		local next_dyn: number = #__dynamic_bindings + 1
		__dynamic_bindings[next_dyn] = entry
		entry_any._bkt_idx = next_dyn
	else
		local key: string = entry.key or "text"
		local bucket = __by_key[key]
		if bucket == nil then
			bucket = {}
			__by_key[key] = bucket
		end
		local next_bkt: number = #bucket + 1
		bucket[next_bkt] = entry
		entry_any._bkt_idx = next_bkt
	end

	local inst_list = __by_inst[entry.instance]
	if inst_list == nil then
		__by_inst[entry.instance] = { entry }
	else
		inst_list[#inst_list + 1] = entry
	end
	__indexed_count += 1
end

local function __apply_static_value(entry: __theme_binding, color: Color3): ()
	local target: any = entry.instance
	local prop: string = entry.property
	if target[prop] ~= color then
		target[prop] = color
	end
end

local function __apply_dynamic_entry(entry: __theme_binding): ()
	local target: any = entry.instance
	local prop: string = entry.property
	local value: any = (entry.resolve :: () -> any)()
	if target[prop] ~= value then
		target[prop] = value
	end
end

local function __apply_bucket_static(canonical: string): ()
	local bucket = __by_key[canonical]
	if bucket == nil then
		return
	end
	local raw_col = __rawget(__palette :: any, canonical)
	local color: Color3 = if __typeof(raw_col) == "Color3" then (raw_col :: Color3) else __palette.text
	local idx: number = 1
	while idx <= #bucket do
		local entry: __theme_binding = bucket[idx]
		local ok = __pcall(__apply_static_value, entry, color)
		if ok then
			idx += 1
		else
			__remove_entry(entry, true)
		end
	end
end

local function __apply_dynamic(): ()
	local idx: number = 1
	while idx <= #__dynamic_bindings do
		local entry: __theme_binding = __dynamic_bindings[idx]
		local ok = __pcall(__apply_dynamic_entry, entry)
		if ok then
			idx += 1
		else
			__remove_entry(entry, true)
		end
	end
end

local function __bind(instance: Instance, property: string, key: string): Instance
	local canonical: string = __resolve_key(key)
	local entry: __theme_binding = {
		instance = instance,
		property = property,
		key = canonical,
	}
	__register_entry(entry)
	local raw_col = __rawget(__palette :: any, canonical)
	local color: Color3 = if __typeof(raw_col) == "Color3" then (raw_col :: Color3) else __get(canonical)
	local target: any = instance
	if target[property] ~= color then
		target[property] = color
	end
	return instance
end

local function __bind_dynamic(instance: Instance, property: string, resolve: () -> any): Instance
	local entry: __theme_binding = {
		instance = instance,
		property = property,
		resolve = resolve,
	}
	__register_entry(entry)
	local target: any = instance
	local value: any = resolve()
	if target[property] ~= value then
		target[property] = value
	end
	return instance
end

local function __apply_all(): ()
	__sync_if_cleared()
	for canonical in __pairs(__by_key) do
		__apply_bucket_static(canonical)
	end
	__apply_dynamic()
end

local function __apply_keys(keys_map: { [string]: boolean }): ()
	__sync_if_cleared()
	for canonical in __pairs(keys_map) do
		__apply_bucket_static(canonical)
	end
	__apply_dynamic()
end

local function __set_batching(enabled: boolean): ()
	if enabled == true then
		__batch_depth += 1
		return
	end
	if __batch_depth > 0 then
		__batch_depth -= 1
	end
	if __batch_depth == 0 and __batch_dirty then
		local run_full: boolean = __batch_full
		__batch_dirty = false
		__batch_full = false
		if run_full then
			__table_clear(__batch_keys)
			__apply_all()
		else
			local snapshot: { [string]: boolean } = {}
			for canonical in __pairs(__batch_keys) do
				snapshot[canonical] = true
			end
			__table_clear(__batch_keys)
			__apply_keys(snapshot)
		end
	end
end

local function __set(overrides: __theme_overrides?): ()
	if __type(overrides) ~= "table" then
		if __batch_depth > 0 then
			__batch_dirty = true
			__batch_full = true
			return
		end
		__apply_all()
		return
	end

	local touched: { [string]: boolean } = {}
	local has_touched: boolean = false
	for key, color in __pairs(overrides :: __theme_overrides) do
		if __typeof(color) == "Color3" then
			local canonical: string = __resolve_key(key)
			if __rawget(__palette :: any, canonical) ~= nil then
				__rawset(__palette :: any, canonical, color)
				touched[canonical] = true
				has_touched = true
			end
		end
	end

	if not has_touched then
		return
	end
	if __batch_depth > 0 then
		__batch_dirty = true
		for canonical in __pairs(touched) do
			__batch_keys[canonical] = true
		end
		return
	end
	__apply_keys(touched)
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
__theme.__unbind = __unbind
__theme.__prune_roots = __prune_roots
__theme.__set_batching = __set_batching
__theme.__clear = __clear
__theme.__apply_all = __apply_all
__theme.__set = __set
__theme.__set_accent = __set_accent
__theme.__reset = __reset

__theme.resolve_key = __resolve_key
__theme.get = __get
__theme.bind = __bind
__theme.bind_dynamic = __bind_dynamic
__theme.unbind = __unbind
__theme.prune_roots = __prune_roots
__theme.set_batching = __set_batching
__theme.clear = __clear
__theme.apply_all = __apply_all
__theme.set = __set
__theme.set_accent = __set_accent
__theme.reset = __reset

return __theme
