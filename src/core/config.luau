--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("./state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __config_module = __types.__config_module

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __config: __config_module = __core.config

local __exec = __rt.exec
local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __enum = __stdlib.enum

local __c3_rgb = __ctor.c3_rgb
local __pcall = __stdlib.pcall
local __pairs = __stdlib.pairs
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __tostring = __stdlib.tostring
local __math_floor = __stdlib.math.floor
local __string_sub = __stdlib.string.sub
local __string_match = __stdlib.string.match
local __task_delay = __stdlib.task.delay

local function __encode_value(value: any): any
	local kind: string = __typeof(value)
	if kind == "Color3" then
		local col: Color3 = value :: Color3
		return {
			__t = "Color3",
			r = __math_floor(col.R * 255 + 0.5),
			g = __math_floor(col.G * 255 + 0.5),
			b = __math_floor(col.B * 255 + 0.5),
		}
	elseif kind == "EnumItem" then
		return {
			__t = "Enum",
			v = __tostring(value),
		}
	end
	return value
end

local function __resolve_enum(enum_class: string, member: string): EnumItem
	return __enum[enum_class][member]
end

local function __decode_value(value: any): any
	if __type(value) == "table" then
		local tbl: { [string]: any } = value
		if tbl.__t == "Color3" then
			if __type(tbl.r) == "number" and __type(tbl.g) == "number" and __type(tbl.b) == "number" then
				return __c3_rgb(tbl.r :: number, tbl.g :: number, tbl.b :: number)
			end
			return nil
		elseif tbl.__t == "Enum" then
			if __type(tbl.v) ~= "string" then
				return nil
			end
			local enum_class, member = __string_match(tbl.v :: string, "^Enum%.(%w+)%.(%w+)$")
			if enum_class and member and __enum[enum_class] ~= nil then
				local ok, item = __pcall(__resolve_enum, enum_class, member)
				if ok then
					return item
				end
			end
			return nil
		end
	end
	return value
end

local function __path(): string?
	local folder: string? = __config.folder
	local name: string? = __config.name
	if not folder or not name then
		return nil
	end
	return folder .. "/" .. name .. ".json"
end

local function __ensure_folder(folder_path: string): ()
	if not __exec.isfolder or not __exec.makefolder then
		return
	end
	if not __exec.isfolder(folder_path) then
		__exec.makefolder(folder_path)
	end
end

local function __setup(folder: string?, name: string?): ()
	if not __core.env.filesystem then
		return
	end
	local resolved_folder: string = folder or "Zenthra"
	local resolved_name: string = name or "config"
	__config.folder = resolved_folder
	__config.name = resolved_name
	__config.enabled = true

	__pcall(__ensure_folder, resolved_folder)

	local media_folder: string = resolved_folder .. "/backgrounds"
	__zenthra.MediaFolder = media_folder
	__zenthra.media_folder = media_folder
	__pcall(__ensure_folder, media_folder)
end

local function __save(): ()
	__core.state.pending_config_token = (__core.state.pending_config_token or 0) + 1
	__config._queued = false
	if not __config.enabled or not __core.env.filesystem then
		return
	end
	local target_path: string? = __path()
	if not target_path or not __exec.writefile then
		return
	end

	local payload: { [string]: any } = {}
	for flag, value in __pairs(__zenthra.Flags) do
		if __type(flag) == "string" and __string_sub(flag, 1, 2) ~= "__" then
			payload[flag] = __encode_value(value)
		end
	end

	local write_fn = __exec.writefile
	__pcall(function()
		if __config.folder then
			__ensure_folder(__config.folder)
		end
		local encoded: string = __svc.http:JSONEncode(payload)
		if write_fn then
			write_fn(target_path, encoded)
		end
	end)
end

local function __queue(): ()
	if not __config.enabled or not __core.env.filesystem or __config._queued then
		return
	end
	__config._queued = true
	local token: number = (__core.state.pending_config_token or 0) + 1
	__core.state.pending_config_token = token

	__task_delay(0.4, function()
		if __core.state.pending_config_token ~= token then
			return
		end
		__config._queued = false
		__save()
	end)
end

local function __load(): { [string]: any }
	if not __config.enabled or not __core.env.filesystem then
		return {}
	end
	local target_path: string? = __path()
	if not target_path or not __exec.isfile or not __exec.readfile then
		return {}
	end

	local ok_exists, exists = __pcall(__exec.isfile, target_path)
	if not ok_exists or not exists then
		return {}
	end

	local ok_decode, decoded = __pcall(function()
		local raw_text: string = (__exec.readfile :: (path: string) -> string)(target_path)
		return __svc.http:JSONDecode(raw_text)
	end)
	if not ok_decode or __type(decoded) ~= "table" then
		return {}
	end

	local saved: { [string]: any } = {}
	for flag, value in __pairs(decoded :: { [string]: any }) do
		if __type(flag) == "string" then
			local ok_val, dec_val = __pcall(__decode_value, value)
			if ok_val and dec_val ~= nil then
				saved[flag] = dec_val
			end
		end
	end
	return saved
end

local function __set_flag(flag: string?, value: any): ()
	if not flag then
		return
	end
	__zenthra.Flags[flag] = value
	__queue()
end

__config.__encode_value = __encode_value
__config.__decode_value = __decode_value
__config.__path = __path
__config.__setup = __setup
__config.__save = __save
__config.__queue = __queue
__config.__load = __load
__config.__set_flag = __set_flag

__config.encode_value = __encode_value
__config.decode_value = __decode_value
__config.path = __path
__config.setup = __setup :: any
__config.save = __save
__config.queue = __queue
__config.load = __load
__config.set_flag = __set_flag

return __config
