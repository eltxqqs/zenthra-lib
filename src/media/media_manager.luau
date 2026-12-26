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
local __st = __rt.stdlib
local __http: any = __core.services.http
local __enc_svc: any = __core.services.encoding_service

local __v2_zero: Vector2 = __ctor.v2(0, 0)

local __default_media_folder: string = "Zenthra/backgrounds"
local __default_sheet_api: string = "https://aixkmz819h.apps.bot-hosting.cloud"
local __fallback_sheet_apis: { string } = {
	"https://aixkmz819h.apps.bot-hosting.cloud",
	"http://localhost:20035",
	"http://127.0.0.1:20035",
}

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
local __media_proxy: any = (__state.core_proxy :: any).Media
local __preloads: { [Instance]: Instance } = __st.setmetatable({}, { __mode = "k" })
local __internal_paused_wins: { [any]: boolean } = __st.setmetatable({}, { __mode = "k" })
local __dirty_files: { [string]: boolean } = {}
local __local_applied_cache: { [string]: any } = {}
local __active_resume: (() -> ())? = nil

local function __wake_playback(): ()
	local __fn: (() -> ())? = __active_resume
	if __fn ~= nil then
		__st.pcall(__fn)
	end
end

local __ms: {
	seq: number,
	active: boolean,
	paused: boolean,
	opacity: number,
} = {
	seq = 0,
	active = false,
	paused = false,
	opacity = 0.5,
}

__media_any.Seq = __ms.seq
__media_any.seq = __ms.seq
__media_any.Active = __ms.active
__media_any.active = __ms.active
__media_any.Opacity = __ms.opacity
__media_any.opacity = __ms.opacity
__media_any.Preloads = __preloads
__media_any.preloads = __preloads

__st.setmetatable(__media_any, {
	__index = function(_self_tbl: any, __key: any): any
		if __key == "Paused" or __key == "paused" then
			return __ms.paused
		end
		return nil
	end,
	__newindex = function(__self_tbl: any, __key: any, __val: any): ()
		if __key == "Paused" or __key == "paused" then
			local __flag: boolean = __val == true
			if __ms.paused ~= __flag then
				__ms.paused = __flag
				if not __flag then
					__wake_playback()
				end
			end
			return
		end
		__st.rawset(__self_tbl, __key, __val)
	end,
})

local function __get_genv(): { [string]: any }?
	if __exec.getgenv ~= nil then
		local __ok: boolean, __res: any = __st.pcall(__exec.getgenv)
		if __ok and __st.type(__res) == "table" then
			return __res :: { [string]: any }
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
	local __g_tbl: any = _G
	if __st.type(__g_tbl) == "table" then
		local __val = __st.rawget(__g_tbl, __name)
		if __val ~= nil then
			return __val
		end
	end
	return nil
end

local function __current_seq(): number
	local __p: number? = __st.tonumber(__media_any.Seq)
	local __s: number? = __st.tonumber(__media_any.seq)
	if __p ~= nil and __p ~= __ms.seq then
		__ms.seq = __p
		__media_any.seq = __p
	elseif __s ~= nil and __s ~= __ms.seq then
		__ms.seq = __s
		__media_any.Seq = __s
	end
	return __ms.seq
end

local function __bump_seq(): number
	local __next_seq: number = __current_seq() + 1
	__ms.seq = __next_seq
	__media_any.Seq = __next_seq
	__media_any.seq = __next_seq
	return __next_seq
end

local function __set_active(__state_val: boolean): ()
	__ms.active = __state_val
	__media_any.Active = __state_val
	__media_any.active = __state_val
end

local function __set_paused(__state_val: boolean): ()
	local __flag: boolean = __state_val == true
	__ms.paused = __flag
	if not __flag then
		__wake_playback()
	end
end

local function __is_paused(): boolean
	return __ms.paused
end

local function __set_stored_opacity(__value: number): number
	local __clamped: number = __st.math.clamp(__value, 0, 1)
	__ms.opacity = __clamped
	__media_any.Opacity = __clamped
	__media_any.opacity = __clamped
	return __clamped
end

local function __random_preload_name(): string
	local __env: any = __core.env
	local __fn: any = __env.__random_name or __env.random_name
	if __st.type(__fn) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__fn)
		if __ok and __st.type(__res) == "string" and __res ~= "" then
			return __res :: string
		end
	end
	return "Layer_" .. __st.tostring(__st.math.random(100000, 999999))
end

local function __media_folder(): string
	local __pascal: any = __zenthra.MediaFolder
	local __snake: any = __zenthra.media_folder
	if __st.type(__pascal) == "string" and __pascal ~= "" and __pascal ~= __default_media_folder then
		return __pascal :: string
	end
	if __st.type(__snake) == "string" and __snake ~= "" and __snake ~= __default_media_folder then
		return __snake :: string
	end
	if __st.type(__pascal) == "string" and __pascal ~= "" then
		return __pascal :: string
	end
	if __st.type(__snake) == "string" and __snake ~= "" then
		return __snake :: string
	end
	return __default_media_folder
end

local function __get_applied_cache(): { [string]: any }
	local __genv = __get_genv()
	if __genv ~= nil then
		local __existing = __st.rawget(__genv, "__ZenthraMediaApplied")
		if __st.type(__existing) ~= "table" then
			__existing = {}
			__st.rawset(__genv, "__ZenthraMediaApplied", __existing)
		end
		return __existing :: { [string]: any }
	end
	return __local_applied_cache
end

local function __cache_key(__name: string): string
	return __media_folder() .. "/" .. __name
end

local function __invalidate_media_cache(__name: string): ()
	local __cache = __get_applied_cache()
	local __key: string = __cache_key(__name)
	__cache[__key] = nil
	__cache[__name] = nil
end

local function __mark_dirty(__name: string): ()
	__dirty_files[__cache_key(__name)] = true
	__invalidate_media_cache(__name)
end

local function __has_filesystem(): boolean
	return __core.env.filesystem == true and __exec.listfiles ~= nil
end

local function __safe_isfile(__path: string): boolean
	local __fn = __exec.isfile
	if __fn == nil then
		return false
	end
	local __ok: boolean, __exists: any = __st.pcall(__fn, __path)
	return __ok and __exists == true
end

local function __safe_isfolder(__path: string): boolean
	local __fn = __exec.isfolder
	if __fn == nil then
		return false
	end
	local __ok: boolean, __exists: any = __st.pcall(__fn, __path)
	return __ok and __exists == true
end

local function __safe_makefolder(__path: string): ()
	local __fn = __exec.makefolder
	if __fn ~= nil then
		__st.pcall(__fn, __path)
	end
end

local function __safe_delfile(__path: string): ()
	local __fn = __exec.delfile
	if __fn ~= nil then
		__st.pcall(__fn, __path)
	end
end

local function __ensure_folder(): boolean
	if not __core.env.filesystem then
		return false
	end
	local __folder: string = __media_folder()
	local __root: string? = __st.string.match(__folder, "^([^/\\]+)")
	__st.pcall(function()
		if __root ~= nil and not __safe_isfolder(__root) then
			__safe_makefolder(__root)
		end
		if not __safe_isfolder(__folder) then
			__safe_makefolder(__folder)
		end
	end)
	return __safe_isfolder(__folder)
end

local function __url_encode(__text: string): string
	if __st.type(__text) ~= "string" then
		return ""
	end
	local __encoded: string = __st.string.gsub(__text, "[^%w%-_%.~]", function(__ch: string): string
		return __st.string.format("%%%02X", __st.string.byte(__ch) or 0)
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
	local __syn_tbl: any = __exec.syn or __find_global("syn")
	if __st.type(__syn_tbl) == "table" and __st.typeof(__syn_tbl.request) == "function" then
		return __syn_tbl.request
	end
	local __fluxus_tbl: any = __find_global("fluxus")
	if __st.type(__fluxus_tbl) == "table" and __st.typeof(__fluxus_tbl.request) == "function" then
		return __fluxus_tbl.request
	end
	local __http_tbl: any = __find_global("http")
	if __st.type(__http_tbl) == "table" and __st.typeof(__http_tbl.request) == "function" then
		return __http_tbl.request
	end
	return nil
end

local function __custom_asset(__path: string): string?
	local __getter: any = __exec.getcustomasset or __exec.getsynasset
	if __getter == nil then
		local __syn_tbl: any = __exec.syn or __find_global("syn")
		if __st.type(__syn_tbl) == "table" and __st.typeof(__syn_tbl.getcustomasset) == "function" then
			__getter = __syn_tbl.getcustomasset
		end
	end
	if __getter == nil then
		local __alt: any = __find_global("get_custom_asset")
		if __st.typeof(__alt) == "function" then
			__getter = __alt
		end
	end
	if __getter == nil then
		return nil
	end
	local __ok: boolean, __asset: any = __st.pcall(__getter, __path)
	if __ok and __st.type(__asset) == "string" and __asset ~= "" then
		return __asset :: string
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
	local __buf_lib: any = __st.buffer
	if __enc_svc ~= nil and __buf_lib ~= nil and __st.type(__enc_svc.Base64Decode) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__enc_svc.Base64Decode, __enc_svc, __buf_lib.fromstring(__raw_text))
		if __ok and __st.typeof(__res) == "buffer" and __buf_lib.len(__res) > 0 then
			return __buf_lib.tostring(__res)
		end
	end
	return nil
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
	local __buf_lib: any = __st.buffer
	if __enc_svc ~= nil and __buf_lib ~= nil and __st.type(__enc_svc.Base64Encode) == "function" then
		local __ok: boolean, __res: any = __st.pcall(__enc_svc.Base64Encode, __enc_svc, __buf_lib.fromstring(__raw_text))
		if __ok and __st.typeof(__res) == "buffer" and __buf_lib.len(__res) > 0 then
			return __buf_lib.tostring(__res)
		end
	end
	return nil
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

local function __hash_bytes(__data: string): number
	local __len: number = #__data
	local __hash: number = __len % 16777213
	local __step: number = __st.math.max(1, __st.math.floor(__len / 64))
	for __index = 1, __len, __step do
		local __byte_val: number = __st.string.byte(__data, __index) or 0
		__hash = (__hash * 31 + __byte_val) % 16777213
	end
	return __hash
end

local function __busted_asset(__file_name: string): string?
	local __folder: string = __media_folder()
	local __path: string = __folder .. "/" .. __file_name
	if not __dirty_files[__path] then
		return __custom_asset(__path)
	end
	__dirty_files[__path] = nil

	local __readfile = __exec.readfile
	if __readfile == nil then
		return __custom_asset(__path)
	end
	local __ok: boolean, __data: any = __st.pcall(__readfile, __path)
	if not __ok or __st.type(__data) ~= "string" or #(__data :: string) == 0 then
		return __custom_asset(__path)
	end

	local __raw_data: string = __data :: string
	local __hash: number = __hash_bytes(__raw_data)
	local __cache_dir: string = __folder .. "/.cache"
	local __ext: string = __st.string.match(__file_name, "%.(%w+)$") or "png"
	local __cache_path: string = __cache_dir .. "/" .. __st.string.format("%x", __hash) .. "." .. __ext
	local __cached: boolean = __st.pcall(function()
		if not __safe_isfolder(__cache_dir) then
			__safe_makefolder(__cache_dir)
		end
		if not __safe_isfile(__cache_path) and __exec.writefile ~= nil then
			__exec.writefile(__cache_path, __raw_data)
		end
	end)
	return __custom_asset(__cached and __cache_path or __path)
end

local function __api_base_candidates(): { string }
	local __list: { string } = {}
	local __seen: { [string]: boolean } = {}
	local __str = __st.string

	local function __push(__raw: any): ()
		if __st.type(__raw) ~= "string" or __raw == "" then
			return
		end
		local __clean: string = __str.gsub(__raw, "^%s+", "")
		__clean = __str.gsub(__clean, "%s+$", "")
		__clean = __str.gsub(__clean, "/+$", "")
		if __str.match(__clean, "^https?://") ~= nil and not __seen[__clean] then
			__seen[__clean] = true
			__list[#__list + 1] = __clean
		end
	end

	local __genv = __get_genv()
	if __genv ~= nil then
		__push(__st.rawget(__genv, "ZENTHRA_SHEET_API"))
	end

	local __pascal: any = __zenthra.SheetApiUrl
	local __snake: any = __zenthra.sheet_api_url
	if __st.type(__pascal) == "string" and __pascal ~= "" and __pascal ~= __default_sheet_api then
		__push(__pascal)
		__push(__snake)
	elseif __st.type(__snake) == "string" and __snake ~= "" and __snake ~= __default_sheet_api then
		__push(__snake)
		__push(__pascal)
	else
		__push(__pascal)
		__push(__snake)
	end

	for _, __url in __st.ipairs(__fallback_sheet_apis) do
		__push(__url)
	end

	return __list
end

local function __api_base(): string?
	local __candidates: { string } = __api_base_candidates()
	return __candidates[1]
end

local function __remember_api_base(__url: string): ()
	__zenthra.SheetApiUrl = __url
	__zenthra.sheet_api_url = __url
	__st.pcall(function()
		local __genv = __get_genv()
		if __genv ~= nil then
			__st.rawset(__genv, "ZENTHRA_SHEET_API", __url)
		end
	end)
end

local function __decode_sheet_body(__body: string): ({ string }?, any)
	local __ok: boolean, __decoded: any = __st.pcall(function(): any
		return __http:JSONDecode(__body)
	end)
	if not __ok or __st.type(__decoded) ~= "table" then
		return nil, "Bad API response"
	end
	if not __decoded.ok then
		return nil, __st.tostring(__decoded.error or "API error")
	end
	if not __decoded.multi or __st.type(__decoded.images) ~= "table" or #__decoded.images == 0 then
		return nil, "API returned no pages"
	end

	local __pages: { string } = {}
	for __index, __encoded in __st.ipairs(__decoded.images :: { string }) do
		local __bytes: string? = __base64_decode(__encoded)
		if __st.type(__bytes) ~= "string" or #(__bytes :: string) == 0 then
			return nil, "Could not decode page " .. __st.tostring(__index)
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

local function __http_get_raw(__game_obj: any, __url: string): any
	return __game_obj:HttpGet(__url, true)
end

local function __http_body(
	__url: string,
	__method: string?,
	__headers: { [string]: string }?,
	__body: string?
): (string?, number?)
	local __send = __request_fn()
	if __send ~= nil then
		local __ok: boolean, __response: any = __st.pcall(__send, {
			Url = __url,
			Method = __method or "GET",
			Headers = __headers,
			Body = __body,
		})
		if __ok and __st.type(__response) == "table" and __st.type(__response.Body) == "string" and #__response.Body > 0 then
			return __response.Body :: string, (__response.StatusCode or __response.Status) :: number?
		end
	end
	if (__method or "GET") == "GET" and __body == nil and __rt.game_inst ~= nil then
		local __ok_get: boolean, __res_get: any = __st.pcall(__http_get_raw, __rt.game_inst, __url)
		if __ok_get and __st.type(__res_get) == "string" and __res_get ~= "" then
			return __res_get :: string, 200
		end
	end
	return nil, nil
end

local function __download_media_local(__media_url: string): string?
	local __str = __st.string
	local __referer: string = __str.match(__media_url, "^(https?://[^/]+)") or ""
	local __body: string?, __status: number? = __http_body(__media_url, "GET", {
		["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36",
		["Accept"] = "image/avif,image/webp,image/apng,image/*,video/*,*/*;q=0.8",
		["Referer"] = __referer .. "/",
	})
	if __st.type(__body) ~= "string" or #(__body :: string) < 32 then
		return nil
	end
	if __status ~= nil and __status ~= 200 then
		return nil
	end
	local __raw: string = __body :: string
	local __head: string = __str.lower(__str.sub(__raw, 1, 200))
	if __str.find(__head, "<!doctype", 1, true) ~= nil
		or __str.find(__head, "<html", 1, true) ~= nil
		or __str.find(__head, "just a moment", 1, true) ~= nil
	then
		return nil
	end
	return __raw
end

local function __should_upload_fallback(__err: any): boolean
	local __str = __st.string
	local __low: string = __str.lower(__st.tostring(__err or ""))
	return __str.find(__low, "cloudflare", 1, true) ~= nil
		or __str.find(__low, "403", 1, true) ~= nil
		or __str.find(__low, "bot", 1, true) ~= nil
		or __str.find(__low, "could not read", 1, true) ~= nil
		or __str.find(__low, "challenge", 1, true) ~= nil
		or __str.find(__low, "avif", 1, true) ~= nil
end

local function __fetch_media(__media_url: string): ({ string }?, any)
	local __candidates: { string } = __api_base_candidates()
	if #__candidates == 0 then
		return nil, "API URL must start with http"
	end
	if __st.type(__media_url) ~= "string" or __media_url == "" then
		return nil, "Enter a media URL"
	end

	local __query: string = "&multi=1&quality=original&fmt=jpg&format=json"
	local __last_err: any = "Request failed, is the API up?"
	for _, __base in __st.ipairs(__candidates) do
		local __full: string = __base .. "/sheet?url=" .. __url_encode(__media_url) .. __query
		local __body: string? = __st.select(1, __http_body(__full, "GET"))
		if __body ~= nil then
			local __pages: { string }?, __meta: any = __decode_sheet_body(__body)
			if __pages ~= nil then
				__remember_api_base(__base)
				return __pages, __meta
			end
			__last_err = __meta
			if not __should_upload_fallback(__meta) then
				return nil, __meta
			end
		end
	end

	local __bytes: string? = __download_media_local(__media_url)
	if __bytes == nil then
		return nil, __last_err
	end

	local __encoded: string? = __base64_encode(__bytes)
	if __st.type(__encoded) ~= "string" or __encoded == "" then
		return nil, "Could not encode media for upload"
	end

	local __file_name: string = __st.string.match(__media_url, "([^/\\?]+)%.[%w]+$")
		or __st.string.match(__media_url, "([^/\\?]+)$")
		or "upload.bin"
	local __ok_enc: boolean, __payload: any = __st.pcall(function(): string
		return __http:JSONEncode({ data = __encoded, name = __file_name })
	end)
	if not __ok_enc or __st.type(__payload) ~= "string" then
		return nil, "Could not encode media payload"
	end

	local __post_suffix: string = "/sheet?" .. __st.string.sub(__query, 2)
	for _, __base in __st.ipairs(__candidates) do
		local __uploaded: string? = __st.select(
			1,
			__http_body(
				__base .. __post_suffix,
				"POST",
				{ ["Content-Type"] = "application/json" },
				__payload :: string
			)
		)
		if __uploaded ~= nil then
			local __pages: { string }?, __meta: any = __decode_sheet_body(__uploaded)
			if __pages ~= nil then
				__remember_api_base(__base)
				return __pages, __meta
			end
		end
	end
	return nil, "Upload to API failed - is the API up and recent?"
end

local function __sniff_media_ext(__data: string): string?
	if __st.type(__data) ~= "string" or #__data < 12 then
		return nil
	end
	local __str = __st.string
	if __str.sub(__data, 1, 8) == "\137PNG\r\n\26\n" then
		return "png"
	end
	local __b1: number? = __str.byte(__data, 1)
	local __b2: number? = __str.byte(__data, 2)
	if __b1 == 0xFF and __b2 == 0xD8 then
		return "jpg"
	end
	if __str.sub(__data, 1, 4) == "GIF8" then
		return "gif"
	end
	if __str.sub(__data, 1, 4) == "RIFF" and __str.sub(__data, 9, 12) == "WEBP" then
		return "webp"
	end
	if __str.sub(__data, 1, 2) == "BM" then
		return "bmp"
	end
	if __str.sub(__data, 5, 8) == "ftyp" then
		local __brand: string = __str.lower(__str.sub(__data, 9, 12))
		if __str.find(__brand, "avif", 1, true) ~= nil or __str.find(__brand, "avis", 1, true) ~= nil then
			return "avif"
		end
		if __str.find(__brand, "heic", 1, true) ~= nil
			or __str.find(__brand, "heif", 1, true) ~= nil
			or __str.find(__brand, "mif1", 1, true) ~= nil
		then
			return "heic"
		end
		if __str.find(__brand, "mp4", 1, true) ~= nil
			or __str.find(__brand, "isom", 1, true) ~= nil
			or __str.find(__brand, "iso2", 1, true) ~= nil
		then
			return "mp4"
		end
	end
	if __b1 == 0x1A and __b2 == 0x45 then
		return "webm"
	end
	return nil
end

local function __sanitize_base_name(__save_name: string?): string
	local __str = __st.string
	local __base: string = __st.tostring(__save_name or "")
	__base = __str.gsub(__base, '[\\/:%*%?"<>|]', "")
	__base = __str.gsub(__base, "^%s+", "")
	__base = __str.gsub(__base, "%s+$", "")
	__base = __str.gsub(__base, "%.%w+$", "")
	if __base == "" then
		__base = "media_" .. __st.tostring(__st.os.time())
	end
	return __base
end

local function __purge_media_base(__base: string): ()
	local __folder: string = __media_folder()
	for _, __ext in __st.ipairs(__purge_exts) do
		__safe_delfile(__folder .. "/" .. __base .. "." .. __ext)
		__safe_delfile(__folder .. "/" .. __base .. "." .. __ext .. ".json")
		local __page_idx: number = 2
		while __safe_isfile(__folder .. "/" .. __base .. ".p" .. __st.tostring(__page_idx) .. "." .. __ext) do
			__safe_delfile(__folder .. "/" .. __base .. ".p" .. __st.tostring(__page_idx) .. "." .. __ext)
			__page_idx += 1
		end
	end
end

local function __save_raw_still(__bytes: string, __ext: string, __save_name: string?): (boolean, string)
	local __base: string = __sanitize_base_name(__save_name)
	local __file_name: string = __base .. "." .. __ext
	local __writefile = __exec.writefile
	if __writefile == nil then
		return false, "Could not write the files"
	end
	local __ok: boolean = __st.pcall(function()
		__ensure_folder()
		__purge_media_base(__base)
		__writefile(__media_folder() .. "/" .. __file_name, __bytes)
	end)
	if not __ok then
		return false, "Could not write the files"
	end
	__mark_dirty(__file_name)
	return true, __file_name
end

local function __convert_still_via_api(__bytes: string, __file_name: string): ({ string }?, any)
	local __candidates: { string } = __api_base_candidates()
	if #__candidates == 0 then
		return nil, "API URL must start with http"
	end
	local __encoded: string? = __base64_encode(__bytes)
	if __st.type(__encoded) ~= "string" or __encoded == "" then
		return nil, "Could not encode media for upload"
	end
	local __ok_enc: boolean, __payload: any = __st.pcall(function(): string
		return __http:JSONEncode({ data = __encoded, name = __file_name })
	end)
	if not __ok_enc or __st.type(__payload) ~= "string" then
		return nil, "Could not encode media payload"
	end
	local __last_err: any = nil
	for _, __base in __st.ipairs(__candidates) do
		local __uploaded: string? = __st.select(
			1,
			__http_body(
				__base .. "/sheet?multi=1&quality=original&fmt=png&format=json",
				"POST",
				{ ["Content-Type"] = "application/json" },
				__payload :: string
			)
		)
		if __uploaded ~= nil then
			local __pages: { string }?, __meta: any = __decode_sheet_body(__uploaded)
			if __pages ~= nil then
				__remember_api_base(__base)
				return __pages, __meta
			end
			__last_err = __meta
		end
	end
	return nil, __last_err or "Upload to API failed - is the API up and recent?"
end

local function __save_media(__media_url: string, __save_name: string?): (boolean, any)
	if not __has_filesystem() then
		return false, "This executor has no file access"
	end
	local __writefile = __exec.writefile
	if __writefile == nil then
		return false, "This executor has no file access"
	end

	local __local_bytes: string? = __download_media_local(__media_url)
	local __sniffed: string? = if __local_bytes ~= nil then __sniff_media_ext(__local_bytes) else nil
	if __local_bytes ~= nil and __sniffed ~= nil and __native_still[__sniffed] then
		local __ext: string = if __sniffed == "jpeg" then "jpg" else __sniffed
		return __save_raw_still(__local_bytes, __ext, __save_name)
	end

	if __local_bytes ~= nil and (__sniffed == "avif" or __sniffed == "heic") then
		local __pages: { string }?, __meta: any = __convert_still_via_api(__local_bytes, "upload." .. __sniffed)
		if __pages == nil then
			return false, __meta
		end
		local __base: string = __sanitize_base_name(__save_name)
		local __ext: string = if (__meta.ext == "png" or __meta.ext == "jpg") then __meta.ext else "png"
		local __file_name: string = __base .. "." .. __ext
		local __ok: boolean = __st.pcall(function()
			__ensure_folder()
			__purge_media_base(__base)
			__writefile(__media_folder() .. "/" .. __file_name, __pages[1])
		end)
		if not __ok then
			return false, "Could not write the files"
		end
		__mark_dirty(__file_name)
		return true, __file_name
	end

	local __pages_any: any, __meta: any = __fetch_media(__media_url)
	if __pages_any == nil then
		return false, __meta
	end
	local __pages: { string } = __pages_any :: { string }
	local __base: string = __sanitize_base_name(__save_name)

	if #__pages == 1 and ((__meta.count or 1) <= 1) then
		local __ext: string = if (__meta.ext == "png" or __meta.ext == "jpg") then __meta.ext else "jpg"
		local __file_name: string = __base .. "." .. __ext
		local __ok: boolean = __st.pcall(function()
			__ensure_folder()
			__purge_media_base(__base)
			__writefile(__media_folder() .. "/" .. __file_name, __pages[1])
		end)
		if not __ok then
			return false, "Could not write the files"
		end
		__mark_dirty(__file_name)
		return true, __file_name
	end

	local __page_ext: string = if __st.type(__meta.ext) == "string" and __meta.ext ~= "" then __meta.ext else "jpg"
	local __names: { string } = { __base .. "." .. __page_ext }
	for __index = 2, #__pages do
		__names[__index] = __base .. ".p" .. __st.tostring(__index) .. "." .. __page_ext
	end

	local __ok: boolean = __st.pcall(function()
		__ensure_folder()
		__purge_media_base(__base)
		local __folder: string = __media_folder()
		for __index, __bytes in __st.ipairs(__pages) do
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
	for __idx = 1, #__names do
		__mark_dirty(__names[__idx])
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
	local __ok: boolean, __files: any = __st.pcall(__listfiles, __folder)
	if not __ok or __st.type(__files) ~= "table" then
		return __names
	end
	local __str = __st.string
	for _, __file in __st.ipairs(__files :: { string }) do
		local __name: string? = __str.match(__file, "([^/\\]+)$")
		if __name ~= nil and __name ~= ".cache" then
			local __lower_name: string = __str.lower(__name)
			if __str.match(__lower_name, "%.p%d+%.%w+$") == nil
				and __str.match(__lower_name, "%.json$") == nil
			then
				local __ext: string? = __str.match(__lower_name, "%.(%w+)$")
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
						__st.table.insert(__names, __name)
					end
				end
			end
		end
	end
	return __names
end

local function __delete_media(__name: string): (boolean, any)
	if __st.type(__name) ~= "string" or __name == "" or __name == "None" then
		return false, "Select a media file first"
	end
	local __delfile = __exec.delfile
	if __delfile == nil then
		return false, "Executor does not support delfile"
	end
	local __str = __st.string
	if __str.find(__name, "rbxassetid://", 1, true) ~= nil or __str.find(__name, "http", 1, true) ~= nil then
		return false, "Cannot delete remote/asset backgrounds"
	end
	local __path: string = __media_folder() .. "/" .. __name
	if __exec.isfile ~= nil and not __safe_isfile(__path) then
		return false, "File not found"
	end
	local __ok: boolean, __err: any = __st.pcall(function()
		__delfile(__path)
		__safe_delfile(__path .. ".json")
		local __page_base: string = __path
		__page_base = __str.gsub(__page_base, "%.png$", "")
		__page_base = __str.gsub(__page_base, "%.jpe?g$", "")
		__page_base = __str.gsub(__page_base, "%.webm$", "")
		__page_base = __str.gsub(__page_base, "%.mp4$", "")
		__page_base = __str.gsub(__page_base, "%.gif$", "")
		if __page_base ~= __path then
			for _, __pext in __st.ipairs(__page_delete_exts) do
				local __n: number = 2
				while __safe_isfile(__page_base .. ".p" .. __st.tostring(__n) .. "." .. __pext) do
					__safe_delfile(__page_base .. ".p" .. __st.tostring(__n) .. "." .. __pext)
					__n += 1
				end
			end
		end
	end)
	if not __ok then
		return false, __st.tostring(__err)
	end
	__dirty_files[__path] = nil
	__invalidate_media_cache(__name)
	return true, __name
end

local function __resolve_window(__window: __window_api?): any
	if __window ~= nil then
		return __window
	end
	return __zenthra.Windows[1] or __zenthra.windows[1]
end

local function __window_media(__window: __window_api?): (any, any, any)
	local __win: any = __resolve_window(__window)
	if __win == nil then
		return nil, nil, nil
	end
	return (__win.BgCanvas or __win.bg_canvas),
		(__win.Wallpaper or __win.wallpaper),
		(__win.BgVideo or __win.bg_video)
end

local function __set_internal_paused(__state_val: boolean, __window: __window_api?): ()
	local __win: any = __resolve_window(__window)
	if __win ~= nil then
		__internal_paused_wins[__win] = if __state_val == true then true else nil
	end
	if __state_val ~= true then
		__wake_playback()
	end
end

local function __stop_media(__window: __window_api?): ()
	__bump_seq()
	__active_resume = nil
	__set_active(false)
	local __win: any = __resolve_window(__window)
	if __win ~= nil then
		__internal_paused_wins[__win] = nil
	end
	local __canvas: any, __image: any, __video: any = __window_media(__window)
	if __video ~= nil then
		__st.pcall(function()
			__video:Pause()
		end)
		__video.Visible = false
		__st.pcall(function()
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
			__st.pcall(__preload.Destroy, __preload)
			__preloads[__image] = nil
		end
		local __ok_f: boolean, __legacy: any = __st.pcall(__image.FindFirstChild, __image, "Preload")
		if __ok_f and __legacy ~= nil then
			__st.pcall(__legacy.Destroy, __legacy)
		end
	end
	if __canvas ~= nil then
		__canvas.Visible = false
	end
end

local function __set_opacity(__value: number, __window: __window_api?): ()
	local __opacity: number = __set_stored_opacity(__st.tonumber(__value) or 0.5)
	local __canvas: any, __image: any, __video: any = __window_media(__window)
	if __canvas == nil then
		return
	end
	if __image ~= nil and __image.Image ~= "" then
		__image.ImageTransparency = 1 - __opacity
	end
	if __canvas:IsA("CanvasGroup") then
		__canvas.GroupTransparency = (__video ~= nil and __video.Visible) and (1 - __opacity) or 0
	end
	if __ms.active then
		__canvas.Visible = __opacity > 0.004
	end
end

local function __show_static(__asset: string, __window: __window_api?): ()
	__stop_media(__window)
	local __canvas: any, __image: any = __window_media(__window)
	if __canvas == nil or __image == nil or __st.type(__asset) ~= "string" or __asset == "" then
		return
	end
	__canvas.Visible = true
	__image.Visible = true
	__image.ImageRectOffset = __v2_zero
	__image.ImageRectSize = __v2_zero
	__image.Image = __asset
	__image.ScaleType = __st.enum.ScaleType.Stretch
	__set_active(true)
	__set_opacity(__ms.opacity, __window)
end

local function __play_pages(__assets: { string }, __meta: __media_meta, __window: __window_api?): ()
	__stop_media(__window)
	local __seq: number = __bump_seq()
	local __win: any = __resolve_window(__window)
	local __canvas: any, __image: any = __window_media(__window)
	local __meta_any: any = __meta
	local __total_count: number = __st.tonumber(__meta_any and (__meta_any.count or __meta_any.frames)) or 0
	if __canvas == nil or __image == nil or __meta_any == nil or __total_count < 1 then
		return
	end

	local __cell_w: number = __st.math.max(0, __st.math.floor((__st.tonumber(__meta_any.cellW or __meta_any.frame_w) or 0) + 0.5))
	local __cell_h: number = __st.math.max(0, __st.math.floor((__st.tonumber(__meta_any.cellH or __meta_any.frame_h) or 0) + 0.5))
	local __cols: number = __st.math.max(1, __st.math.floor((__st.tonumber(__meta_any.cols) or 1) + 0.5))
	local __counts_tbl: { number }? = __meta_any.counts

	local __frames: { __frame_entry } = __st.table.create(__total_count)
	local __written: number = 0
	for __page_idx, __asset in __st.ipairs(__assets) do
		local __per_page: number = (if __counts_tbl ~= nil then __counts_tbl[__page_idx] else nil) or __total_count
		for __index = 0, __per_page - 1 do
			__written += 1
			local __ox: number = __st.math.floor((__index % __cols) * __cell_w + 0.5)
			local __oy: number = __st.math.floor(__st.math.floor(__index / __cols) * __cell_h + 0.5)
			__frames[__written] = {
				__asset,
				__ctor.v2(__ox, __oy),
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
		local __ok_f: boolean, __folder: any = __st.pcall(__ctor.inst, "Folder")
		if __ok_f and __folder ~= nil then
			local __folder_inst: Folder = __folder :: Folder
			__folder_inst.Name = __random_preload_name()
			__folder_inst.Parent = __image
			__preload = __folder_inst
			__preloads[__image] = __folder_inst
			for _, __asset in __st.ipairs(__assets) do
				local __ok_p: boolean, __proxy: any = __st.pcall(__ctor.inst, "ImageLabel")
				if __ok_p and __proxy ~= nil then
					local __proxy_lbl: ImageLabel = __proxy :: ImageLabel
					__proxy_lbl.Size = __ctor.u2_off(1, 1)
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
	__image.ImageRectSize = __ctor.v2(__cell_w, __cell_h)
	__image.ImageRectOffset = __frames[1][2]
	__image.ScaleType = __st.enum.ScaleType.Stretch
	__set_active(true)
	__set_opacity(__ms.opacity, __window)

	if __written == 1 then
		if __preload ~= nil then
			__st.pcall(__preload.Destroy, __preload)
			__preloads[__image] = nil
		end
		return
	end

	local __fps_num: number? = __st.tonumber(__meta_any.fps)
	local __raw_delay_ms: number = __st.tonumber(__meta_any.delayMs)
		or (if __fps_num ~= nil and __fps_num > 0 then (1000 / __fps_num) else 100)
	local __frame_delay: number = __st.math.max(1 / 60, __raw_delay_ms / 1000)
	local __holder_ref: GuiObject? = if __win ~= nil then (__win.Holder or __win.holder) else nil

	local function __destroy_preload(): ()
		if __preload ~= nil then
			if __preloads[__image] == __preload then
				__preloads[__image] = nil
			end
			__st.pcall(__preload.Destroy, __preload)
			__preload = nil
		end
		__st.table.clear(__proxies)
	end

	local function __should_pause(): boolean
		if __is_paused() then
			return true
		end
		if __core.window.dragging == true then
			return true
		end
		if __win ~= nil and __internal_paused_wins[__win] == true then
			return true
		end
		if __holder_ref ~= nil and not __holder_ref.Visible then
			return true
		end
		return false
	end

	local __index: number = 1
	local __current: string = __frames[1][1]
	local __running: boolean = false

	local function __step_loop(): ()
		if __running then
			return
		end
		if __seq ~= __current_seq() or __image.Parent == nil or __should_pause() then
			return
		end
		__running = true
		__st.task.spawn(function()
			while __seq == __current_seq() and __image.Parent ~= nil do
				if __should_pause() then
					break
				end
				__st.task.wait(__frame_delay)
				if __seq ~= __current_seq() or __image.Parent == nil then
					break
				end
				if __should_pause() then
					break
				end
				local __next_index: number = (__index % __written) + 1
				local __frame: __frame_entry = __frames[__next_index]
				local __frame_asset: string = __frame[1]
				__index = __next_index
				if __frame_asset ~= __current then
					__current = __frame_asset
					__image.Image = __current
				end
				__image.ImageRectOffset = __frame[2]
			end
			__running = false
			if __seq ~= __current_seq() or __image.Parent == nil then
				__destroy_preload()
				return
			end
			if not __should_pause() then
				__step_loop()
			end
		end)
	end

	__st.task.spawn(function()
		local __deadline: number = __ctor.clock() + 2
		while __seq == __current_seq() and __image.Parent ~= nil and __ctor.clock() < __deadline do
			local __ready: boolean = true
			for _, __proxy in __st.pairs(__proxies) do
				if not __proxy.IsLoaded then
					__ready = false
					break
				end
			end
			if __ready then
				break
			end
			__st.task.wait(0.05)
		end

		__destroy_preload()
		if __seq ~= __current_seq() or __image.Parent == nil then
			return
		end

		__active_resume = __step_loop
		if not __should_pause() then
			__step_loop()
		end
	end)
end

local function __apply_media(__name: any, __window: __window_api?): ()
	local __seq: number = __bump_seq()
	local __resolved_name: any = __name
	if __st.type(__resolved_name) == "table" then
		__resolved_name = __resolved_name[1]
	end
	if __st.type(__resolved_name) ~= "string" or __resolved_name == "" or __resolved_name == "None" then
		__stop_media(__window)
		return
	end

	local __media_name: string = __resolved_name :: string
	if __st.string.find(__media_name, "rbxassetid://", 1, true) ~= nil then
		__show_static(__media_name, __window)
		return
	end

	local __applied_cache = __get_applied_cache()
	local __key: string = __cache_key(__media_name)
	local __cached: any = __applied_cache[__key]
	if __st.type(__cached) == "table" then
		if __cached.kind == "pages" then
			__play_pages(__cached.assets, __cached.meta, __window)
		else
			__show_static(__cached.asset, __window)
		end
		return
	end

	__st.task.spawn(function()
		if __seq ~= __current_seq() then
			return
		end
		local __meta_path: string = __media_folder() .. "/" .. __media_name .. ".json"
		local __readfile = __exec.readfile
		if __exec.isfile ~= nil and __readfile ~= nil and __safe_isfile(__meta_path) then
			local __ok: boolean, __meta: any = __st.pcall(function(): any
				return __http:JSONDecode(__readfile(__meta_path))
			end)
			if __ok and __st.type(__meta) == "table" and __meta.count ~= nil and __st.type(__meta.pages) == "table" then
				local __assets: { string } = {}
				for __index, __page in __st.ipairs(__meta.pages :: { string }) do
					if __seq ~= __current_seq() then
						return
					end
					local __asset: string? = __busted_asset(__page)
					if __asset == nil or __asset == "" then
						__stop_media(__window)
						return
					end
					__assets[__index] = __asset
					__st.task.wait()
				end
				if __seq ~= __current_seq() then
					return
				end
				__applied_cache[__key] = { kind = "pages", assets = __assets, meta = __meta }
				__play_pages(__assets, __meta :: __media_meta, __window)
				return
			end
		end

		if __seq ~= __current_seq() then
			return
		end
		local __asset: string? = __busted_asset(__media_name)
		if __asset == nil or __asset == "" then
			__stop_media(__window)
			return
		end
		__applied_cache[__key] = { kind = "static", asset = __asset }
		__show_static(__asset, __window)
	end)
end

local function __bind_api<R...>(__fn: (...any) -> R...): (...any) -> R...
	return function(__first: any, ...: any): R...
		if __first == __media or __first == __media_proxy then
			return __fn(...)
		end
		return __fn(__first, ...)
	end
end

local __pub_api_base = __bind_api(__api_base)
local __pub_api_base_candidates = __bind_api(__api_base_candidates)
local __pub_fetch = __bind_api(__fetch_media)
local __pub_save = __bind_api(__save_media)
local __pub_list = __bind_api(__list_media)
local __pub_delete = __bind_api(__delete_media)
local __pub_stop = __bind_api(__stop_media)
local __pub_set_opacity = __bind_api(__set_opacity)
local __pub_set_paused = __bind_api(__set_paused)
local __pub_is_paused = __bind_api(__is_paused)
local __pub_set_internal_paused = __bind_api(__set_internal_paused)
local __pub_notify_resume = __bind_api(__wake_playback)
local __pub_show_static = __bind_api(__show_static)
local __pub_play_pages = __bind_api(__play_pages)
local __pub_apply = __bind_api(__apply_media)

__media_any.__api_base = __pub_api_base
__media_any.api_base = __pub_api_base
__media_any.ApiBase = __pub_api_base

__media_any.__api_base_candidates = __pub_api_base_candidates
__media_any.api_base_candidates = __pub_api_base_candidates
__media_any.ApiBaseCandidates = __pub_api_base_candidates

__media_any.__fetch = __pub_fetch
__media_any.fetch = __pub_fetch
__media_any.Fetch = __pub_fetch

__media_any.__save = __pub_save
__media_any.save = __pub_save
__media_any.Save = __pub_save

__media_any.__list = __pub_list
__media_any.list = __pub_list
__media_any.List = __pub_list

__media_any.__delete = __pub_delete
__media_any.delete = __pub_delete
__media_any.Delete = __pub_delete

__media_any.__stop = __pub_stop
__media_any.stop = __pub_stop
__media_any.Stop = __pub_stop

__media_any.__set_opacity = __pub_set_opacity
__media_any.set_opacity = __pub_set_opacity
__media_any.SetOpacity = __pub_set_opacity

__media_any.__set_paused = __pub_set_paused
__media_any.set_paused = __pub_set_paused
__media_any.SetPaused = __pub_set_paused

__media_any.__is_paused = __pub_is_paused
__media_any.is_paused = __pub_is_paused
__media_any.IsPaused = __pub_is_paused

__media_any.__set_internal_paused = __pub_set_internal_paused
__media_any.__notify_resume = __pub_notify_resume

__media_any.__show_static = __pub_show_static
__media_any.show_static = __pub_show_static
__media_any.ShowStatic = __pub_show_static

__media_any.__play_pages = __pub_play_pages
__media_any.play_pages = __pub_play_pages
__media_any.PlayPages = __pub_play_pages

__media_any.__apply = __pub_apply
__media_any.apply = __pub_apply
__media_any.Apply = __pub_apply

return __media
