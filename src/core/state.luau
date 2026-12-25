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
local __v2 = __rt.ctor.v2
local __math_random = __rt.stdlib.math.random
local __table_clone = __rt.stdlib.table.clone
local __pcall = __rt.stdlib.pcall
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
local __sheet_api_url: string = "https://aixkmz819h.apps.bot-hosting.cloud"
local __media_folder: string = "Zenthra/backgrounds"

local __core: __core_bus = {
	assets = __assets,
	env = {
		clone = __rt.cloneref,
		filesystem = __rt.filesystem_ready,
		mobile = __rt.is_mobile,
		viewport = __v2(1280, 720),
		overlay_display_order = __math_random(100, 220),
		gui_display_order = __math_random(230, 360),
		notify_display_order = __math_random(370, 480),
		notify_gui = nil,
		fire_touch_interest = __rt.exec.firetouchinterest,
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
		encoding_service = __rt.svc.encoding_service,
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
		bells = {},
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
		dragging = false,
	},
}

local __core_section_aliases: { [string]: string } = {
	Assets = "assets",
	Env = "env",
	Services = "services",
	State = "state",
	Icons = "icons",
	Theme = "theme",
	Layout = "layout",
	Config = "config",
	Notify = "notify",
	Binds = "binds",
	Util = "util",
	Components = "components",
	Module = "module",
	Tab = "tab",
	Page = "page",
	Media = "media",
	Window = "window",
}

local __section_aliases: { [string]: { [string]: string } } = {
	assets = {
		Fonts = "fonts",
		Textures = "textures",
		Icons = "icons",
	},
	env = {
		Clone = "clone",
		Filesystem = "filesystem",
		Mobile = "mobile",
		Viewport = "viewport",
		OverlayDisplayOrder = "overlay_display_order",
		GuiDisplayOrder = "gui_display_order",
		NotifyDisplayOrder = "notify_display_order",
		NotifyGui = "notify_gui",
		SafeParent = "safe_parent",
		GuiParent = "gui_parent",
		PlayerGuiParent = "player_gui_parent",
		ParentGui = "parent_gui",
		EnsurePluginCap = "ensure_plugin_cap",
		PromoteGui = "promote_gui",
		RandomName = "random_name",
		Registry = "registry",
		PruneRegistry = "prune_registry",
		Adopt = "adopt",
		HideDrawingHost = "hide_drawing_host",
		GuardDrawing = "guard_drawing",
		BindGameCursor = "bind_game_cursor",
		SetCursorActive = "set_cursor_active",
		FireTouchInterest = "fire_touch_interest",
		GetGenv = "get_genv",
		Teardown = "teardown",
	},
	services = {
		Players = "players",
		ReplicatedStorage = "replicated_storage",
		CollectionService = "collection_service",
		Run = "run",
		RunService = "run",
		run_service = "run",
		Tween = "tween",
		TweenService = "tween",
		tween_service = "tween",
		UserInput = "user_input",
		UserInputService = "user_input",
		user_input_service = "user_input",
		Input = "user_input",
		input = "user_input",
		Workspace = "workspace",
		Gui = "gui",
		GuiService = "gui",
		gui_service = "gui",
		Http = "http",
		HttpService = "http",
		http_service = "http",
		EncodingService = "encoding_service",
		CoreGui = "core_gui",
		LocalPlayer = "local_player",
	},
	state = {
		Saved = "saved",
		Connections = "connections",
		ThemeBindings = "theme_bindings",
		FontCache = "font_cache",
		UiCursorUnlocked = "ui_cursor_unlocked",
		UiOrbitLock = "ui_orbit_lock",
		ThirdpersonActive = "thirdperson_active",
		GetShooterMouseLocked = "get_shooter_mouse_locked",
		UiMouseBind = "ui_mouse_bind",
		OnDestroy = "on_destroy",
		PendingConfigToken = "pending_config_token",
	},
	icons = {
		Data = "data",
		Pending = "pending",
		AliasMap = "alias_map",
		Resolve = "resolve",
		ResolveEntry = "resolve_entry",
		Absorb = "absorb",
		Register = "register",
		Refresh = "refresh",
	},
	theme = {
		Palette = "palette",
		Defaults = "defaults",
		KeyAliases = "key_aliases",
		ResolveKey = "resolve_key",
		Bind = "bind",
		BindDynamic = "bind_dynamic",
		Unbind = "unbind",
		PruneRoots = "prune_roots",
		SetBatching = "set_batching",
		Clear = "clear",
		Get = "get",
		ApplyAll = "apply_all",
		Set = "set",
		SetAccent = "set_accent",
		Reset = "reset",
	},
	layout = {
		FontFamily = "font_family",
		Weight = "weight",
		Ease = "ease",
		EaseIn = "ease_in",
		EaseOut = "ease_out",
		Row = "row",
		OptionH = "option_h",
		FieldH = "field_h",
		TabH = "tab_h",
		TabPad = "tab_pad",
		TabGap = "tab_gap",
		TabIndicatorSlide = "tab_indicator_slide",
		Width = "width",
		Height = "height",
		TopbarH = "topbar_h",
		SidebarW = "sidebar_w",
		ChipH = "chip_h",
		HeaderTop = "header_top",
		ControlH = "control_h",
	},
	config = {
		Folder = "folder",
		Name = "name",
		Enabled = "enabled",
		_queued = "_queued",
		Queued = "_queued",
		EncodeValue = "encode_value",
		DecodeValue = "decode_value",
		Path = "path",
		Setup = "setup",
		Save = "save",
		Queue = "queue",
		Load = "load",
		SetFlag = "set_flag",
		ProfilesDir = "profiles_dir",
		AutoloadPath = "autoload_path",
		SanitizeName = "sanitize_name",
		IsIgnoredFlag = "is_ignored_flag",
		Snapshot = "snapshot",
		ApplyPayload = "apply_payload",
		Apply = "apply_payload",
		ListProfiles = "list_profiles",
		List = "list_profiles",
		SaveProfile = "save_profile",
		LoadProfile = "load_profile",
		DeleteProfile = "delete_profile",
		GetAutoload = "get_autoload",
		SetAutoload = "set_autoload",
		ClearAutoload = "clear_autoload",
		ReadProfileRaw = "read_profile_raw",
		ExportString = "export_string",
		Export = "export_string",
		ParseString = "parse_string",
		ImportString = "import_string",
		Import = "import_string",
		SetClipboard = "set_clipboard",
		GetClipboard = "get_clipboard",
		ExportClipboard = "export_clipboard",
		ImportClipboard = "import_clipboard",
		Base64Encode = "base64_encode",
		Base64Decode = "base64_decode",
	},
	notify = {
		Width = "width",
		Gap = "gap",
		Edge = "edge",
		Position = "position",
		Active = "active",
		Profiles = "profiles",
		Kinds = "kinds",
		Gui = "gui",
		Layer = "layer",
		Scale = "scale",
		Profile = "profile",
		BaseOffset = "base_offset",
		Restack = "restack",
		SetPosition = "set_position",
		GetPosition = "get_position",
		Push = "push",
	},
	binds = {
		List = "list",
		Listeners = "listeners",
		Binding = "binding",
		Changed = "changed",
		OnChanged = "on_changed",
		AttachKeybind = "attach_keybind",
		AttachBell = "attach_bell",
		Reset = "reset",
		SetBatching = "set_batching",
		RegisterTrigger = "register_trigger",
		UpdateTrigger = "update_trigger",
		UnregisterTrigger = "unregister_trigger",
		BeginCapture = "begin_capture",
		CancelCapture = "cancel_capture",
	},
	util = {
		New = "new",
		Create = "create",
		Corner = "corner",
		Stroke = "stroke",
		Gradient = "gradient",
		Fade = "fade",
		Font = "font",
		Label = "label",
		Image = "image",
		Connect = "connect",
		Disconnect = "disconnect",
		BeginDrag = "begin_drag",
		EndDrag = "end_drag",
		Tween = "tween",
		List = "list",
		Padding = "padding",
		FlexRow = "flex_row",
		Grow = "grow",
		Hover = "hover",
		Press = "press",
		Round = "round",
		KeyName = "key_name",
		ToKeyCode = "to_key_code",
		Pick = "pick",
		BindTheme = "bind_theme",
		BindThemeDynamic = "bind_theme_dynamic",
		HookMethod = "hook_method",
		HookRegistry = "hook_registry",
	},
	components = {
		OptionRoot = "option_root",
		Toggle = "toggle",
		Slider = "slider",
		Dropdown = "dropdown",
		Keybind = "keybind",
		Input = "input",
		Button = "button",
		Colorpicker = "colorpicker",
		ColorPicker = "colorpicker",
		Paragraph = "paragraph",
		Divider = "divider",
	},
	module = {
		Create = "create",
	},
	tab = {
		IndicatorPosition = "indicator_position",
		SlideIndicator = "slide_indicator",
		Create = "create",
	},
	page = {
		Create = "create",
	},
	media = {
		ApiBase = "api_base",
		ApiBaseCandidates = "api_base_candidates",
		Fetch = "fetch",
		Save = "save",
		List = "list",
		Delete = "delete",
		Stop = "stop",
		SetOpacity = "set_opacity",
		SetPaused = "set_paused",
		IsPaused = "is_paused",
		ShowStatic = "show_static",
		PlayPages = "play_pages",
		Apply = "apply",
		Seq = "seq",
		Active = "active",
		Paused = "paused",
		Opacity = "opacity",
		Preloads = "preloads",
	},
	window = {
		BlockDrag = "block_drag",
		Dragging = "dragging",
		Open = "open",
		BindGameCursor = "bind_game_cursor",
		MountConfigTab = "mount_config_tab",
	},
}

local function __read_lp_live(players_svc: any): any
	return players_svc.LocalPlayer
end

local function __services_fallback(target: { [any]: any }, canonical: any): any
	if canonical == "local_player" then
		local players_svc = target.players
		if players_svc ~= nil then
			local ok_lp, lp = __pcall(__read_lp_live, players_svc)
			if ok_lp and lp ~= nil then
				target.local_player = lp
				return lp
			end
		end
	elseif canonical == "core_gui" then
		local cg = __rt.safe_service("CoreGui")
		if cg ~= nil then
			target.core_gui = cg
			return cg
		end
	end
	return nil
end

local function __make_section_proxy(
	section_key: string,
	aliases: { [string]: string },
	fallback: ((target: { [any]: any }, canonical: any) -> any)?
): { [string]: any }
	return __setmetatable({}, {
		__index = function(_: any, key: any): any
			local target: any = (__core :: any)[section_key]
			if target == nil then
				return nil
			end
			local canonical: any = aliases[key] or key
			local val: any = target[canonical]
			if val ~= nil then
				return val
			end
			if fallback ~= nil then
				return fallback(target, canonical)
			end
			return nil
		end,
		__newindex = function(_: any, key: any, value: any): ()
			local target: any = (__core :: any)[section_key]
			if target == nil then
				return
			end
			local canonical: any = aliases[key] or key
			target[canonical] = value
		end,
	})
end

local __section_proxies: { [string]: { [string]: any } } = {}
for section_key, aliases in __rt.stdlib.pairs(__section_aliases) do
	local fb = (section_key == "services") and __services_fallback or nil
	__section_proxies[section_key] = __make_section_proxy(section_key, aliases, fb)
end

local __core_proxy: __types.__core_proxy = __setmetatable({}, {
	__index = function(_: any, key: any): any
		local mapped: string? = __core_section_aliases[key]
		if mapped ~= nil then
			return __section_proxies[mapped]
		end
		local direct_proxy = __section_proxies[key]
		if direct_proxy ~= nil then
			return direct_proxy
		end
		return (__core :: any)[key]
	end,
	__newindex = function(_: any, key: any, value: any): ()
		local mapped: string? = __core_section_aliases[key]
		if mapped ~= nil then
			(__core :: any)[mapped] = value
			return
		end
		(__core :: any)[key] = value
	end,
})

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
	Core = __core_proxy,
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
	core = __core_proxy,
}

local __bundle: __state_bundle = {
	rt = __rt,
	core = __core,
	core_proxy = __core_proxy,
	zenthra = __zenthra,
}

return __bundle
