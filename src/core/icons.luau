--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __icon_entry = __types.__icon_entry
type __icons_module = __types.__icons_module

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __icons: __icons_module = __core.icons

local __exec = __rt.exec
local __stdlib = __rt.stdlib
local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __pairs = __stdlib.pairs
local __next = __stdlib.next
local __setmetatable = __stdlib.setmetatable
local __string_lower = __stdlib.string.lower
local __string_gsub = __stdlib.string.gsub
local __string_match = __stdlib.string.match
local __string_sub = __stdlib.string.sub
local __table_clear = __stdlib.table.clear

local __data: { [string]: __icon_entry } = __icons.data
local __alias_map: { [string]: string } = {}
local __resolve_cache: { [string]: string } = {}
local __resolve_entry_cache: { [string]: any } = {}
local __missing_entry: any = {}
local __pending: { [any]: string } = __setmetatable({}, { __mode = "k" })

local __cache_paths: { string } = {
	"Zenthra/icons.lua",
	"ZenthraV2/icons.lua",
}

local function __normalize_key(raw: string): string
	local lowered: string = __string_lower(raw)
	local compact: string = __string_gsub(lowered, "[_%-%s]+", "")
	return compact
end

local function __extract_uri(entry: __icon_entry?): string
	if __type(entry) == "string" then
		return entry :: string
	end
	if __type(entry) == "table" then
		local id = (entry :: any).id
		if __type(id) == "string" then
			return id :: string
		end
	end
	return ""
end

local function __apply_entry_to_image(picture: any, entry: __icon_entry): ()
	if __type(entry) == "string" then
		picture.Image = entry
		return
	end
	if __type(entry) == "table" then
		local tbl: any = entry
		if __type(tbl.id) == "string" then
			picture.Image = tbl.id
		end
		if tbl.rect_offset ~= nil then
			picture.ImageRectOffset = tbl.rect_offset
		end
		if tbl.rect_size ~= nil then
			picture.ImageRectSize = tbl.rect_size
		end
	end
end

local function __lookup_data(name: string): __icon_entry?
	local direct = __data[name]
	if direct ~= nil then
		return direct
	end
	local canonical = __alias_map[__normalize_key(name)]
	if canonical ~= nil then
		return __data[canonical]
	end
	return nil
end

local function __refresh(): ()
	for picture, name in __pairs(__pending) do
		local entry = __lookup_data(name)
		if entry ~= nil then
			__pcall(__apply_entry_to_image, picture, entry)
			__pending[picture] = nil
		end
	end
end

local function __register(name: string, entry: __icon_entry): ()
	if __type(name) ~= "string" or name == "" then
		return
	end
	__data[name] = entry
	__alias_map[__normalize_key(name)] = name
	__table_clear(__resolve_cache)
	__table_clear(__resolve_entry_cache)
end

local function __absorb(parsed: { [string]: __icon_entry }): ()
	for name, entry in __pairs(parsed) do
		if __type(name) == "string" and name ~= "" then
			__data[name] = entry
			__alias_map[__normalize_key(name)] = name
		end
	end
	__table_clear(__resolve_cache)
	__table_clear(__resolve_entry_cache)
	__refresh()
end

local function __parse_cache_source(source: any): { [string]: __icon_entry }?
	if __type(source) ~= "string" or #(source :: string) < 50 or not __exec.loadstring then
		return nil
	end
	local ok_compile, chunk = __pcall(__exec.loadstring, source :: string)
	if not ok_compile or __type(chunk) ~= "function" then
		return nil
	end
	local ok_run, result = __pcall(chunk :: () -> any)
	if ok_run and __type(result) == "table" and __next(result :: any) ~= nil then
		return result :: { [string]: __icon_entry }
	end
	return nil
end

local function __resolve(name: string?): string
	if __type(name) ~= "string" or name == "" then
		return ""
	end
	local key: string = name :: string
	local cached: string? = __resolve_cache[key]
	if cached ~= nil then
		return cached
	end

	if __string_sub(key, 1, 13) == "rbxassetid://" or __string_sub(key, 1, 11) == "rbxasset://" then
		__resolve_cache[key] = key
		return key
	end
	if __string_match(key, "^%d+$") ~= nil then
		local uri: string = "rbxassetid://" .. key
		__resolve_cache[key] = uri
		return uri
	end

	local entry = __lookup_data(key)
	if entry ~= nil then
		local uri: string = __extract_uri(entry)
		if uri ~= "" then
			__resolve_cache[key] = uri
			return uri
		end
	end

	return ""
end

local function __resolve_entry(name: string?): __icon_entry?
	if __type(name) ~= "string" or name == "" then
		return nil
	end
	local key: string = name :: string
	local cached: any = __resolve_entry_cache[key]
	if cached ~= nil then
		if cached == __missing_entry then
			return nil
		end
		return cached :: __icon_entry
	end
	if __string_sub(key, 1, 13) == "rbxassetid://" or __string_sub(key, 1, 11) == "rbxasset://" then
		__resolve_entry_cache[key] = key
		return key
	end
	if __string_match(key, "^%d+$") ~= nil then
		local uri: string = "rbxassetid://" .. key
		__resolve_entry_cache[key] = uri
		return uri
	end
	local entry = __lookup_data(key)
	__resolve_entry_cache[key] = if entry ~= nil then entry else __missing_entry
	return entry
end

for name, uri in __pairs(__core.assets.icons) do
	if __type(name) == "string" and name ~= "" then
		__data[name] = uri
		__alias_map[__normalize_key(name)] = name
	end
end

for name in __pairs(__data) do
	if __type(name) == "string" and name ~= "" then
		__alias_map[__normalize_key(name)] = name
	end
end

if __core.env.filesystem and __exec.isfile and __exec.readfile then
	for _, cache_path in __rt.stdlib.ipairs(__cache_paths) do
		local ok_exists, exists = __pcall(__exec.isfile, cache_path)
		if ok_exists and exists then
			local ok_read, body = __pcall(__exec.readfile, cache_path)
			local parsed = ok_read and __parse_cache_source(body) or nil
			if parsed then
				__absorb(parsed)
				break
			end
		end
	end
end

__zenthra.Icons = __data
__zenthra.icons = __data

__icons.pending = __pending
__icons.alias_map = __alias_map
__icons.__resolve = __resolve
__icons.__resolve_entry = __resolve_entry
__icons.__absorb = __absorb
__icons.__register = __register
__icons.__refresh = __refresh

__icons.resolve = __resolve
__icons.resolve_entry = __resolve_entry
__icons.absorb = __absorb
__icons.register = __register
__icons.refresh = __refresh

return __icons
