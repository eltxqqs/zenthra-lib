--!strict

export type __exec_fn = (...any) -> ...any

export type __exec_api = {
	getgenv: (() -> { [string]: any })?,
	gethui: (() -> Instance)?,
	compareinstances: ((a: Instance, b: Instance) -> boolean)?,
	loadstring: (<A...>(source: string, chunk_name: string?) -> (((A...) -> any)?, string?))?,
	isfile: ((path: string) -> boolean)?,
	readfile: ((path: string) -> string)?,
	writefile: ((path: string, data: string) -> ())?,
	isfolder: ((path: string) -> boolean)?,
	makefolder: ((path: string) -> ())?,
	delfile: ((path: string) -> ())?,
	listfiles: ((path: string) -> { string })?,
	request: ((options: { [string]: any }) -> { [string]: any })?,
	http_request: ((options: { [string]: any }) -> { [string]: any })?,
	getcustomasset: ((path: string) -> string)?,
	getsynasset: ((path: string) -> string)?,
	crypt: { [string]: any }?,
	syn: { [string]: any }?,
	filtergc: __exec_fn?,
	getgc: __exec_fn?,
	getrenv: (() -> { [string]: any })?,
	setfenv: (<T..., R...>(target: ((T...) -> R...) | number, env: { [string]: any }) -> ((T...) -> R...)?)?,
	getfenv: __exec_fn?,
	newcclosure: (<T>(fn: T) -> T)?,
	setidentity: ((level: number) -> ())?,
	getidentity: (() -> number)?,
}

export type __ctor_api = {
	color_sequence: any,
	color_sequence_keypoint: any,
	number_sequence: any,
	number_sequence_keypoint: any,
	raycast_params: any,
	random: any,
	font: any,
	v2: (x: number?, y: number?) -> Vector2,
	v3: (x: number?, y: number?, z: number?) -> Vector3,
	cf: (...any) -> CFrame,
	cf_look_at: (at: Vector3, look_at: Vector3, up: Vector3?) -> CFrame,
	cfa: (rx: number, ry: number, rz: number) -> CFrame,
	tween_info: (
		time: number?,
		style: EnumItem?,
		direction: EnumItem?,
		repeat_count: number?,
		reverses: boolean?,
		delay_time: number?
	) -> TweenInfo,
	u2: (xs: number?, xo: number?, ys: number?, yo: number?) -> UDim2,
	u2_off: (x: number, y: number) -> UDim2,
	u2_scl: (x: number, y: number) -> UDim2,
	u: (scale: number, offset: number) -> UDim,
	c3_rgb: (r: number, g: number, b: number) -> Color3,
	c3: (r: number?, g: number?, b: number?) -> Color3,
	c3_hsv: (h: number, s: number, v: number) -> Color3,
	inst: (class_name: string) -> Instance,
	clock: () -> number,
}

export type __stdlib_api = {
	math: any,
	string: any,
	table: any,
	task: any,
	os: any,
	utf8: any,
	vector2: any,
	vector3: any,
	cframe: any,
	color3: any,
	udim2: any,
	udim: any,
	tween_info: any,
	enum: any,
	instance: any,
	pairs: any,
	ipairs: any,
	next: any,
	type: <T>(v: T) -> string,
	typeof: <T>(v: T) -> string,
	tostring: <T>(v: T) -> string,
	tonumber: <T>(v: T, base: number?) -> number?,
	pcall: any,
	select: any,
	rawget: any,
	rawset: any,
	setmetatable: any,
}

export type __service_map = {
	players: any,
	replicated_storage: any,
	collection_service: any,
	run: any,
	tween: any,
	user_input: any,
	workspace: any,
	gui: any,
	http: any,
	core_gui: any,
	local_player: any,
}

export type __tween_presets = {
	fast: TweenInfo,
	hover: TweenInfo,
	normal: TweenInfo,
	smooth: TweenInfo,
	notify: TweenInfo,
	exit_fast: TweenInfo,
	exit_normal: TweenInfo,
}

export type __layout_metrics = {
	font_family: string,
	weight: any,
	ease: EnumItem,
	ease_in: EnumItem,
	ease_out: EnumItem,
	row: number,
	option_h: number,
	field_h: number,
	tab_h: number,
	tab_pad: number,
	tab_gap: number,
	tab_indicator_slide: number,
	width: number,
	height: number,
	topbar_h: number,
	sidebar_w: number,
	chip_h: number,
	header_top: number,
	control_h: number,
}

export type __runtime = {
	exec: __exec_api,
	ctor: __ctor_api,
	stdlib: __stdlib_api,
	svc: __service_map,
	cloneref: <T>(object: T) -> T,
	game_inst: any,
	local_player: any,
	is_mobile: boolean,
	filesystem_ready: boolean,
	tween_presets: __tween_presets,
	font_family: string,
	weight: any,
	ease: EnumItem,
	ease_in: EnumItem,
	ease_out: EnumItem,
	layout: __layout_metrics,
}

export type __theme_palette = {
	accent: Color3,
	accent_soft: Color3,
	accent_dim: Color3,
	background: Color3,
	surface: Color3,
	surface_alt: Color3,
	border: Color3,
	border_soft: Color3,
	text: Color3,
	sub_text: Color3,
	muted: Color3,
	danger: Color3,
	success: Color3,
	warning: Color3,
	Accent: Color3?,
	AccentSoft: Color3?,
	AccentDim: Color3?,
	Background: Color3?,
	Surface: Color3?,
	SurfaceAlt: Color3?,
	Border: Color3?,
	BorderSoft: Color3?,
	Text: Color3?,
	SubText: Color3?,
	Muted: Color3?,
	Danger: Color3?,
	Success: Color3?,
	Warning: Color3?,
}

export type __theme_overrides = { [string]: Color3 }

export type __theme_binding = {
	instance: Instance,
	property: string,
	key: string?,
	resolve: (() -> any)?,
}

export type __asset_fonts = {
	primary: string,
}

export type __asset_textures = {
	window_glow: string,
	scroll_bar: string,
}

export type __assets_catalog = {
	fonts: __asset_fonts,
	textures: __asset_textures,
	icons: { [string]: string },
}

export type __icon_entry = string | {
	id: string,
	rect_offset: Vector2?,
	rect_size: Vector2?,
}

export type __notify_kind = {
	key: string,
	glyph: string,
}

export type __notify_profile = {
	ax: number,
	ay: number,
	xs: number,
	ys: number,
	shown: number,
	hidden: number,
	sign: number,
}

export type __notify_entry = {
	card: GuiObject,
	height: number,
	dismissing: boolean,
	dismiss: (() -> ())?,
}

export type __notify_options = {
	Title: string?,
	Header: string?,
	Text: string?,
	Content: string?,
	Description: string?,
	Message: string?,
	Type: string?,
	Icon: string?,
	Duration: number?,
	RichText: boolean?,
	title: string?,
	header: string?,
	text: string?,
	content: string?,
	description: string?,
	message: string?,
	type: string?,
	icon: string?,
	duration: number?,
	rich_text: boolean?,
}

export type __bind_entry = {
	flag: string,
	label: string,
	key: EnumItem?,
	Flag: string?,
	Label: string?,
	Key: EnumItem?,
}

export type __keybind_attach_settings = {
	parent: Instance?,
	host: GuiObject?,
	anchor_point: Vector2?,
	position: UDim2?,
	layout_order: number?,
	flag: string?,
	label: string?,
	max_width: number?,
	on_press: (() -> ())?,
	Parent: Instance?,
	Host: GuiObject?,
	AnchorPoint: Vector2?,
	Position: UDim2?,
	LayoutOrder: number?,
	Flag: string?,
	Label: string?,
	MaxWidth: number?,
	OnPress: (() -> ())?,
}

export type __bell_attach_settings = {
	parent: Instance?,
	anchor_point: Vector2?,
	position: UDim2?,
	layout_order: number?,
	flag: string?,
	size: number?,
	Parent: Instance?,
	AnchorPoint: Vector2?,
	Position: UDim2?,
	LayoutOrder: number?,
	Flag: string?,
	Size: number?,
}

export type __keybind_handle = {
	chip: TextButton,
	get: () -> EnumItem?,
	Chip: TextButton?,
	Get: (() -> EnumItem?)?,
}

export type __bell_handle = {
	bell: ImageButton,
	is_enabled: () -> boolean,
	Bell: ImageButton?,
	IsEnabled: (() -> boolean)?,
}

export type __window_config = {
	Title: string?,
	Name: string?,
	Subtitle: string?,
	ToggleKey: EnumItem?,
	Accent: Color3?,
	Theme: __theme_overrides?,
	ConfigFolder: (string | boolean)?,
	ConfigName: string?,
	title: string?,
	name: string?,
	subtitle: string?,
	toggle_key: EnumItem?,
	accent: Color3?,
	theme: __theme_overrides?,
	config_folder: (string | boolean)?,
	config_name: string?,
}

export type __tab_config = {
	Title: string?,
	Name: string?,
	Icon: string?,
	Internal: boolean?,
	title: string?,
	name: string?,
	icon: string?,
	internal: boolean?,
}

export type __module_config = {
	Title: string?,
	Name: string?,
	Description: string?,
	Side: string?,
	Flag: string?,
	Default: boolean?,
	Toggleable: boolean?,
	AlwaysOpen: boolean?,
	Keybind: boolean?,
	Notify: boolean?,
	RichText: boolean?,
	Callback: ((state: boolean) -> ())?,
	title: string?,
	name: string?,
	description: string?,
	side: string?,
	flag: string?,
	default: boolean?,
	toggleable: boolean?,
	always_open: boolean?,
	keybind: boolean?,
	notify: boolean?,
	rich_text: boolean?,
	callback: ((state: boolean) -> ())?,
}

export type __toggle_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Default: boolean?,
	Keybind: boolean?,
	Notify: boolean?,
	Callback: ((value: boolean) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	default: boolean?,
	keybind: boolean?,
	notify: boolean?,
	callback: ((value: boolean) -> ())?,
}

export type __slider_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Min: number?,
	Max: number?,
	Default: number?,
	Decimals: number?,
	Suffix: string?,
	Callback: ((value: number) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	min: number?,
	max: number?,
	default: number?,
	decimals: number?,
	suffix: string?,
	callback: ((value: number) -> ())?,
}

export type __dropdown_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Options: { string }?,
	Default: any?,
	Multi: boolean?,
	MaxVisible: number?,
	Keybind: boolean?,
	Notify: boolean?,
	Callback: ((value: any) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	options: { string }?,
	default: any?,
	multi: boolean?,
	max_visible: number?,
	keybind: boolean?,
	notify: boolean?,
	callback: ((value: any) -> ())?,
}

export type __keybind_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Default: any?,
	Callback: (() -> ())?,
	Changed: ((keycode: EnumItem?) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	default: any?,
	callback: (() -> ())?,
	changed: ((keycode: EnumItem?) -> ())?,
}

export type __input_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Default: string?,
	Placeholder: string?,
	ClearOnEnter: boolean?,
	Callback: ((text: string) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	default: string?,
	placeholder: string?,
	clear_on_enter: boolean?,
	callback: ((text: string) -> ())?,
}

export type __button_config = {
	Title: string?,
	Name: string?,
	Callback: (() -> ())?,
	title: string?,
	name: string?,
	callback: (() -> ())?,
}

export type __colorpicker_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Default: Color3?,
	Rainbow: boolean?,
	RainbowSpeed: number?,
	Callback: ((color: Color3) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	default: Color3?,
	rainbow: boolean?,
	rainbow_speed: number?,
	callback: ((color: Color3) -> ())?,
}

export type __paragraph_config = {
	Title: string?,
	Name: string?,
	Text: string?,
	RichText: boolean?,
	title: string?,
	name: string?,
	text: string?,
	rich_text: boolean?,
}

export type __divider_config = {
	Height: number?,
	height: number?,
}

export type __controller = {
	Type: string,
	Value: any?,
	Options: { string }?,
	Root: GuiObject,
	Set: ((self: __controller, value: any, skip_callback: boolean?, instant: boolean?) -> ())?,
	Get: ((self: __controller) -> any)?,
	SetOptions: ((self: __controller, options: { string }) -> ())?,
	SetTitle: ((self: __controller, title: string) -> ())?,
	SetRainbow: ((self: __controller, state: boolean) -> ())?,
	type: string?,
	value: any?,
	options: { string }?,
	root: GuiObject?,
	set: ((self: __controller, value: any, skip_callback: boolean?, instant: boolean?) -> ())?,
	get: ((self: __controller) -> any)?,
	set_options: ((self: __controller, options: { string }) -> ())?,
	set_title: ((self: __controller, title: string) -> ())?,
	set_rainbow: ((self: __controller, state: boolean) -> ())?,
}

export type __media_meta = {
	fps: number?,
	frames: number?,
	cols: number?,
	rows: number?,
	frame_w: number?,
	frame_h: number?,
	pages: { string }?,
	[string]: any,
}

export type __module_api = {
	Tab: __tab_api,
	Config: __module_config,
	Title: string,
	Flag: string,
	Side: string,
	Toggleable: boolean,
	AlwaysOpen: boolean,
	Enabled: boolean,
	Expanded: boolean,
	Order: number,
	Keyword: string,
	Column: GuiObject,
	Frame: Frame,
	Header: GuiObject,
	Body: Frame,
	Content: Frame,
	Stroke: UIStroke,
	Resize: (self: __module_api, animate: boolean?) -> (),
	SetExpanded: (self: __module_api, state: boolean, animate: boolean?) -> (),
	SetEnabled: (self: __module_api, state: boolean, skip_callback: boolean?, instant: boolean?) -> (),
	Get: (self: __module_api) -> boolean,
	Toggle: (self: __module_api, config: __toggle_config?) -> __controller,
	Slider: (self: __module_api, config: __slider_config?) -> __controller,
	Dropdown: (self: __module_api, config: __dropdown_config?) -> __controller,
	Keybind: (self: __module_api, config: __keybind_config?) -> __controller,
	Input: (self: __module_api, config: __input_config?) -> __controller,
	Button: (self: __module_api, config: __button_config?) -> __controller,
	Colorpicker: (self: __module_api, config: __colorpicker_config?) -> __controller,
	Paragraph: (self: __module_api, config: __paragraph_config?) -> __controller,
	Divider: (self: __module_api, config: __divider_config?) -> __controller,
	Label: (self: __module_api, text: string | __paragraph_config) -> __controller,
	[string]: any,
}

export type __tab_api = {
	Window: __window_api,
	Title: string,
	Index: number,
	Internal: boolean,
	Button: TextButton,
	Glyph: ImageLabel?,
	Text: TextLabel,
	Page: CanvasGroup,
	Scroller: ScrollingFrame,
	Left: Frame,
	Right: Frame,
	Modules: { __module_api },
	Select: (self: __tab_api, instant: boolean?) -> (),
	SyncIndicator: (self: __tab_api, animate: boolean?) -> (),
	Module: (self: __tab_api, config: __module_config?) -> __module_api,
	CreateModule: (self: __tab_api, config: __module_config?) -> __module_api,
	[string]: any,
}

export type __window_api = {
	Tabs: { __tab_api },
	ActiveTab: __tab_api?,
	Open: boolean,
	ToggleKey: EnumItem,
	Screen: ScreenGui,
	Root: Frame,
	RootScale: UIScale,
	Scale: UIScale,
	Holder: Frame,
	Sidebar: Frame,
	TabScroll: ScrollingFrame,
	TabHolder: Frame,
	Indicator: Frame,
	TabIndicatorTween: Tween?,
	Content: Frame,
	SearchBox: TextBox?,
	Wallpaper: ImageLabel?,
	BgCanvas: GuiObject?,
	BgVideo: any?,
	OnDestroy: (() -> ())?,
	_destroying: boolean?,
	CompactPillActive: (self: __window_api) -> boolean,
	RefreshMinimized: (self: __window_api) -> (),
	Toggle: (self: __window_api) -> (),
	SetVisible: (self: __window_api, state: boolean) -> (),
	Destroy: (self: __window_api) -> (),
	Tab: (self: __window_api, config: __tab_config?) -> __tab_api,
	Notify: (self: __window_api, options: __notify_options | string, text: string?) -> any,
	[string]: any,
}

export type __core_state = {
	saved: { [string]: any },
	connections: { RBXScriptConnection },
	theme_bindings: { __theme_binding },
	font_cache: { [any]: Font },
	ui_cursor_unlocked: boolean,
	ui_orbit_lock: boolean,
	thirdperson_active: boolean,
	get_shooter_mouse_locked: (() -> boolean)?,
	ui_mouse_bind: string?,
	on_destroy: (() -> ())?,
	pending_config_token: number,
}

export type __env_module = {
	clone: <T>(object: T) -> T,
	filesystem: boolean,
	mobile: boolean,
	overlay_display_order: number,
	gui_display_order: number,
	notify_display_order: number,
	notify_gui: ScreenGui?,
	safe_parent: (() -> Instance?)?,
	gui_parent: (() -> Instance?)?,
	ensure_plugin_cap: ((force_flip: boolean?) -> ())?,
	promote_gui: ((gui: Instance, order: number?) -> ())?,
	random_name: (() -> string)?,
	registry: (() -> { Instance })?,
	prune_registry: ((remove_gui: Instance?) -> ())?,
	adopt: ((gui: ScreenGui) -> ScreenGui)?,
	[string]: any,
}

export type __icons_module = {
	data: { [string]: __icon_entry },
	resolve: ((name: string?) -> string)?,
	[string]: any,
}

export type __theme_module = {
	palette: __theme_palette,
	defaults: __theme_palette,
	key_aliases: { [string]: string },
	resolve_key: ((key: string) -> string?)?,
	bind: ((instance: Instance, property: string, key: string) -> Instance)?,
	bind_dynamic: ((instance: Instance, property: string, resolve: () -> any) -> Instance)?,
	set: ((overrides: __theme_overrides?) -> ())?,
	set_accent: ((color: Color3) -> ())?,
	reset: (() -> ())?,
	[string]: any,
}

export type __config_module = {
	folder: string?,
	name: string?,
	enabled: boolean,
	_queued: boolean,
	encode_value: ((value: any) -> any)?,
	decode_value: ((value: any) -> any)?,
	path: (() -> string?)?,
	setup: ((folder: string, name: string?) -> ())?,
	save: (() -> ())?,
	queue: (() -> ())?,
	load: (() -> { [string]: any })?,
	set_flag: ((flag: string?, value: any) -> ())?,
	[string]: any,
}

export type __notify_module = {
	width: number,
	gap: number,
	edge: number,
	position: string,
	active: { __notify_entry },
	profiles: { [string]: __notify_profile },
	kinds: { [string]: __notify_kind },
	gui: ScreenGui?,
	layer: Frame?,
	scale: UIScale?,
	profile: (() -> __notify_profile)?,
	base_offset: ((profile: __notify_profile) -> number)?,
	restack: ((animate: boolean?) -> ())?,
	set_position: ((name: string) -> boolean)?,
	get_position: (() -> string)?,
	push: ((options: __notify_options | string, text: string?) -> any)?,
	[string]: any,
}

export type __binds_module = {
	list: { __bind_entry },
	listeners: { () -> () },
	binding: boolean,
	changed: (() -> ())?,
	on_changed: ((listener: () -> ()) -> ())?,
	attach_keybind: ((settings: __keybind_attach_settings) -> __keybind_handle?)?,
	attach_bell: ((settings: __bell_attach_settings) -> __bell_handle)?,
	[string]: any,
}

export type __util_module = {
	font: ((weight: EnumItem?) -> Font)?,
	connect: ((signal: RBXScriptSignal, callback: (...any) -> ...any) -> RBXScriptConnection)?,
	new: ((class_name: string, props: { [string]: any }?, children: { Instance }?) -> any)?,
	tween: ((instance: Instance, props: { [string]: any }, duration: number?, style: EnumItem?, direction: EnumItem?) -> Tween?)?,
	corner: ((radius: number?) -> UICorner)?,
	stroke: ((key: string?, thickness: number?, transparency: number?) -> UIStroke)?,
	gradient: ((resolve_color: () -> ColorSequence, transparency: NumberSequence?, rotation: number?) -> UIGradient)?,
	fade: ((...any) -> ())?,
	padding: ((top: number?, bottom: number?, left: number?, right: number?) -> UIPadding)?,
	list: ((gap: number?, alignment: EnumItem?) -> UIListLayout)?,
	flex_row: ((gap: number?) -> UIListLayout)?,
	grow: (() -> UIFlexItem)?,
	label: ((props: { [string]: any }?, children: { Instance }?) -> TextLabel)?,
	image: ((props: { [string]: any }?, children: { Instance }?) -> ImageLabel)?,
	hover: ((button: GuiObject, on_enter: () -> (), on_leave: () -> ()) -> ())?,
	press: ((button: GuiObject, scaler: UIScale?) -> ())?,
	round: ((value: number, decimals: number?) -> number)?,
	key_name: ((keycode: EnumItem?) -> string)?,
	to_key_code: ((value: any) -> EnumItem?)?,
	[string]: any,
}

export type __components_module = {
	option_root: ((parent: Instance, height: number?, order: number?) -> Frame)?,
	toggle: ((parent: Instance, config: __toggle_config, order: number?) -> __controller)?,
	slider: ((parent: Instance, config: __slider_config, order: number?) -> __controller)?,
	dropdown: ((parent: Instance, config: __dropdown_config, order: number?) -> __controller)?,
	keybind: ((parent: Instance, config: __keybind_config, order: number?) -> __controller)?,
	input: ((parent: Instance, config: __input_config, order: number?) -> __controller)?,
	button: ((parent: Instance, config: __button_config, order: number?) -> __controller)?,
	colorpicker: ((parent: Instance, config: __colorpicker_config, order: number?) -> __controller)?,
	paragraph: ((parent: Instance, config: __paragraph_config, order: number?) -> __controller)?,
	divider: ((parent: Instance, config: __divider_config?, order: number?) -> __controller)?,
	[string]: any,
}

export type __module_factory = {
	create: ((tab: __tab_api, config: __module_config?) -> __module_api)?,
	[string]: any,
}

export type __tab_factory = {
	indicator_position: ((window: __window_api, tab: __tab_api) -> number)?,
	slide_indicator: ((window: __window_api, tab: __tab_api, animate: boolean?) -> ())?,
	create: ((window: __window_api, config: __tab_config?) -> __tab_api)?,
	[string]: any,
}

export type __page_factory = {
	create: ((parent: Instance) -> (CanvasGroup, ScrollingFrame, Frame, Frame))?,
	[string]: any,
}

export type __media_module = {
	api_base: (() -> string?)?,
	fetch: ((media_url: string) -> (boolean, any))?,
	save: ((media_url: string, save_name: string?) -> (boolean, any))?,
	list: (() -> { string })?,
	delete: ((name: string) -> (boolean, any))?,
	stop: ((window: __window_api) -> ())?,
	set_opacity: ((value: number, window: __window_api) -> ())?,
	show_static: ((asset: string, window: __window_api) -> ())?,
	play_pages: ((assets: { string }, meta: __media_meta, window: __window_api) -> ())?,
	apply: ((name: string?, window: __window_api) -> ())?,
	[string]: any,
}

export type __window_factory = {
	block_drag: boolean,
	open: ((config: __window_config?) -> __window_api)?,
	[string]: any,
}

export type __core_bus = {
	assets: __assets_catalog,
	env: __env_module,
	services: __service_map,
	state: __core_state,
	icons: __icons_module,
	theme: __theme_module,
	layout: __layout_metrics,
	config: __config_module,
	notify: __notify_module,
	binds: __binds_module,
	util: __util_module,
	components: __components_module,
	module: __module_factory,
	tab: __tab_factory,
	page: __page_factory,
	media: __media_module,
	window: __window_factory,
}

export type __zenthra_api = {
	Version: string,
	Flags: { [string]: any },
	Options: { [string]: __controller },
	Windows: { __window_api },
	NotifyPositions: { string },
	SheetApiUrl: string,
	MediaFolder: string,
	IsMobile: boolean,
	Theme: __theme_palette,
	Binds: { __bind_entry },
	Assets: __assets_catalog,
	Icons: { [string]: __icon_entry },
	Media: __media_module,
	version: string,
	flags: { [string]: any },
	options: { [string]: __controller },
	windows: { __window_api },
	notify_positions: { string },
	sheet_api_url: string,
	media_folder: string,
	is_mobile: boolean,
	theme: __theme_palette,
	binds: { __bind_entry },
	assets: __assets_catalog,
	icons: { [string]: __icon_entry },
	media: __media_module,
	Window: ((...any) -> __window_api)?,
	CreateWindow: ((...any) -> __window_api)?,
	Notify: ((...any) -> any)?,
	SetTheme: ((...any) -> ())?,
	SetAccent: ((...any) -> ())?,
	ResetTheme: ((...any) -> ())?,
	SetNotifyPosition: ((...any) -> boolean)?,
	GetNotifyPosition: ((...any) -> string)?,
	OnBindsChanged: ((...any) -> ())?,
	SaveConfig: ((...any) -> ())?,
	GetFlag: ((...any) -> any)?,
	Init: ((self: __zenthra_api) -> __zenthra_api)?,
	window: ((...any) -> __window_api)?,
	create_window: ((...any) -> __window_api)?,
	notify: ((...any) -> any)?,
	set_theme: ((...any) -> ())?,
	set_accent: ((...any) -> ())?,
	reset_theme: ((...any) -> ())?,
	set_notify_position: ((...any) -> boolean)?,
	get_notify_position: ((...any) -> string)?,
	on_binds_changed: ((...any) -> ())?,
	save_config: ((...any) -> ())?,
	get_flag: ((...any) -> any)?,
	init: ((self: __zenthra_api) -> __zenthra_api)?,
}

export type __state_bundle = {
	rt: __runtime,
	core: __core_bus,
	zenthra: __zenthra_api,
}

return {}
