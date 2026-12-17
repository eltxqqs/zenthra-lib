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
local __st = __rt.stdlib
local __svc = __core.services

local __base64_alphabet: string = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local __b64_cache: {
	dec_buf: any,
	enc_buf: any,
	dec_tbl: { [number]: number }?,
} = {
	dec_buf = nil,
	enc_buf = nil,
	dec_tbl = nil,
}

local __ignored_flags: { [string]: boolean } = {
	cfg_new_name = true,
	cfg_selected_profile = true,
	cfg_import_code = true,
	cfg_export_format = true,
}

local __theme_priority_flags: { string } = {
	"bb_theme_preset",
	"gui_theme_background",
	"gui_theme_surface",
	"gui_theme_accent",
	"gui_theme_border",
	"gui_theme_text",
	"gui_theme_subtext",
	"bb_theme_background",
	"bb_theme_surface",
	"bb_theme_accent",
	"bb_theme_border",
	"bb_theme_text",
	"bb_theme_subtext",
}

local __theme_priority_set: { [string]: boolean } = {}
for _, __k in __st.ipairs(__theme_priority_flags) do
	__theme_priority_set[__k] = true
end

local function __get_genv(): { [string]: any }?
	local __fn = __exec.getgenv
	if __fn ~= nil then
		local __ok: boolean, __env: any = __st.pcall(__fn)
		if __ok and __st.type(__env) == "table" then
			return __env :: { [string]: any }
		end
	end
	return nil
end

local function __get_fenv(): { [string]: any }?
	local __fn = __exec.getfenv
	if __fn ~= nil then
		local __ok: boolean, __env: any = __st.pcall(__fn, 0)
		if __ok and __st.type(__env) == "table" then
			return __env :: { [string]: any }
		end
	end
	return nil
end

local function __find_global(__name: string): any
	local __genv = __get_genv()
	if __genv ~= nil then
		local __val = __st.rawget(__genv, __name)
		if __val ~= nil then
			return __val
		end
	end
	local __fenv = __get_fenv()
	if __fenv ~= nil then
		local __val = __st.rawget(__fenv, __name)
		if __val ~= nil then
			return __val
		end
	end
	local __g_tbl: any = _G
	if __st.type(__g_tbl) == "table" then
		local __val = __st.rawget(__g_tbl, __name)
		if __val ~= nil then
			return __val
		end
	end
	return nil
end

local function __encode_value(__value: any): any
	local __kind: string = __st.typeof(__value)
	if __kind == "Color3" then
		local __col: Color3 = __value :: Color3
		return {
			__t = "Color3",
			r = __st.math.floor(__col.R * 255 + 0.5),
			g = __st.math.floor(__col.G * 255 + 0.5),
			b = __st.math.floor(__col.B * 255 + 0.5),
		}
	elseif __kind == "EnumItem" then
		return {
			__t = "Enum",
			v = __st.tostring(__value),
		}
	end
	return __value
end

local function __resolve_enum(__enum_class: string, __member: string): EnumItem
	return __st.enum[__enum_class][__member]
end

local function __decode_value(__value: any): any
	if __st.type(__value) == "table" then
		local __tbl: { [string]: any } = __value
		if __tbl.__t == "Color3" then
			if __st.type(__tbl.r) == "number" and __st.type(__tbl.g) == "number" and __st.type(__tbl.b) == "number" then
				return __ctor.c3_rgb(__tbl.r :: number, __tbl.g :: number, __tbl.b :: number)
			end
			return nil
		elseif __tbl.__t == "Enum" then
			if __st.type(__tbl.v) ~= "string" then
				return nil
			end
			local __enum_class, __member = __st.string.match(__tbl.v :: string, "^Enum%.(%w+)%.(%w+)$")
			if __enum_class and __member and __st.enum[__enum_class] ~= nil then
				local __ok, __item = __st.pcall(__resolve_enum, __enum_class, __member)
				if __ok then
					return __item
				end
			end
			return nil
		end
	end
	return __value
end

local function __is_ignored_flag(__flag: string): boolean
	return __ignored_flags[__flag] == true
end

local function __sanitize_name(__raw: any): string
	if __st.type(__raw) == "table" then
		__raw = (__raw :: { any })[1]
	end
	if __st.type(__raw) ~= "string" then
		return ""
	end
	local __str = __st.string
	local __clean: string = __str.gsub(__raw :: string, '[\\/:%*%?"<>|]', "")
	__clean = __str.gsub(__clean, "^%s+", "")
	__clean = __str.gsub(__clean, "%s+$", "")
	__clean = __str.gsub(__clean, "%.[Jj][Ss][Oo][Nn]$", "")
	__clean = __str.gsub(__clean, "^%s+", "")
	__clean = __str.gsub(__clean, "%s+$", "")
	if __clean == "." or __clean == ".." then
		return ""
	end
	return __clean
end

local function __path(): string?
	local __folder: string? = __config.folder
	local __name: string? = __config.name
	if not __folder or not __name then
		return nil
	end
	return __folder .. "/" .. __name .. ".json"
end

local function __profiles_dir(): string?
	if not __config.enabled then
		return nil
	end
	local __folder: string? = __config.folder
	if __st.type(__folder) ~= "string" or __folder == "" then
		return nil
	end
	return (__folder :: string) .. "/configs"
end

local function __autoload_path(): string?
	local __dir: string? = __profiles_dir()
	if __dir == nil then
		return nil
	end
	return __dir .. "/_autoload.txt"
end

local function __safe_isfolder(__folder_path: string): boolean
	local __fn = __exec.isfolder
	if __fn == nil then
		return false
	end
	local __ok: boolean, __exists: any = __st.pcall(__fn, __folder_path)
	return __ok and __exists == true
end

local function __safe_isfile(__file_path: string): boolean
	local __fn = __exec.isfile
	if __fn == nil then
		return false
	end
	local __ok: boolean, __exists: any = __st.pcall(__fn, __file_path)
	return __ok and __exists == true
end

local function __ensure_folder(__folder_path: string): ()
	if not __exec.isfolder or not __exec.makefolder then
		return
	end
	if not __exec.isfolder(__folder_path) then
		__exec.makefolder(__folder_path)
	end
end

local function __ensure_profiles_dir(): (boolean, string?)
	if not __core.env.filesystem then
		return false, "Filesystem not supported by executor."
	end
	if not __config.enabled then
		return false, "Config saving is disabled."
	end
	local __folder: string? = __config.folder
	local __dir: string? = __profiles_dir()
	if __folder == nil or __dir == nil then
		return false, "Config saving is disabled."
	end
	__st.pcall(function()
		__ensure_folder(__folder)
		__ensure_folder(__dir)
	end)
	if __safe_isfolder(__dir) then
		return true, __dir
	end
	return false, "Could not create configs folder."
end

local function __setup(__folder: string?, __name: string?): ()
	if not __core.env.filesystem then
		return
	end
	local __resolved_folder: string = __folder or "Zenthra"
	local __resolved_name: string = __name or "config"
	__config.folder = __resolved_folder
	__config.name = __resolved_name
	__config.enabled = true

	__st.pcall(__ensure_folder, __resolved_folder)

	local __media_folder: string = __resolved_folder .. "/backgrounds"
	__zenthra.MediaFolder = __media_folder
	__zenthra.media_folder = __media_folder
	__st.pcall(__ensure_folder, __media_folder)
end

local function __snapshot(): { [string]: any }
	local __payload: { [string]: any } = {}
	local __saved = __core.state.saved
	if __st.type(__saved) == "table" then
		for __flag, __value in __st.pairs(__saved) do
			if __st.type(__flag) == "string" and not __ignored_flags[__flag] then
				__payload[__flag] = __encode_value(__value)
			end
		end
	end
	for __flag, __value in __st.pairs(__zenthra.Flags) do
		if __st.type(__flag) == "string" and not __ignored_flags[__flag] then
			__payload[__flag] = __encode_value(__value)
		end
	end
	return __payload
end

local function __save(): ()
	__core.state.pending_config_token = (__core.state.pending_config_token or 0) + 1
	__config._queued = false
	if not __config.enabled or not __core.env.filesystem then
		return
	end
	local __target_path: string? = __path()
	if not __target_path or not __exec.writefile then
		return
	end

	local __payload: { [string]: any } = __snapshot()
	local __write_fn = __exec.writefile
	__st.pcall(function()
		if __config.folder then
			__ensure_folder(__config.folder)
		end
		local __encoded: string = __svc.http:JSONEncode(__payload)
		if __write_fn then
			__write_fn(__target_path, __encoded)
		end
	end)
end

local function __queue(): ()
	if not __config.enabled or not __core.env.filesystem or __config._queued then
		return
	end
	__config._queued = true
	local __token: number = (__core.state.pending_config_token or 0) + 1
	__core.state.pending_config_token = __token

	__st.task.delay(0.4, function()
		if __core.state.pending_config_token ~= __token then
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
	local __target_path: string? = __path()
	if not __target_path or not __exec.isfile or not __exec.readfile then
		return {}
	end

	if not __safe_isfile(__target_path) then
		return {}
	end

	local __ok_decode, __decoded = __st.pcall(function()
		local __raw_text: string = (__exec.readfile :: (path: string) -> string)(__target_path)
		return __svc.http:JSONDecode(__raw_text)
	end)
	if not __ok_decode or __st.type(__decoded) ~= "table" then
		return {}
	end

	local __saved: { [string]: any } = {}
	for __flag, __value in __st.pairs(__decoded :: { [string]: any }) do
		if __st.type(__flag) == "string" and not __ignored_flags[__flag] then
			local __ok_val, __dec_val = __st.pcall(__decode_value, __value)
			if __ok_val and __dec_val ~= nil then
				__saved[__flag] = __dec_val
			end
		end
	end
	return __saved
end

local function __set_flag(__flag: string?, __value: any): ()
	if not __flag then
		return
	end
	__zenthra.Flags[__flag] = __value
	if not __ignored_flags[__flag] then
		__core.state.saved[__flag] = __value
		__queue()
	end
end

local function __native_b64_encode(__raw_text: string): string?
	local __crypt_tbl: any = __exec.crypt
	if __st.type(__crypt_tbl) == "table" then
		if __st.typeof(__crypt_tbl.base64encode) == "function" then
			local __ok: boolean, __res: any = __st.pcall(__crypt_tbl.base64encode, __raw_text)
			if __ok and __st.type(__res) == "string" and #(__res :: string) > 0 then
				return __res :: string
			end
		end
		local __b64_sub: any = __crypt_tbl.base64
		if __st.type(__b64_sub) == "table" and __st.typeof(__b64_sub.encode) == "function" then
			local __ok: boolean, __res: any = __st.pcall(__b64_sub.encode, __raw_text)
			if __ok and __st.type(__res) == "string" and #(__res :: string) > 0 then
				return __res :: string
			end
		end
	end
	local __fn: any = __find_global("base64encode") or __find_global("base64_encode")
	if __st.typeof(__fn) ~= "function" then
		local __b64_tbl: any = __find_global("base64")
		if __st.type(__b64_tbl) == "table" and __st.typeof(__b64_tbl.encode) == "function" then
			__fn = __b64_tbl.encode
		end
	end
	if __st.typeof(__fn) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__fn, __raw_text)
		if __ok and __st.type(__res) == "string" and #(__res :: string) > 0 then
			return __res :: string
		end
	end
	local __enc_svc: any = __svc.encoding_service
	local __buf_lib: any = __st.buffer
	if __enc_svc ~= nil and __buf_lib ~= nil and __st.type(__enc_svc.Base64Encode) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__enc_svc.Base64Encode, __enc_svc, __buf_lib.fromstring(__raw_text))
		if __ok and __st.typeof(__res) == "buffer" and __buf_lib.len(__res) > 0 then
			return __buf_lib.tostring(__res)
		end
	end
	return nil
end

local function __native_b64_decode(__raw_text: string): string?
	local __crypt_tbl: any = __exec.crypt
	if __st.type(__crypt_tbl) == "table" then
		if __st.typeof(__crypt_tbl.base64decode) == "function" then
			local __ok: boolean, __res: any = __st.pcall(__crypt_tbl.base64decode, __raw_text)
			if __ok and __st.type(__res) == "string" and #(__res :: string) > 0 then
				return __res :: string
			end
		end
		local __b64_sub: any = __crypt_tbl.base64
		if __st.type(__b64_sub) == "table" and __st.typeof(__b64_sub.decode) == "function" then
			local __ok: boolean, __res: any = __st.pcall(__b64_sub.decode, __raw_text)
			if __ok and __st.type(__res) == "string" and #(__res :: string) > 0 then
				return __res :: string
			end
		end
	end
	local __fn: any = __find_global("base64decode") or __find_global("base64_decode")
	if __st.typeof(__fn) ~= "function" then
		local __b64_tbl: any = __find_global("base64")
		if __st.type(__b64_tbl) == "table" and __st.typeof(__b64_tbl.decode) == "function" then
			__fn = __b64_tbl.decode
		end
	end
	if __st.typeof(__fn) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__fn, __raw_text)
		if __ok and __st.type(__res) == "string" and #(__res :: string) > 0 then
			return __res :: string
		end
	end
	local __enc_svc: any = __svc.encoding_service
	local __buf_lib: any = __st.buffer
	if __enc_svc ~= nil and __buf_lib ~= nil and __st.type(__enc_svc.Base64Decode) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__enc_svc.Base64Decode, __enc_svc, __buf_lib.fromstring(__raw_text))
		if __ok and __st.typeof(__res) == "buffer" and __buf_lib.len(__res) > 0 then
			return __buf_lib.tostring(__res)
		end
	end
	return nil
end

local function __base64_encode(__raw_text: string): string?
	if __st.type(__raw_text) ~= "string" then
		return nil
	end
	if #__raw_text == 0 then
		return ""
	end
	local __native: string? = __native_b64_encode(__raw_text)
	if __native ~= nil then
		return __native
	end

	local __str = __st.string
	local __buf_lib: any = __st.buffer
	local __bit_lib: any = __st.bit32
	if __buf_lib ~= nil and __bit_lib ~= nil then
		local __lut: any = __b64_cache.enc_buf
		if __lut == nil then
			__lut = __buf_lib.create(64)
			for __idx = 0, 63 do
				__buf_lib.writeu8(__lut, __idx, __str.byte(__base64_alphabet, __idx + 1) or 0)
			end
			__b64_cache.enc_buf = __lut
		end
		local __len: number = #__raw_text
		local __out_buf: any = __buf_lib.create(__st.math.ceil(__len / 3) * 4)
		local __pos: number = 0
		local __idx: number = 1
		while __idx <= __len do
			local __b1: number = __str.byte(__raw_text, __idx) or 0
			local __b2: number? = __str.byte(__raw_text, __idx + 1)
			local __b3: number? = __str.byte(__raw_text, __idx + 2)
			local __n: number = __bit_lib.lshift(__b1, 16) + __bit_lib.lshift(__b2 or 0, 8) + (__b3 or 0)
			__buf_lib.writeu8(__out_buf, __pos, __buf_lib.readu8(__lut, __bit_lib.band(__bit_lib.rshift(__n, 18), 63)))
			__buf_lib.writeu8(__out_buf, __pos + 1, __buf_lib.readu8(__lut, __bit_lib.band(__bit_lib.rshift(__n, 12), 63)))
			__buf_lib.writeu8(
				__out_buf,
				__pos + 2,
				if __b2 ~= nil then __buf_lib.readu8(__lut, __bit_lib.band(__bit_lib.rshift(__n, 6), 63)) else 61
			)
			__buf_lib.writeu8(
				__out_buf,
				__pos + 3,
				if __b3 ~= nil then __buf_lib.readu8(__lut, __bit_lib.band(__n, 63)) else 61
			)
			__pos += 4
			__idx += 3
		end
		return __buf_lib.tostring(__out_buf)
	end

	local __out: { string } = {}
	local __len: number = #__raw_text
	local __cursor: number = 0
	for __index = 1, __len, 3 do
		local __b1: number, __b2: number?, __b3: number? = __str.byte(__raw_text, __index, __index + 2)
		local __n: number = __b1 * 65536 + (__b2 or 0) * 256 + (__b3 or 0)
		local __p1: number = __st.math.floor(__n / 262144) % 64 + 1
		local __p2: number = __st.math.floor(__n / 4096) % 64 + 1
		local __p3: number = __st.math.floor(__n / 64) % 64 + 1
		local __p4: number = (__n % 64) + 1
		__out[__cursor + 1] = __str.sub(__base64_alphabet, __p1, __p1)
		__out[__cursor + 2] = __str.sub(__base64_alphabet, __p2, __p2)
		__out[__cursor + 3] = if __b2 ~= nil then __str.sub(__base64_alphabet, __p3, __p3) else "="
		__out[__cursor + 4] = if __b3 ~= nil then __str.sub(__base64_alphabet, __p4, __p4) else "="
		__cursor += 4
	end
	return __st.table.concat(__out)
end

local function __base64_decode(__raw_text: string): string?
	if __st.type(__raw_text) ~= "string" or #__raw_text == 0 then
		return nil
	end
	local __native: string? = __native_b64_decode(__raw_text)
	if __native ~= nil then
		return __native
	end

	local __str = __st.string
	local __buf_lib: any = __st.buffer
	local __bit_lib: any = __st.bit32
	if __buf_lib ~= nil and __bit_lib ~= nil then
		local __lut: any = __b64_cache.dec_buf
		if __lut == nil then
			__lut = __buf_lib.create(256)
			__buf_lib.fill(__lut, 0, 255, 256)
			for __idx = 1, 64 do
				__buf_lib.writeu8(__lut, __str.byte(__base64_alphabet, __idx) or 0, __idx - 1)
			end
			__b64_cache.dec_buf = __lut
		end
		local __len: number = #__raw_text
		local __out_buf: any = __buf_lib.create(__bit_lib.rshift(__len * 3, 2) + 4)
		local __pos: number = 0
		local __acc: number = 0
		local __bits: number = 0
		for __idx = 1, __len do
			local __val: number = __buf_lib.readu8(__lut, __str.byte(__raw_text, __idx) or 0)
			if __val < 64 then
				__acc = __bit_lib.bor(__bit_lib.lshift(__bit_lib.band(__acc, 0xFFF), 6), __val)
				__bits += 6
				if __bits >= 8 then
					__bits -= 8
					__buf_lib.writeu8(__out_buf, __pos, __bit_lib.band(__bit_lib.rshift(__acc, __bits), 255))
					__pos += 1
				end
			end
		end
		return __buf_lib.readstring(__out_buf, 0, __pos)
	end

	local __lookup: { [number]: number }
	if __b64_cache.dec_tbl == nil then
		__lookup = {}
		for __index = 1, #__base64_alphabet do
			local __code: number = __str.byte(__base64_alphabet, __index) or 0
			__lookup[__code] = __index - 1
		end
		__b64_cache.dec_tbl = __lookup
	else
		__lookup = __b64_cache.dec_tbl
	end

	local __clean: string = __str.gsub(__raw_text, "[^%w%+/=]", "")
	local __out: { string } = {}
	local __count: number = 0
	local __index: number = 1
	local __len: number = #__clean
	while __index <= __len do
		local __b1: number? = __str.byte(__clean, __index)
		local __b2: number? = __str.byte(__clean, __index + 1)
		local __c1: number? = if __b1 ~= nil then __lookup[__b1] else nil
		local __c2: number? = if __b2 ~= nil then __lookup[__b2] else nil
		if __c1 == nil or __c2 == nil then
			break
		end
		local __b3: number? = __str.byte(__clean, __index + 2)
		local __b4: number? = __str.byte(__clean, __index + 3)
		local __c3: number? = if __b3 ~= nil then __lookup[__b3] else nil
		local __c4: number? = if __b4 ~= nil then __lookup[__b4] else nil

		__count += 1
		__out[__count] = __str.char(__c1 * 4 + __st.math.floor(__c2 / 16))
		if __c3 ~= nil then
			__count += 1
			__out[__count] = __str.char((__c2 % 16) * 16 + __st.math.floor(__c3 / 4))
			if __c4 ~= nil then
				__count += 1
				__out[__count] = __str.char((__c3 % 4) * 64 + __c4)
			end
		end
		__index += 4
	end
	return __st.table.concat(__out)
end

local function __list_profiles(): { string }
	local __out: { string } = { "None" }
	if not __config.enabled or not __core.env.filesystem or __exec.listfiles == nil then
		return __out
	end
	local __dir: string? = __profiles_dir()
	if __dir == nil or not __safe_isfolder(__dir) then
		return __out
	end
	local __ok: boolean, __entries: any = __st.pcall(__exec.listfiles, __dir)
	if not __ok or __st.type(__entries) ~= "table" then
		return __out
	end

	local __str = __st.string
	local __names: { string } = {}
	for _, __entry in __st.ipairs(__entries :: { any }) do
		local __base: string? = __str.match(__st.tostring(__entry), "([^/\\]+)$")
		if __base ~= nil and __str.match(__str.lower(__base), "%.json$") ~= nil and __str.sub(__base, 1, 1) ~= "_" then
			local __clean: string = __str.gsub(__base, "%.[Jj][Ss][Oo][Nn]$", "")
			if __clean ~= "" then
				__names[#__names + 1] = __clean
			end
		end
	end

	__st.table.sort(__names, function(__a: string, __b: string): boolean
		return __str.lower(__a) < __str.lower(__b)
	end)

	for _, __name in __st.ipairs(__names) do
		__out[#__out + 1] = __name
	end
	return __out
end

local function __get_autoload(): string
	if not __config.enabled or not __core.env.filesystem then
		return "None"
	end
	local __auto_file: string? = __autoload_path()
	if __auto_file == nil or __exec.readfile == nil or not __safe_isfile(__auto_file) then
		return "None"
	end
	local __ok: boolean, __raw: any = __st.pcall(__exec.readfile, __auto_file)
	if not __ok or __st.type(__raw) ~= "string" then
		return "None"
	end
	local __clean: string = __sanitize_name(__raw)
	if __clean == "" or __st.string.lower(__clean) == "none" then
		return "None"
	end
	return __clean
end

local function __set_autoload(__raw_name: any): (boolean, any)
	local __dir_ok: boolean, __dir_or_err: string? = __ensure_profiles_dir()
	if not __dir_ok then
		return false, __dir_or_err
	end
	local __auto_file: string? = __autoload_path()
	if __auto_file == nil then
		return false, "Config saving is disabled."
	end
	local __clean: string = __sanitize_name(__raw_name)
	if __clean == "" or __st.string.lower(__clean) == "none" then
		__st.pcall(function()
			if __safe_isfile(__auto_file) and __exec.delfile ~= nil then
				__exec.delfile(__auto_file)
			elseif __exec.writefile ~= nil then
				__exec.writefile(__auto_file, "")
			end
		end)
		return true, "None"
	end
	if __st.string.sub(__clean, 1, 1) == "_" then
		return false, "Enter a valid Config Name first."
	end
	if __exec.writefile == nil then
		return false, "Filesystem not supported by executor."
	end
	local __ok: boolean, __err: any = __st.pcall(__exec.writefile, __auto_file, __clean)
	if not __ok then
		return false, __st.tostring(__err)
	end
	return true, __clean
end

local function __clear_autoload(): (boolean, any)
	return __set_autoload(nil)
end

local function __save_profile(__raw_name: any): (boolean, any)
	local __dir_ok: boolean, __dir_or_err: string? = __ensure_profiles_dir()
	if not __dir_ok or __dir_or_err == nil then
		return false, __dir_or_err or "Filesystem not supported by executor."
	end
	local __clean: string = __sanitize_name(__raw_name)
	if __clean == "" or __st.string.lower(__clean) == "none" or __st.string.sub(__clean, 1, 1) == "_" then
		return false, "Enter a valid Config Name first."
	end
	if __exec.writefile == nil then
		return false, "Filesystem not supported by executor."
	end

	local __payload: { [string]: any } = __snapshot()
	local __target: string = __dir_or_err .. "/" .. __clean .. ".json"
	local __write_fn = __exec.writefile
	local __ok: boolean, __err: any = __st.pcall(function()
		local __encoded: string = __svc.http:JSONEncode(__payload)
		if __write_fn ~= nil then
			__write_fn(__target, __encoded)
		end
	end)
	if not __ok then
		return false, __st.tostring(__err)
	end
	return true, __clean
end

local function __read_profile_raw(__raw_name: any): ({ [string]: any }?, string?)
	local __clean: string = __sanitize_name(__raw_name)
	if __clean == "" or __st.string.lower(__clean) == "none" then
		return nil, "Select a saved config first."
	end
	if not __config.enabled then
		return nil, "Config saving is disabled."
	end
	local __dir: string? = __profiles_dir()
	if not __core.env.filesystem or __dir == nil or __exec.readfile == nil then
		return nil, "Filesystem not supported by executor."
	end
	local __target: string = __dir .. "/" .. __clean .. ".json"
	if not __safe_isfile(__target) then
		return nil, "Config '" .. __clean .. "' not found."
	end
	local __ok: boolean, __decoded: any = __st.pcall(function()
		local __raw_text: string = (__exec.readfile :: (path: string) -> string)(__target)
		return __svc.http:JSONDecode(__raw_text)
	end)
	if not __ok or __st.type(__decoded) ~= "table" then
		return nil, "Corrupted config file."
	end
	return __decoded :: { [string]: any }, nil
end

local function __apply_single_flag(
	__flag: string,
	__val: any,
	__decoded_map: { [string]: any },
	__modules_by_flag: { [string]: { any } }
): ()
	local __mods: { any }? = __modules_by_flag[__flag]
	if __mods ~= nil then
		for _, __mod in __st.ipairs(__mods) do
			local __set_en: any = __mod.SetEnabled or __mod.set_enabled
			if __st.type(__set_en) == "function" then
				__st.pcall(__set_en, __mod, __val == true, false, true)
			end
		end
	end

	local __ctrl: any = __zenthra.Options[__flag]
	if __ctrl == nil then
		return
	end
	local __ctrl_type: any = __ctrl.Type or __ctrl.type
	if __ctrl_type == "Paragraph" or __ctrl_type == "Divider" or __ctrl_type == "Button" then
		return
	end
	if __ctrl_type == "Colorpicker" then
		local __set_fn: any = __ctrl.Set or __ctrl.set
		if __st.typeof(__val) == "Color3" and __st.type(__set_fn) == "function" then
			__st.pcall(__set_fn, __ctrl, __val, false, true)
		end
		local __rb_val: any = __decoded_map[__flag .. "__rainbow"]
		local __set_rb: any = __ctrl.SetRainbow or __ctrl.set_rainbow
		if __rb_val ~= nil and __st.type(__set_rb) == "function" then
			__st.pcall(__set_rb, __ctrl, __rb_val == true)
		end
	else
		local __set_fn: any = __ctrl.Set or __ctrl.set
		if __st.type(__set_fn) == "function" then
			__st.pcall(__set_fn, __ctrl, __val, false, true)
		end
	end
end

local function __index_toggleable_modules(): { [string]: { any } }
	local __map: { [string]: { any } } = {}
	for _, __win: any in __st.ipairs(__zenthra.Windows) do
		local __tabs: any = __win.Tabs or __win.tabs
		if __st.type(__tabs) == "table" then
			for _, __tab_entry: any in __st.ipairs(__tabs) do
				local __mods: any = __tab_entry.Modules or __tab_entry.modules
				if __st.type(__mods) == "table" then
					for _, __mod: any in __st.ipairs(__mods) do
						local __mod_flag: any = __mod.Flag or __mod.flag
						local __toggleable: boolean = (__mod.Toggleable ~= false) and (__mod.toggleable ~= false)
						if __toggleable and __st.type(__mod_flag) == "string" and __mod_flag ~= "" then
							local __bucket: { any }? = __map[__mod_flag]
							if __bucket == nil then
								local __created: { any } = { __mod }
								__map[__mod_flag] = __created
							else
								__bucket[#__bucket + 1] = __mod
							end
						end
					end
				end
			end
		end
	end
	return __map
end

local function __index_binds_by_flag(): { [string]: { any } }
	local __map: { [string]: { any } } = {}
	for _, __entry: any in __st.ipairs(__zenthra.Binds) do
		local __entry_flag: any = __entry.flag or __entry.Flag
		if __st.type(__entry_flag) == "string" and __entry_flag ~= "" and __st.type(__entry._sync) == "function" then
			local __bucket: { any }? = __map[__entry_flag]
			if __bucket == nil then
				__map[__entry_flag] = { __entry }
			else
				__bucket[#__bucket + 1] = __entry
			end
		end
	end
	return __map
end

local function __sync_inline_meta(
	__flag: string,
	__val: any,
	__decoded_map: { [string]: any },
	__binds_by_flag: { [string]: { any } }
): ()
	local __str = __st.string
	local __rb_base: string? = __str.match(__flag, "^(.+)__rainbow$")
	if __rb_base ~= nil then
		if __decoded_map[__rb_base] == nil then
			local __ctrl: any = __zenthra.Options[__rb_base]
			if __ctrl ~= nil then
				local __set_rb: any = __ctrl.SetRainbow or __ctrl.set_rainbow
				if __st.type(__set_rb) == "function" then
					__st.pcall(__set_rb, __ctrl, __val == true)
				end
			end
		end
		return
	end

	local __kb_base: string? = __str.match(__flag, "^(.+)__key$")
	if __kb_base ~= nil then
		local __bucket: { any }? = __binds_by_flag[__kb_base]
		if __bucket ~= nil then
			for _, __entry: any in __st.ipairs(__bucket) do
				__st.pcall(__entry._sync, __val)
			end
		end
		return
	end

	local __bells: any = __core.binds.bells
	if __st.type(__bells) == "table" and __st.type(__bells[__flag]) == "function" then
		__st.pcall(__bells[__flag], __val == true)
	end
end

local function __apply_payload(__payload: any, __save_after: boolean?): (boolean, any)
	if __st.type(__payload) ~= "table" then
		return false, "Invalid config table"
	end

	local __decoded_map: { [string]: any } = {}
	local __count: number = 0
	for __flag, __raw_val in __st.pairs(__payload :: { [string]: any }) do
		if __st.type(__flag) == "string" and not __ignored_flags[__flag] then
			local __ok_dec: boolean, __dec_val: any = __st.pcall(__decode_value, __raw_val)
			if __ok_dec and __dec_val ~= nil then
				__decoded_map[__flag] = __dec_val
				__core.state.saved[__flag] = __dec_val
				__zenthra.Flags[__flag] = __dec_val
				__count += 1
			end
		end
	end

	local __z_any: any = __zenthra
	__z_any._applyingConfigPayload = __payload
	__z_any._applying_config_payload = __payload
	for _, __win: any in __st.ipairs(__zenthra.Windows) do
		__win._ConfigLoading = true
	end

	__st.pcall(function()
		local __modules_by_flag: { [string]: { any } } = __index_toggleable_modules()
		local __theme_batch: any = __core.theme.__set_batching
		local __binds_batch: any = __core.binds.__set_batching

		if __st.type(__theme_batch) == "function" then
			__st.pcall(__theme_batch, true)
		end
		__st.pcall(function()
			for _, __t_flag in __st.ipairs(__theme_priority_flags) do
				local __t_val: any = __decoded_map[__t_flag]
				if __t_val ~= nil then
					__apply_single_flag(__t_flag, __t_val, __decoded_map, __modules_by_flag)
				end
			end
		end)
		if __st.type(__theme_batch) == "function" then
			__st.pcall(__theme_batch, false)
		end

		local __str = __st.string
		for __flag, __val in __st.pairs(__decoded_map) do
			if
				not __theme_priority_set[__flag]
				and __str.match(__flag, "__rainbow$") == nil
				and __str.match(__flag, "__key$") == nil
				and __str.match(__flag, "__notify$") == nil
			then
				__apply_single_flag(__flag, __val, __decoded_map, __modules_by_flag)
			end
		end

		local __binds_by_flag: { [string]: { any } } = __index_binds_by_flag()
		if __st.type(__binds_batch) == "function" then
			__st.pcall(__binds_batch, true)
		end
		__st.pcall(function()
			for __flag, __val in __st.pairs(__decoded_map) do
				__sync_inline_meta(__flag, __val, __decoded_map, __binds_by_flag)
			end
		end)
		if __st.type(__binds_batch) == "function" then
			__st.pcall(__binds_batch, false)
		end

		local __npos: any = __decoded_map.zenthra_notify_position
		if __st.type(__npos) == "string" and __zenthra.Options.zenthra_notify_position == nil then
			local __set_pos: any = __core.notify.__set_position or __core.notify.set_position
			if __st.type(__set_pos) == "function" then
				__st.pcall(__set_pos, __npos)
			end
		end
	end)

	__z_any._applyingConfigPayload = nil
	__z_any._applying_config_payload = nil
	for _, __win: any in __st.ipairs(__zenthra.Windows) do
		__win._ConfigLoading = false
		local __on_loaded: any = __win.OnConfigLoaded or __win.on_config_loaded
		if __st.type(__on_loaded) == "function" then
			__st.pcall(__on_loaded)
		end
	end

	if __save_after ~= false then
		__save()
	end
	return true, __count
end

local function __load_profile(__raw_name: any): (boolean, any)
	local __decoded: { [string]: any }?, __err: string? = __read_profile_raw(__raw_name)
	if __decoded == nil then
		return false, __err or "Failed to load config."
	end
	return __apply_payload(__decoded, true)
end

local function __delete_profile(__raw_name: any): (boolean, any)
	if __exec.delfile == nil then
		return false, "Executor does not support delfile."
	end
	if not __config.enabled then
		return false, "Config saving is disabled."
	end
	local __dir: string? = __profiles_dir()
	if not __core.env.filesystem or __dir == nil then
		return false, "Filesystem not supported by executor."
	end
	local __clean: string = __sanitize_name(__raw_name)
	if __clean == "" or __st.string.lower(__clean) == "none" then
		return false, "Select a saved config first."
	end

	local __target: string = __dir .. "/" .. __clean .. ".json"
	__st.pcall(function()
		if __safe_isfile(__target) and __exec.delfile ~= nil then
			__exec.delfile(__target)
		end
	end)

	if __get_autoload() == __clean then
		__clear_autoload()
	end
	return true, __clean
end

local function __export_string(__format: string?): (string?, string?)
	local __payload: { [string]: any } = __snapshot()
	local __ok_json: boolean, __json_text: any = __st.pcall(function(): string
		return __svc.http:JSONEncode(__payload)
	end)
	if not __ok_json or __st.type(__json_text) ~= "string" then
		return nil, "Failed to encode config."
	end

	local __fmt: string = if __st.type(__format) == "string" and __format ~= ""
		then (__format :: string)
		else "Share Code (ZENTHRA_CFG)"
	local __fmt_low: string = __st.string.lower(__fmt)
	if __fmt == "Raw JSON" or __fmt_low == "json" or __fmt_low == "raw" or __fmt_low == "raw_json" then
		return __json_text :: string, nil
	end

	local __encoded: string? = __base64_encode(__json_text :: string)
	if __encoded == nil then
		return nil, "Failed to encode config."
	end
	return "ZENTHRA_CFG:" .. __encoded, nil
end

local function __parse_string(__raw: any): ({ [string]: any }?, string?)
	if __st.type(__raw) ~= "string" then
		return nil, "Empty config string"
	end
	local __str = __st.string
	local __trimmed: string = __str.gsub(__str.gsub(__raw :: string, "^%s+", ""), "%s+$", "")
	if __trimmed == "" then
		return nil, "Paste a config code or JSON first"
	end

	local __json_text: string = __trimmed
	if __str.sub(__trimmed, 1, 12) == "ZENTHRA_CFG:" then
		local __b64_part: string = __str.gsub(__str.sub(__trimmed, 13), "%s+", "")
		if __b64_part == "" or __str.match(__b64_part, "[^A-Za-z0-9%+/=]") ~= nil then
			return nil, "Invalid ZENTHRA_CFG share code"
		end
		local __ok_b64: boolean, __dec_str: any = __st.pcall(__base64_decode, __b64_part)
		if not __ok_b64 or __st.type(__dec_str) ~= "string" or #(__dec_str :: string) < 2 then
			return nil, "Invalid ZENTHRA_CFG share code"
		end
		__json_text = __dec_str :: string
	elseif __str.sub(__trimmed, 1, 1) ~= "{" then
		local __compact: string = __str.gsub(__trimmed, "%s+", "")
		if __compact ~= "" and __str.match(__compact, "[^A-Za-z0-9%+/=]") == nil then
			local __ok_b64: boolean, __dec_str: any = __st.pcall(__base64_decode, __compact)
			if __ok_b64 and __st.type(__dec_str) == "string" and __str.sub(__dec_str :: string, 1, 1) == "{" then
				__json_text = __dec_str :: string
			end
		end
	end

	local __ok_json: boolean, __decoded: any = __st.pcall(function(): any
		return __svc.http:JSONDecode(__json_text)
	end)
	if not __ok_json or __st.type(__decoded) ~= "table" then
		return nil, "Could not parse config data"
	end
	return __decoded :: { [string]: any }, nil
end

local function __import_string(__raw: any): (boolean, any)
	local __decoded: { [string]: any }?, __err: string? = __parse_string(__raw)
	if __decoded == nil then
		return false, __err or "Could not parse config data"
	end
	return __apply_payload(__decoded, true)
end

local function __resolve_set_clipboard(): ((text: string) -> ())?
	local __direct: any = __find_global("setclipboard") or __find_global("toclipboard")
	if __st.typeof(__direct) == "function" then
		return __direct
	end
	local __clip_tbl: any = __find_global("Clipboard")
	if __st.type(__clip_tbl) == "table" and __st.typeof(__clip_tbl.set) == "function" then
		return __clip_tbl.set
	end
	local __syn_tbl: any = __exec.syn or __find_global("syn")
	if __st.type(__syn_tbl) == "table" and __st.typeof(__syn_tbl.write_clipboard) == "function" then
		return __syn_tbl.write_clipboard
	end
	return nil
end

local function __resolve_get_clipboard(): (() -> string?)?
	local __direct: any = __find_global("getclipboard") or __find_global("fromclipboard")
	if __st.typeof(__direct) == "function" then
		return __direct
	end
	local __clip_tbl: any = __find_global("Clipboard")
	if __st.type(__clip_tbl) == "table" and __st.typeof(__clip_tbl.get) == "function" then
		return __clip_tbl.get
	end
	return nil
end

local function __set_clipboard(__text: string): (boolean, string?)
	local __setter = __resolve_set_clipboard()
	if __setter == nil then
		return false, "Clipboard not supported by executor."
	end
	local __ok: boolean, __err: any = __st.pcall(__setter, __text)
	if not __ok then
		return false, __st.tostring(__err)
	end
	return true, nil
end

local function __get_clipboard(): (string?, boolean)
	local __getter = __resolve_get_clipboard()
	if __getter == nil then
		return nil, false
	end
	local __ok: boolean, __val: any = __st.pcall(__getter)
	if __ok and __st.type(__val) == "string" and __val ~= "" then
		return __val :: string, true
	end
	return nil, true
end

local function __export_clipboard(__format: string?): (boolean, string?)
	local __setter = __resolve_set_clipboard()
	if __setter == nil then
		return false, "Clipboard not supported by executor."
	end
	local __exported: string?, __err: string? = __export_string(__format)
	if __exported == nil then
		return false, __err or "Failed to encode config."
	end
	local __ok: boolean, __clip_err: any = __st.pcall(__setter, __exported)
	if not __ok then
		return false, __st.tostring(__clip_err)
	end
	return true, __exported
end

local function __import_clipboard(__fallback_raw: string?): (boolean, any)
	local __clip_text: string?, __has_getter: boolean = __get_clipboard()
	local __source: string = if __clip_text ~= nil and __clip_text ~= ""
		then __clip_text
		elseif __st.type(__fallback_raw) == "string" and __fallback_raw ~= "" then (__fallback_raw :: string)
		elseif __st.type(__zenthra.Flags.cfg_import_code) == "string" then (__zenthra.Flags.cfg_import_code :: string)
		else ""

	local __decoded: { [string]: any }?, __err: string? = __parse_string(__source)
	if __decoded == nil then
		local __msg: string = if __has_getter
			then (__err or "Could not parse config data")
			else "Paste the code into Config Code / JSON box first."
		return false, __msg
	end
	return __apply_payload(__decoded, true)
end

__config.__encode_value = __encode_value
__config.__decode_value = __decode_value
__config.__path = __path
__config.__setup = __setup
__config.__save = __save
__config.__queue = __queue
__config.__load = __load
__config.__set_flag = __set_flag
__config.__profiles_dir = __profiles_dir
__config.__autoload_path = __autoload_path
__config.__sanitize_name = __sanitize_name
__config.__is_ignored_flag = __is_ignored_flag
__config.__snapshot = __snapshot
__config.__apply_payload = __apply_payload
__config.__list_profiles = __list_profiles
__config.__save_profile = __save_profile
__config.__load_profile = __load_profile
__config.__delete_profile = __delete_profile
__config.__get_autoload = __get_autoload
__config.__set_autoload = __set_autoload
__config.__clear_autoload = __clear_autoload
__config.__read_profile_raw = __read_profile_raw
__config.__export_string = __export_string
__config.__parse_string = __parse_string
__config.__import_string = __import_string
__config.__set_clipboard = __set_clipboard
__config.__get_clipboard = __get_clipboard
__config.__export_clipboard = __export_clipboard
__config.__import_clipboard = __import_clipboard
__config.__base64_encode = __base64_encode
__config.__base64_decode = __base64_decode

__config.encode_value = __encode_value
__config.decode_value = __decode_value
__config.path = __path
__config.setup = __setup :: any
__config.save = __save
__config.queue = __queue
__config.load = __load
__config.set_flag = __set_flag
__config.profiles_dir = __profiles_dir
__config.autoload_path = __autoload_path
__config.sanitize_name = __sanitize_name
__config.is_ignored_flag = __is_ignored_flag
__config.snapshot = __snapshot
__config.apply_payload = __apply_payload
__config.list_profiles = __list_profiles
__config.save_profile = __save_profile
__config.load_profile = __load_profile
__config.delete_profile = __delete_profile
__config.get_autoload = __get_autoload
__config.set_autoload = __set_autoload
__config.clear_autoload = __clear_autoload
__config.read_profile_raw = __read_profile_raw
__config.export_string = __export_string
__config.parse_string = __parse_string
__config.import_string = __import_string
__config.set_clipboard = __set_clipboard
__config.get_clipboard = __get_clipboard
__config.export_clipboard = __export_clipboard
__config.import_clipboard = __import_clipboard
__config.base64_encode = __base64_encode
__config.base64_decode = __base64_decode

return __config
