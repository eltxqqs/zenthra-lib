--!strict

local __types = require("../types/zenthra_types")
local __assets: __types.__assets_catalog = require("../assets/assets")
local __rt: __types.__runtime = require("./runtime")

type __theme_palette = __types.__theme_palette
type __notify_profile = __types.__notify_profile
type __notify_kind = __types.__notify_kind
type __core_bus = __types.__core_bus
type __zenthra_api = __types.__zenthra_api
type __state_bundle = __types.__state_bundle

local __c3_rgb = __rt.ctor.c3_rgb
local __math_random = __rt.stdlib.math.random
local __table_clone = __rt.stdlib.table.clone
local __rawget = __rt.stdlib.rawget
local __rawset = __rt.stdlib.rawset
local __setmetatable = __rt.stdlib.setmetatable

local __theme_key_aliases: { [string]: string } = {
	accent = "accent",
	accent_soft = "accent_soft",
	accent_dim = "accent_dim",
	background = "background",
	surface = "surface",
	surface_alt = "surface_alt",
	border = "border",
	border_soft = "border_soft",
	text = "text",
	sub_text = "sub_text",
	muted = "muted",
	danger = "danger",
	success = "success",
	warning = "warning",
	Accent = "accent",
	AccentSoft = "accent_soft",
	AccentDim = "accent_dim",
	Background = "background",
	Surface = "surface",
	SurfaceAlt = "surface_alt",
	Border = "border",
	BorderSoft = "border_soft",
	Text = "text",
	SubText = "sub_text",
	Muted = "muted",
	Danger = "danger",
	Success = "success",
	Warning = "warning",
}

local __palette_base: __theme_palette = {
	accent = __c3_rgb(246, 246, 249),
	accent_soft = __c3_rgb(198, 198, 206),
	accent_dim = __c3_rgb(104, 104, 112),
	background = __c3_rgb(8, 8, 10),
	surface = __c3_rgb(16, 16, 19),
	surface_alt = __c3_rgb(25, 25, 29),
	border = __c3_rgb(40, 40, 46),
	border_soft = __c3_rgb(28, 28, 33),
	text = __c3_rgb(246, 246, 249),
	sub_text = __c3_rgb(136, 136, 144),
	muted = __c3_rgb(92, 92, 99),
	danger = __c3_rgb(232, 94, 94),
	success = __c3_rgb(214, 214, 219),
	warning = __c3_rgb(226, 200, 130),
}

local __palette_defaults: __theme_palette = __table_clone(__palette_base)

local __palette: __theme_palette = __setmetatable(__palette_base, {
	__index = function(self: any, key: any): any
		local canonical = __theme_key_aliases[key]
		if canonical ~= nil then
			return __rawget(self, canonical)
		end
		return nil
	end,
	__newindex = function(self: any, key: any, value: any): ()
		local canonical = __theme_key_aliases[key]
		if canonical ~= nil then
			__rawset(self, canonical, value)
			return
		end
		__rawset(self, key, value)
	end,
})

local __notify_width: number = 292
local __notify_gap: number = 8
local __notify_edge: number = 18

local __notify_profiles: { [string]: __notify_profile } = {
	["Right Bottom"] = {
		ax = 1,
		ay = 1,
		xs = 1,
		ys = 1,
		shown = -__notify_edge,
		hidden = __notify_width + __notify_edge,
		sign = -1,
	},
	["Right Top"] = {
		ax = 1,
		ay = 0,
		xs = 1,
		ys = 0,
		shown = -__notify_edge,
		hidden = __notify_width + __notify_edge,
		sign = 1,
	},
	["Left Bottom"] = {
		ax = 0,
		ay = 1,
		xs = 0,
		ys = 1,
		shown = __notify_edge,
		hidden = -(__notify_width + __notify_edge),
		sign = -1,
	},
	["Left Top"] = {
		ax = 0,
		ay = 0,
		xs = 0,
		ys = 0,
		shown = __notify_edge,
		hidden = -(__notify_width + __notify_edge),
		sign = 1,
	},
}

local __notify_kinds: { [string]: __notify_kind } = {
	info = { key = "accent", glyph = "info" },
	success = { key = "success", glyph = "check" },
	error = { key = "danger", glyph = "alert" },
	warning = { key = "warning", glyph = "alert" },
}

local __flags: { [string]: any } = {}
local __options: { [string]: __types.__controller } = {}
local __windows: { __types.__window_api } = {}
local __notify_positions: { string } = { "Right Bottom", "Right Top", "Left Bottom", "Left Top" }
local __binds_list: { __types.__bind_entry } = {}
local __icons_data: { [string]: __types.__icon_entry } = {}
local __media_slot: __types.__media_module = {}

local __version: string = "1.0.0"
local __sheet_api_url: string = "http://prem-eu4.bot-hosting.net:21456"
local __media_folder: string = "Zenthra/backgrounds"

local __core: __core_bus = {
	assets = __assets,
	env = {
		clone = __rt.cloneref,
		filesystem = __rt.filesystem_ready,
		mobile = __rt.is_mobile,
		overlay_display_order = __math_random(100, 220),
		gui_display_order = __math_random(230, 360),
		notify_display_order = __math_random(370, 480),
		notify_gui = nil,
	},
	services = {
		players = __rt.svc.players,
		replicated_storage = __rt.svc.replicated_storage,
		collection_service = __rt.svc.collection_service,
		run = __rt.svc.run,
		tween = __rt.svc.tween,
		user_input = __rt.svc.user_input,
		workspace = __rt.svc.workspace,
		gui = __rt.svc.gui,
		http = __rt.svc.http,
		core_gui = __rt.svc.core_gui,
		local_player = __rt.svc.local_player,
	},
	state = {
		saved = {},
		connections = {},
		theme_bindings = {},
		font_cache = {},
		ui_cursor_unlocked = false,
		ui_orbit_lock = false,
		thirdperson_active = false,
		get_shooter_mouse_locked = nil,
		ui_mouse_bind = nil,
		on_destroy = nil,
		pending_config_token = 0,
	},
	icons = {
		data = __icons_data,
	},
	theme = {
		palette = __palette,
		defaults = __palette_defaults,
		key_aliases = __theme_key_aliases,
	},
	layout = __rt.layout,
	config = {
		folder = nil,
		name = nil,
		enabled = false,
		_queued = false,
	},
	notify = {
		width = __notify_width,
		gap = __notify_gap,
		edge = __notify_edge,
		position = "Right Bottom",
		active = {},
		profiles = __notify_profiles,
		kinds = __notify_kinds,
		gui = nil,
		layer = nil,
		scale = nil,
	},
	binds = {
		list = __binds_list,
		listeners = {},
		binding = false,
	},
	util = {},
	components = {},
	module = {},
	tab = {},
	page = {},
	media = __media_slot,
	window = {
		block_drag = false,
	},
}

local __zenthra: __zenthra_api = {
	Version = __version,
	Flags = __flags,
	Options = __options,
	Windows = __windows,
	NotifyPositions = __notify_positions,
	SheetApiUrl = __sheet_api_url,
	MediaFolder = __media_folder,
	IsMobile = __rt.is_mobile,
	Theme = __palette,
	Binds = __binds_list,
	Assets = __assets,
	Icons = __icons_data,
	Media = __media_slot,
	version = __version,
	flags = __flags,
	options = __options,
	windows = __windows,
	notify_positions = __notify_positions,
	sheet_api_url = __sheet_api_url,
	media_folder = __media_folder,
	is_mobile = __rt.is_mobile,
	theme = __palette,
	binds = __binds_list,
	assets = __assets,
	icons = __icons_data,
	media = __media_slot,
}

local __bundle: __state_bundle = {
	rt = __rt,
	core = __core,
	zenthra = __zenthra,
}

return __bundle
