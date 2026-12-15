--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __media_meta = __types.__media_meta
type __media_module = __types.__media_module
type __window_api = __types.__window_api

type __frame_entry = { any }

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __exec = __rt.exec
local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __http: any = __core.services.http

local __v2 = __ctor.v2
local __u2_off = __ctor.u2_off
local __inst = __ctor.inst
local __clock = __ctor.clock
local __v2_zero: Vector2 = __v2(0, 0)

local __enum = __stdlib.enum
local __ipairs = __stdlib.ipairs
local __pairs = __stdlib.pairs
local __pcall = __stdlib.pcall
local __rawget = __stdlib.rawget
local __select = __stdlib.select
local __setmetatable = __stdlib.setmetatable
local __tonumber = __stdlib.tonumber
local __tostring = __stdlib.tostring
local __type = __stdlib.type
local __typeof = __stdlib.typeof

local __math_clamp = __stdlib.math.clamp
local __math_floor = __stdlib.math.floor
local __math_max = __stdlib.math.max
local __math_random = __stdlib.math.random
local __os_time = __stdlib.os.time
local __string_byte = __stdlib.string.byte
local __string_char = __stdlib.string.char
local __string_find = __stdlib.string.find
local __string_format = __stdlib.string.format
local __string_gsub = __stdlib.string.gsub
local __string_lower = __stdlib.string.lower
local __string_match = __stdlib.string.match
local __string_sub = __stdlib.string.sub
local __table_concat = __stdlib.table.concat
local __table_create = __stdlib.table.create
local __table_insert = __stdlib.table.insert
local __task_spawn = __stdlib.task.spawn
local __task_wait = __stdlib.task.wait

local __default_media_folder: string = "Zenthra/backgrounds"
local __default_sheet_api: string = "http://prem-eu4.bot-hosting.net:21456"
local __base64_alphabet: string = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local __base64_lookup: { [number]: number }? = nil

local __native_still: { [string]: boolean } = {
	png = true,
	jpg = true,
	jpeg = true,
	webp = true,
	bmp = true,
}

local __purge_exts: { string } = {
	"png",
	"jpg",
	"jpeg",
	"webp",
	"bmp",
	"gif",
	"mp4",
	"webm",
	"mov",
	"avif",
}

local __page_delete_exts: { string } = { "png", "jpg", "jpeg" }

local __media: __media_module = __core.media
local __media_any: any = __media
local __preloads: { [Instance]: Instance } = __setmetatable({}, { __mode = "k" })

local __seq_counter: number = 0
local __is_active: boolean = false
local __opacity_value: number = 0.5

__media_any.Seq = __seq_counter
__media_any.seq = __seq_counter
__media_any.Active = __is_active
__media_any.active = __is_active
__media_any.Opacity = __opacity_value
__media_any.opacity = __opacity_value
__media_any.Preloads = __preloads
__media_any.preloads = __preloads

local function __bump_seq(): number
	__seq_counter = (__tonumber(__media_any.Seq) or __seq_counter) + 1
	__media_any.Seq = __seq_counter
	__media_any.seq = __seq_counter
	return __seq_counter
end

local function __set_active(state: boolean): ()
	__is_active = state
	__media_any.Active = state
	__media_any.active = state
end

local function __set_stored_opacity(value: number): number
	local __clamped: number = __math_clamp(value, 0, 1)
	__opacity_value = __clamped
	__media_any.Opacity = __clamped
	__media_any.opacity = __clamped
	return __clamped
end

local function __random_preload_name(): string
	local __env: any = __core.env
	local __fn: any = __env.__random_name or __env.random_name
	if __type(__fn) == "function" then
		local __ok: boolean, __res: any = __pcall(__fn)
		if __ok and __type(__res) == "string" and __res ~= "" then
			return __res :: string
		end
	end
	return "Layer_" .. __tostring(__math_random(100000, 999999))
end

local function __media_folder(): string
	local __pascal: any = __zenthra.MediaFolder
	local __snake: any = __zenthra.media_folder
	if __type(__pascal) == "string" and __pascal ~= "" and __pascal ~= __default_media_folder then
		return __pascal :: string
	end
	if __type(__snake) == "string" and __snake ~= "" and __snake ~= __default_media_folder then
		return __snake :: string
	end
	if __type(__pascal) == "string" and __pascal ~= "" then
		return __pascal :: string
	end
	if __type(__snake) == "string" and __snake ~= "" then
		return __snake :: string
	end
	return __default_media_folder
end

local function __has_filesystem(): boolean
	return __core.env.filesystem == true and __exec.listfiles ~= nil
end

local function __safe_isfile(path: string): boolean
	local __fn = __exec.isfile
	if __fn == nil then
		return false
	end
	local __ok: boolean, __exists: any = __pcall(__fn, path)
	return __ok and __exists == true
end

local function __safe_isfolder(path: string): boolean
	local __fn = __exec.isfolder
	if __fn == nil then
		return false
	end
	local __ok: boolean, __exists: any = __pcall(__fn, path)
	return __ok and __exists == true
end

local function __safe_makefolder(path: string): ()
	local __fn = __exec.makefolder
	if __fn ~= nil then
		__pcall(__fn, path)
	end
end

local function __safe_delfile(path: string): ()
	local __fn = __exec.delfile
	if __fn ~= nil then
		__pcall(__fn, path)
	end
end

local function __ensure_folder(): boolean
	if not __core.env.filesystem then
		return false
	end
	local __folder: string = __media_folder()
	local __root: string? = __string_match(__folder, "^([^/\\]+)")
	__pcall(function()
		if __root ~= nil and not __safe_isfolder(__root) then
			__safe_makefolder(__root)
		end
		if not __safe_isfolder(__folder) then
			__safe_makefolder(__folder)
		end
	end)
	return __safe_isfolder(__folder)
end

local function __url_encode(text: string): string
	if __type(text) ~= "string" then
		return ""
	end
	local __encoded: string = __string_gsub(text, "[^%w%-_%.~]", function(ch: string): string
		return __string_format("%%%02X", __string_byte(ch) or 0)
	end)
	return __encoded
end

local function __request_fn(): ((options: { [string]: any }) -> { [string]: any })?
	if __exec.request ~= nil then
		return __exec.request
	end
	if __exec.http_request ~= nil then
		return __exec.http_request
	end
	local __syn_tbl: { [string]: any }? = __exec.syn
	if __syn_tbl ~= nil and __typeof(__syn_tbl.request) == "function" then
		return __syn_tbl.request
	end
	return nil
end

local function __custom_asset(path: string): string?
	local __getter = __exec.getcustomasset or __exec.getsynasset
	if __getter == nil then
		return nil
	end
	local __ok: boolean, __asset: any = __pcall(__getter, path)
	if __ok and __type(__asset) == "string" and __asset ~= "" then
		return __asset :: string
	end
	return nil
end

local function __base64_decode(raw_text: string): string?
	if __type(raw_text) ~= "string" then
		return nil
	end
	local __crypt_tbl: { [string]: any }? = __exec.crypt
	if __crypt_tbl ~= nil then
		if __typeof(__crypt_tbl.base64decode) == "function" then
			local __ok: boolean, __res: any = __pcall(__crypt_tbl.base64decode, raw_text)
			if __ok and __type(__res) == "string" then
				return __res :: string
			end
		end
		local __b64_sub: any = __crypt_tbl.base64
		if __type(__b64_sub) == "table" and __typeof(__b64_sub.decode) == "function" then
			local __ok: boolean, __res: any = __pcall(__b64_sub.decode, raw_text)
			if __ok and __type(__res) == "string" then
				return __res :: string
			end
		end
	end

	local __lookup: { [number]: number }
	if __base64_lookup == nil then
		__lookup = {}
		for __index = 1, #__base64_alphabet do
			local __code: number = __string_byte(__base64_alphabet, __index) or 0
			__lookup[__code] = __index - 1
		end
		__base64_lookup = __lookup
	else
		__lookup = __base64_lookup
	end

	local __clean: string = __string_gsub(raw_text, "[^%w%+/=]", "")
	local __out: { string } = {}
	local __count: number = 0
	local __index: number = 1
	local __len: number = #__clean
	while __index <= __len do
		local __b1: number? = __string_byte(__clean, __index)
		local __b2: number? = __string_byte(__clean, __index + 1)
		local __c1: number? = if __b1 ~= nil then __lookup[__b1] else nil
		local __c2: number? = if __b2 ~= nil then __lookup[__b2] else nil
		if __c1 == nil or __c2 == nil then
			break
		end
		local __b3: number? = __string_byte(__clean, __index + 2)
		local __b4: number? = __string_byte(__clean, __index + 3)
		local __c3: number? = if __b3 ~= nil then __lookup[__b3] else nil
		local __c4: number? = if __b4 ~= nil then __lookup[__b4] else nil

		__count += 1
		__out[__count] = __string_char(__c1 * 4 + __math_floor(__c2 / 16))
		if __c3 ~= nil then
			__count += 1
			__out[__count] = __string_char((__c2 % 16) * 16 + __math_floor(__c3 / 4))
			if __c4 ~= nil then
				__count += 1
				__out[__count] = __string_char((__c3 % 4) * 64 + __c4)
			end
		end
		__index += 4
	end
	return __table_concat(__out)
end

local function __base64_encode(raw_text: string): string?
	if __type(raw_text) ~= "string" then
		return nil
	end
	local __crypt_tbl: { [string]: any }? = __exec.crypt
	if __crypt_tbl ~= nil then
		if __typeof(__crypt_tbl.base64encode) == "function" then
			local __ok: boolean, __res: any = __pcall(__crypt_tbl.base64encode, raw_text)
			if __ok and __type(__res) == "string" then
				return __res :: string
			end
		end
		local __b64_sub: any = __crypt_tbl.base64
		if __type(__b64_sub) == "table" and __typeof(__b64_sub.encode) == "function" then
			local __ok: boolean, __res: any = __pcall(__b64_sub.encode, raw_text)
			if __ok and __type(__res) == "string" then
				return __res :: string
			end
		end
	end

	local __out: { string } = {}
	local __len: number = #raw_text
	local __cursor: number = 0
	for __index = 1, __len, 3 do
		local __b1: number, __b2: number?, __b3: number? = __string_byte(raw_text, __index, __index + 2)
		local __n: number = __b1 * 65536 + (__b2 or 0) * 256 + (__b3 or 0)
		local __p1: number = __math_floor(__n / 262144) % 64 + 1
		local __p2: number = __math_floor(__n / 4096) % 64 + 1
		local __p3: number = __math_floor(__n / 64) % 64 + 1
		local __p4: number = (__n % 64) + 1
		__out[__cursor + 1] = __string_sub(__base64_alphabet, __p1, __p1)
		__out[__cursor + 2] = __string_sub(__base64_alphabet, __p2, __p2)
		__out[__cursor + 3] = if __b2 ~= nil then __string_sub(__base64_alphabet, __p3, __p3) else "="
		__out[__cursor + 4] = if __b3 ~= nil then __string_sub(__base64_alphabet, __p4, __p4) else "="
		__cursor += 4
	end
	return __table_concat(__out)
end

local function __hash_bytes(data: string): number
	local __len: number = #data
	local __hash: number = __len % 16777213
	local __step: number = __math_max(1, __math_floor(__len / 64))
	for __index = 1, __len, __step do
		local __byte_val: number = __string_byte(data, __index) or 0
		__hash = (__hash * 31 + __byte_val) % 16777213
	end
	return __hash
end

local function __busted_asset(file_name: string): string?
	local __folder: string = __media_folder()
	local __path: string = __folder .. "/" .. file_name
	local __readfile = __exec.readfile
	if __readfile == nil then
		return __custom_asset(__path)
	end
	local __ok: boolean, __data: any = __pcall(__readfile, __path)
	if not __ok or __type(__data) ~= "string" or #(__data :: string) == 0 then
		return __custom_asset(__path)
	end

	local __raw_data: string = __data :: string
	local __hash: number = __hash_bytes(__raw_data)
	local __cache_dir: string = __folder .. "/.cache"
	local __ext: string = __string_match(file_name, "%.(%w+)$") or "png"
	local __cache_path: string = __cache_dir .. "/" .. __string_format("%x", __hash) .. "." .. __ext
	local __cached: boolean = __pcall(function()
		if not __safe_isfolder(__cache_dir) then
			__safe_makefolder(__cache_dir)
		end
		if not __safe_isfile(__cache_path) and __exec.writefile ~= nil then
			__exec.writefile(__cache_path, __raw_data)
		end
	end)
	return __custom_asset(__cached and __cache_path or __path)
end

local function __api_base(): string?
	local __genv: { [string]: any }? = nil
	if __exec.getgenv ~= nil then
		local __ok: boolean, __res: any = __pcall(__exec.getgenv)
		if __ok and __type(__res) == "table" then
			__genv = __res :: { [string]: any }
		end
	end

	local __override: any = if __genv ~= nil then __rawget(__genv, "ZENTHRA_SHEET_API") else nil
	local __base_raw: any = __override
	if __base_raw == nil then
		local __pascal: any = __zenthra.SheetApiUrl
		local __snake: any = __zenthra.sheet_api_url
		if __type(__pascal) == "string" and __pascal ~= "" and __pascal ~= __default_sheet_api then
			__base_raw = __pascal
		elseif __type(__snake) == "string" and __snake ~= "" and __snake ~= __default_sheet_api then
			__base_raw = __snake
		else
			__base_raw = __pascal or __snake or ""
		end
	end

	local __base: string = __tostring(__base_raw)
	__base = __string_gsub(__base, "^%s+", "")
	__base = __string_gsub(__base, "%s+$", "")
	__base = __string_gsub(__base, "/+$", "")
	if __string_match(__base, "^https?://") == nil then
		return nil
	end
	return __base
end

local function __decode_sheet_body(body: string): ({ string }?, any)
	local __ok: boolean, __decoded: any = __pcall(function(): any
		return __http:JSONDecode(body)
	end)
	if not __ok or __type(__decoded) ~= "table" then
		return nil, "Bad API response"
	end
	if not __decoded.ok then
		return nil, __tostring(__decoded.error or "API error")
	end
	if not __decoded.multi or __type(__decoded.images) ~= "table" or #__decoded.images == 0 then
		return nil, "API returned no pages"
	end

	local __pages: { string } = {}
	for __index, __encoded in __ipairs(__decoded.images :: { string }) do
		local __bytes: string? = __base64_decode(__encoded)
		if __type(__bytes) ~= "string" or #(__bytes :: string) == 0 then
			return nil, "Could not decode page " .. __tostring(__index)
		end
		__pages[__index] = __bytes :: string
	end

	local __ext: string = if (__decoded.ext == "jpg" or __decoded.ext == "png") then __decoded.ext else "jpg"
	local __meta: __media_meta = {
		cols = __decoded.cols,
		cellW = __decoded.cellW,
		cellH = __decoded.cellH,
		count = __decoded.count,
		counts = __decoded.counts,
		delayMs = __decoded.delayMs or 100,
		ext = __ext,
	}
	return __pages, __meta
end

local function __http_body(
	url: string,
	method: string?,
	headers: { [string]: string }?,
	body: string?
): (string?, number?)
	local __send = __request_fn()
	if __send == nil then
		return nil, nil
	end
	local __ok: boolean, __response: any = __pcall(__send, {
		Url = url,
		Method = method or "GET",
		Headers = headers,
		Body = body,
	})
	if __ok and __type(__response) == "table" and __type(__response.Body) == "string" and #__response.Body > 0 then
		return __response.Body :: string, (__response.StatusCode or __response.Status) :: number?
	end
	return nil, nil
end

local function __download_media_local(media_url: string): string?
	local __referer: string = __string_match(media_url, "^(https?://[^/]+)") or ""
	local __body: string?, __status: number? = __http_body(media_url, "GET", {
		["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36",
		["Accept"] = "image/avif,image/webp,image/apng,image/*,video/*,*/*;q=0.8",
		["Referer"] = __referer .. "/",
	})
	if __type(__body) ~= "string" or #(__body :: string) < 32 then
		return nil
	end
	if __status ~= nil and __status ~= 200 then
		return nil
	end
	local __raw: string = __body :: string
	local __head: string = __string_lower(__string_sub(__raw, 1, 200))
	if __string_find(__head, "<!doctype", 1, true) ~= nil
		or __string_find(__head, "<html", 1, true) ~= nil
		or __string_find(__head, "just a moment", 1, true) ~= nil
	then
		return nil
	end
	return __raw
end

local function __should_upload_fallback(err: any): boolean
	local __low: string = __string_lower(__tostring(err or ""))
	return __string_find(__low, "cloudflare", 1, true) ~= nil
		or __string_find(__low, "403", 1, true) ~= nil
		or __string_find(__low, "bot", 1, true) ~= nil
		or __string_find(__low, "could not read", 1, true) ~= nil
		or __string_find(__low, "challenge", 1, true) ~= nil
		or __string_find(__low, "avif", 1, true) ~= nil
end

local function __fetch_media(media_url: string): (any, any)
	local __base: string? = __api_base()
	if __base == nil then
		return nil, "API URL must start with http"
	end
	if __type(media_url) ~= "string" or media_url == "" then
		return nil, "Enter a media URL"
	end

	local __query: string = "&multi=1&quality=original&fmt=jpg&format=json"
	local __full: string = __base .. "/sheet?url=" .. __url_encode(media_url) .. __query
	local __body: string? = __select(1, __http_body(__full, "GET"))
	local __last_err: any = "Request failed, is the API up?"
	if __body ~= nil then
		local __pages: { string }?, __meta: any = __decode_sheet_body(__body)
		if __pages ~= nil then
			return __pages, __meta
		end
		__last_err = __meta
		if not __should_upload_fallback(__meta) then
			return nil, __meta
		end
	end

	local __bytes: string? = __download_media_local(media_url)
	if __bytes == nil then
		return nil, __last_err
	end

	local __encoded: string? = __base64_encode(__bytes)
	if __type(__encoded) ~= "string" or __encoded == "" then
		return nil, "Could not encode media for upload"
	end

	local __file_name: string = __string_match(media_url, "([^/\\?]+)%.[%w]+$")
		or __string_match(media_url, "([^/\\?]+)$")
		or "upload.bin"
	local __ok_enc: boolean, __payload: any = __pcall(function(): string
		return __http:JSONEncode({ data = __encoded, name = __file_name })
	end)
	if not __ok_enc or __type(__payload) ~= "string" then
		return nil, "Could not encode media payload"
	end

	local __uploaded: string? = __select(
		1,
		__http_body(
			__base .. "/sheet?" .. __string_sub(__query, 2),
			"POST",
			{ ["Content-Type"] = "application/json" },
			__payload :: string
		)
	)
	if __uploaded == nil then
		return nil, "Upload to API failed - is the API up and recent?"
	end
	return __decode_sheet_body(__uploaded)
end

local function __sniff_media_ext(data: string): string?
	if __type(data) ~= "string" or #data < 12 then
		return nil
	end
	if __string_sub(data, 1, 8) == "\137PNG\r\n\26\n" then
		return "png"
	end
	local __b1: number? = __string_byte(data, 1)
	local __b2: number? = __string_byte(data, 2)
	if __b1 == 0xFF and __b2 == 0xD8 then
		return "jpg"
	end
	if __string_sub(data, 1, 4) == "GIF8" then
		return "gif"
	end
	if __string_sub(data, 1, 4) == "RIFF" and __string_sub(data, 9, 12) == "WEBP" then
		return "webp"
	end
	if __string_sub(data, 1, 2) == "BM" then
		return "bmp"
	end
	if __string_sub(data, 5, 8) == "ftyp" then
		local __brand: string = __string_lower(__string_sub(data, 9, 12))
		if __string_find(__brand, "avif", 1, true) ~= nil or __string_find(__brand, "avis", 1, true) ~= nil then
			return "avif"
		end
		if __string_find(__brand, "heic", 1, true) ~= nil
			or __string_find(__brand, "heif", 1, true) ~= nil
			or __string_find(__brand, "mif1", 1, true) ~= nil
		then
			return "heic"
		end
		if __string_find(__brand, "mp4", 1, true) ~= nil
			or __string_find(__brand, "isom", 1, true) ~= nil
			or __string_find(__brand, "iso2", 1, true) ~= nil
		then
			return "mp4"
		end
	end
	if __b1 == 0x1A and __b2 == 0x45 then
		return "webm"
	end
	return nil
end

local function __sanitize_base_name(save_name: string?): string
	local __base: string = __tostring(save_name or "")
	__base = __string_gsub(__base, '[\\/:%*%?"<>|]', "")
	__base = __string_gsub(__base, "^%s+", "")
	__base = __string_gsub(__base, "%s+$", "")
	__base = __string_gsub(__base, "%.%w+$", "")
	if __base == "" then
		__base = "media_" .. __tostring(__os_time())
	end
	return __base
end

local function __purge_media_base(base: string): ()
	local __folder: string = __media_folder()
	for _, __ext in __ipairs(__purge_exts) do
		__safe_delfile(__folder .. "/" .. base .. "." .. __ext)
		__safe_delfile(__folder .. "/" .. base .. "." .. __ext .. ".json")
		local __page_idx: number = 2
		while __safe_isfile(__folder .. "/" .. base .. ".p" .. __tostring(__page_idx) .. "." .. __ext) do
			__safe_delfile(__folder .. "/" .. base .. ".p" .. __tostring(__page_idx) .. "." .. __ext)
			__page_idx += 1
		end
	end
end

local function __save_raw_still(bytes: string, ext: string, save_name: string?): (boolean, string)
	local __base: string = __sanitize_base_name(save_name)
	local __file_name: string = __base .. "." .. ext
	local __writefile = __exec.writefile
	if __writefile == nil then
		return false, "Could not write the files"
	end
	local __ok: boolean = __pcall(function()
		__ensure_folder()
		__purge_media_base(__base)
		__writefile(__media_folder() .. "/" .. __file_name, bytes)
	end)
	if not __ok then
		return false, "Could not write the files"
	end
	return true, __file_name
end

local function __convert_still_via_api(bytes: string, file_name: string): ({ string }?, any)
	local __base: string? = __api_base()
	if __base == nil then
		return nil, "API URL must start with http"
	end
	local __encoded: string? = __base64_encode(bytes)
	if __type(__encoded) ~= "string" or __encoded == "" then
		return nil, "Could not encode media for upload"
	end
	local __ok_enc: boolean, __payload: any = __pcall(function(): string
		return __http:JSONEncode({ data = __encoded, name = file_name })
	end)
	if not __ok_enc or __type(__payload) ~= "string" then
		return nil, "Could not encode media payload"
	end
	local __uploaded: string? = __select(
		1,
		__http_body(
			__base .. "/sheet?multi=1&quality=original&fmt=png&format=json",
			"POST",
			{ ["Content-Type"] = "application/json" },
			__payload :: string
		)
	)
	if __uploaded == nil then
		return nil, "Upload to API failed - is the API up and recent?"
	end
	local __pages: { string }?, __meta: any = __decode_sheet_body(__uploaded)
	if __pages == nil then
		return nil, __meta
	end
	return __pages, __meta
end

local function __save_media(media_url: string, save_name: string?): (boolean, any)
	if not __has_filesystem() then
		return false, "This executor has no file access"
	end
	local __writefile = __exec.writefile
	if __writefile == nil then
		return false, "This executor has no file access"
	end

	local __local_bytes: string? = __download_media_local(media_url)
	local __sniffed: string? = if __local_bytes ~= nil then __sniff_media_ext(__local_bytes) else nil
	if __local_bytes ~= nil and __sniffed ~= nil and __native_still[__sniffed] then
		local __ext: string = if __sniffed == "jpeg" then "jpg" else __sniffed
		return __save_raw_still(__local_bytes, __ext, save_name)
	end

	if __local_bytes ~= nil and (__sniffed == "avif" or __sniffed == "heic") then
		local __pages: { string }?, __meta: any = __convert_still_via_api(__local_bytes, "upload." .. __sniffed)
		if __pages == nil then
			return false, __meta
		end
		local __base: string = __sanitize_base_name(save_name)
		local __ext: string = if (__meta.ext == "png" or __meta.ext == "jpg") then __meta.ext else "png"
		local __file_name: string = __base .. "." .. __ext
		local __ok: boolean = __pcall(function()
			__ensure_folder()
			__purge_media_base(__base)
			__writefile(__media_folder() .. "/" .. __file_name, __pages[1])
		end)
		if not __ok then
			return false, "Could not write the files"
		end
		return true, __file_name
	end

	local __pages_any: any, __meta: any = __fetch_media(media_url)
	if __pages_any == nil then
		return false, __meta
	end
	local __pages: { string } = __pages_any :: { string }
	local __base: string = __sanitize_base_name(save_name)

	if #__pages == 1 and ((__meta.count or 1) <= 1) then
		local __ext: string = if (__meta.ext == "png" or __meta.ext == "jpg") then __meta.ext else "jpg"
		local __file_name: string = __base .. "." .. __ext
		local __ok: boolean = __pcall(function()
			__ensure_folder()
			__purge_media_base(__base)
			__writefile(__media_folder() .. "/" .. __file_name, __pages[1])
		end)
		if not __ok then
			return false, "Could not write the files"
		end
		return true, __file_name
	end

	local __page_ext: string = if __type(__meta.ext) == "string" and __meta.ext ~= "" then __meta.ext else "jpg"
	local __names: { string } = { __base .. "." .. __page_ext }
	for __index = 2, #__pages do
		__names[__index] = __base .. ".p" .. __tostring(__index) .. "." .. __page_ext
	end

	local __ok: boolean = __pcall(function()
		__ensure_folder()
		__purge_media_base(__base)
		local __folder: string = __media_folder()
		for __index, __bytes in __ipairs(__pages) do
			__writefile(__folder .. "/" .. __names[__index], __bytes)
		end
		local __json_text: string = __http:JSONEncode({
			cols = __meta.cols,
			cellW = __meta.cellW,
			cellH = __meta.cellH,
			count = __meta.count,
			counts = __meta.counts,
			delayMs = __meta.delayMs,
			pages = __names,
			ext = __page_ext,
		})
		__writefile(__folder .. "/" .. __names[1] .. ".json", __json_text)
	end)
	if not __ok then
		return false, "Could not write the files"
	end
	return true, __names[1]
end

local function __list_media(): { string }
	local __names: { string } = { "None" }
	local __folder: string = __media_folder()
	if not __has_filesystem() or not __safe_isfolder(__folder) then
		return __names
	end
	local __listfiles = __exec.listfiles
	if __listfiles == nil then
		return __names
	end
	local __ok: boolean, __files: any = __pcall(__listfiles, __folder)
	if not __ok or __type(__files) ~= "table" then
		return __names
	end
	for _, __file in __ipairs(__files :: { string }) do
		local __name: string? = __string_match(__file, "([^/\\]+)$")
		if __name ~= nil and __name ~= ".cache" then
			local __lower_name: string = __string_lower(__name)
			if __string_match(__lower_name, "%.p%d+%.%w+$") == nil
				and __string_match(__lower_name, "%.json$") == nil
			then
				local __ext: string? = __string_match(__lower_name, "%.(%w+)$")
				if __ext ~= nil then
					if __ext == "png"
						or __ext == "jpg"
						or __ext == "jpeg"
						or __ext == "webp"
						or __ext == "bmp"
						or __ext == "gif"
						or __ext == "mp4"
						or __ext == "webm"
						or __ext == "mov"
					then
						__table_insert(__names, __name)
					end
				end
			end
		end
	end
	return __names
end

local function __delete_media(name: string): (boolean, any)
	if __type(name) ~= "string" or name == "" or name == "None" then
		return false, "Select a media file first"
	end
	local __delfile = __exec.delfile
	if __delfile == nil then
		return false, "Executor does not support delfile"
	end
	if __string_find(name, "rbxassetid://", 1, true) ~= nil or __string_find(name, "http", 1, true) ~= nil then
		return false, "Cannot delete remote/asset backgrounds"
	end
	local __path: string = __media_folder() .. "/" .. name
	if __exec.isfile ~= nil and not __safe_isfile(__path) then
		return false, "File not found"
	end
	local __ok: boolean, __err: any = __pcall(function()
		__delfile(__path)
		__safe_delfile(__path .. ".json")
		local __page_base: string = __path
		__page_base = __string_gsub(__page_base, "%.png$", "")
		__page_base = __string_gsub(__page_base, "%.jpe?g$", "")
		__page_base = __string_gsub(__page_base, "%.webm$", "")
		__page_base = __string_gsub(__page_base, "%.mp4$", "")
		__page_base = __string_gsub(__page_base, "%.gif$", "")
		if __page_base ~= __path then
			for _, __pext in __ipairs(__page_delete_exts) do
				local __n: number = 2
				while __safe_isfile(__page_base .. ".p" .. __tostring(__n) .. "." .. __pext) do
					__safe_delfile(__page_base .. ".p" .. __tostring(__n) .. "." .. __pext)
					__n += 1
				end
			end
		end
	end)
	if not __ok then
		return false, __tostring(__err)
	end
	return true, name
end

local function __resolve_window(window: __window_api?): any
	if window ~= nil then
		return window
	end
	return __zenthra.Windows[1] or __zenthra.windows[1]
end

local function __window_media(window: __window_api?): (any, any, any)
	local __win: any = __resolve_window(window)
	if __win == nil then
		return nil, nil, nil
	end
	return (__win.BgCanvas or __win.bg_canvas),
		(__win.Wallpaper or __win.wallpaper),
		(__win.BgVideo or __win.bg_video)
end

local function __stop_media(window: __window_api?): ()
	__bump_seq()
	__set_active(false)
	local __canvas: any, __image: any, __video: any = __window_media(window)
	if __video ~= nil then
		__pcall(function()
			__video:Pause()
		end)
		__video.Visible = false
		__pcall(function()
			__video.Video = ""
		end)
	end
	if __image ~= nil then
		__image.Image = ""
		__image.ImageTransparency = 1
		__image.ImageRectOffset = __v2_zero
		__image.ImageRectSize = __v2_zero
		local __preload: Instance? = __preloads[__image]
		if __preload ~= nil then
			__pcall(__preload.Destroy, __preload)
			__preloads[__image] = nil
		end
	end
	if __canvas ~= nil then
		__canvas.Visible = false
	end
end

local function __set_opacity(value: number, window: __window_api?): ()
	local __opacity: number = __set_stored_opacity(__tonumber(value) or 0.5)
	local __canvas: any, __image: any, __video: any = __window_media(window)
	if __canvas == nil then
		return
	end
	if __image ~= nil and __image.Image ~= "" then
		__image.ImageTransparency = 1 - __opacity
	end
	__canvas.GroupTransparency = (__video ~= nil and __video.Visible) and (1 - __opacity) or 0
	if __is_active then
		__canvas.Visible = __opacity > 0.004
	end
end

local function __show_static(asset: string, window: __window_api?): ()
	__stop_media(window)
	local __canvas: any, __image: any = __window_media(window)
	if __canvas == nil or __image == nil or __type(asset) ~= "string" or asset == "" then
		return
	end
	__canvas.Visible = true
	__image.Visible = true
	__image.ImageRectOffset = __v2_zero
	__image.ImageRectSize = __v2_zero
	__image.Image = asset
	__image.ScaleType = __enum.ScaleType.Stretch
	__set_active(true)
	__set_opacity(__opacity_value, window)
end

local function __play_pages(assets: { string }, meta: __media_meta, window: __window_api?): ()
	__stop_media(window)
	local __seq: number = __bump_seq()
	local __win: any = __resolve_window(window)
	local __canvas: any, __image: any = __window_media(window)
	local __meta_any: any = meta
	local __total_count: number = __tonumber(__meta_any and (__meta_any.count or __meta_any.frames)) or 0
	if __canvas == nil or __image == nil or __meta_any == nil or __total_count < 1 then
		return
	end

	local __cell_w: number = __tonumber(__meta_any.cellW or __meta_any.frame_w) or 0
	local __cell_h: number = __tonumber(__meta_any.cellH or __meta_any.frame_h) or 0
	local __cols: number = __math_max(1, __tonumber(__meta_any.cols) or 1)
	local __counts_tbl: { number }? = __meta_any.counts

	local __frames: { __frame_entry } = __table_create(__total_count)
	local __written: number = 0
	for __page_idx, __asset in __ipairs(assets) do
		local __per_page: number = (if __counts_tbl ~= nil then __counts_tbl[__page_idx] else nil) or __total_count
		for __index = 0, __per_page - 1 do
			__written += 1
			__frames[__written] = {
				__asset,
				(__index % __cols) * __cell_w,
				__math_floor(__index / __cols) * __cell_h,
			}
			if __written >= __total_count then
				break
			end
		end
		if __written >= __total_count then
			break
		end
	end
	if __written == 0 then
		return
	end

	local __proxies: { [string]: ImageLabel } = {}
	local __preload: Folder? = nil
	if __written > 1 then
		local __ok_f: boolean, __folder: any = __pcall(__inst, "Folder")
		if __ok_f and __folder ~= nil then
			local __folder_inst: Folder = __folder :: Folder
			__folder_inst.Name = __random_preload_name()
			__folder_inst.Parent = __image
			__preload = __folder_inst
			__preloads[__image] = __folder_inst
			for _, __asset in __ipairs(assets) do
				local __ok_p: boolean, __proxy: any = __pcall(__inst, "ImageLabel")
				if __ok_p and __proxy ~= nil then
					local __proxy_lbl: ImageLabel = __proxy :: ImageLabel
					__proxy_lbl.Size = __u2_off(1, 1)
					__proxy_lbl.BackgroundTransparency = 1
					__proxy_lbl.ImageTransparency = 0.996
					__proxy_lbl.Image = __asset
					__proxy_lbl.Parent = __folder_inst
					__proxies[__asset] = __proxy_lbl
				end
			end
		end
	end

	__canvas.Visible = true
	__image.Visible = true
	__image.Image = __frames[1][1]
	__image.ImageRectSize = __v2(__cell_w, __cell_h)
	__image.ImageRectOffset = __v2(__frames[1][2], __frames[1][3])
	__image.ScaleType = __enum.ScaleType.Stretch
	__set_active(true)
	__set_opacity(__opacity_value, window)

	if __written == 1 then
		if __preload ~= nil then
			__pcall(__preload.Destroy, __preload)
			__preloads[__image] = nil
		end
		return
	end

	local __raw_delay_ms: number = __tonumber(__meta_any.delayMs)
		or (if __tonumber(__meta_any.fps) ~= nil and (__tonumber(__meta_any.fps) :: number) > 0
			then (1000 / (__tonumber(__meta_any.fps) :: number))
			else 100)
	local __frame_delay: number = __math_max(1 / 60, __raw_delay_ms / 1000)
	local __holder_ref: GuiObject? = if __win ~= nil then (__win.Holder or __win.holder) else nil

	__task_spawn(function()
		local __deadline: number = __clock() + 2
		while __seq == __media_any.Seq and __image.Parent ~= nil and __clock() < __deadline do
			local __ready: boolean = true
			for _, __proxy in __pairs(__proxies) do
				if not __proxy.IsLoaded then
					__ready = false
					break
				end
			end
			if __ready then
				break
			end
			__task_wait(0.05)
		end

		if __seq ~= __media_any.Seq or __image.Parent == nil then
			if __preload ~= nil and __preloads[__image] == __preload then
				__pcall(__preload.Destroy, __preload)
				__preloads[__image] = nil
			end
			return
		end

		local __guard: number = __clock() + 3
		local __index: number = 1
		local __current: string = __frames[1][1]
		while __seq == __media_any.Seq and __image.Parent ~= nil do
			if __holder_ref ~= nil and not __holder_ref.Visible then
				__task_wait(0.25)
			else
				__task_wait(__frame_delay)
				if __seq ~= __media_any.Seq or __image.Parent == nil then
					break
				end
				local __next_index: number = (__index % __written) + 1
				local __frame: __frame_entry = __frames[__next_index]
				local __frame_asset: string = __frame[1]
				local __proxy: ImageLabel? = __proxies[__frame_asset]
				if not (__frame_asset ~= __current and __proxy ~= nil and not __proxy.IsLoaded and __clock() < __guard) then
					__index = __next_index
					if __frame_asset ~= __current then
						__current = __frame_asset
						__image.Image = __current
					end
					__image.ImageRectOffset = __v2(__frame[2], __frame[3])
				end
			end
		end

		if __preload ~= nil and __preloads[__image] == __preload then
			__pcall(__preload.Destroy, __preload)
			__preloads[__image] = nil
		end
	end)
end

local function __apply_media(name: any, window: __window_api?): ()
	__bump_seq()
	local __resolved_name: any = name
	if __type(__resolved_name) == "table" then
		__resolved_name = __resolved_name[1]
	end
	if __type(__resolved_name) ~= "string" or __resolved_name == "" or __resolved_name == "None" then
		__stop_media(window)
		return
	end

	local __media_name: string = __resolved_name :: string
	if __string_find(__media_name, "rbxassetid://", 1, true) ~= nil then
		__show_static(__media_name, window)
		return
	end

	local __meta_path: string = __media_folder() .. "/" .. __media_name .. ".json"
	local __readfile = __exec.readfile
	if __exec.isfile ~= nil and __readfile ~= nil and __safe_isfile(__meta_path) then
		local __ok: boolean, __meta: any = __pcall(function(): any
			return __http:JSONDecode(__readfile(__meta_path))
		end)
		if __ok and __type(__meta) == "table" and __meta.count ~= nil and __type(__meta.pages) == "table" then
			local __assets: { string } = {}
			for __index, __page in __ipairs(__meta.pages :: { string }) do
				local __asset: string? = __busted_asset(__page)
				if __asset == nil or __asset == "" then
					__stop_media(window)
					return
				end
				__assets[__index] = __asset
			end
			__play_pages(__assets, __meta :: __media_meta, window)
			return
		end
	end

	local __asset: string? = __busted_asset(__media_name)
	if __asset == nil or __asset == "" then
		__stop_media(window)
		return
	end
	__show_static(__asset, window)
end

__media_any.__api_base = __api_base
__media_any.api_base = __api_base
__media_any.ApiBase = __api_base

__media_any.__fetch = __fetch_media
__media_any.fetch = __fetch_media
__media_any.Fetch = __fetch_media

__media_any.__save = __save_media
__media_any.save = __save_media
__media_any.Save = __save_media

__media_any.__list = __list_media
__media_any.list = __list_media
__media_any.List = __list_media

__media_any.__delete = __delete_media
__media_any.delete = __delete_media
__media_any.Delete = __delete_media

__media_any.__stop = __stop_media
__media_any.stop = __stop_media
__media_any.Stop = __stop_media

__media_any.__set_opacity = __set_opacity
__media_any.set_opacity = __set_opacity
__media_any.SetOpacity = __set_opacity

__media_any.__show_static = __show_static
__media_any.show_static = __show_static
__media_any.ShowStatic = __show_static

__media_any.__play_pages = __play_pages
__media_any.play_pages = __play_pages
__media_any.PlayPages = __play_pages

__media_any.__apply = __apply_media
__media_any.apply = __apply_media
__media_any.Apply = __apply_media

return __media
