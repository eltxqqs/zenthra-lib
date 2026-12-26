--!strict

type __exec_fn = (...any) -> ...any

type __exec_api = {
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
	hookfunction: ((target: any, hook: any) -> any)?,
	firetouchinterest: __exec_fn?,
	drawing: any?,
	setidentity: ((level: number) -> ())?,
	getidentity: (() -> number)?,
}

type __ctor_api = {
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

type __stdlib_api = {
	math: any,
	string: any,
	table: any,
	task: any,
	os: any,
	utf8: any,
	bit32: any,
	buffer: any,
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

type __service_map = {
	players: any,
	replicated_storage: any,
	collection_service: any,
	run: any,
	tween: any,
	user_input: any,
	workspace: any,
	gui: any,
	http: any,
	encoding_service: any,
	core_gui: any,
	local_player: any,
}

type __tween_presets = {
	fast: TweenInfo,
	hover: TweenInfo,
	normal: TweenInfo,
	smooth: TweenInfo,
	notify: TweenInfo,
	exit_fast: TweenInfo,
	exit_normal: TweenInfo,
}

type __layout_metrics = {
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

type __runtime = {
	exec: __exec_api,
	ctor: __ctor_api,
	stdlib: __stdlib_api,
	svc: __service_map,
	cloneref: <T>(object: T) -> T,
	safe_clone: <T>(object: T) -> T,
	safe_service: (service_name: string) -> any,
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

type __theme_palette = {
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

type __theme_overrides = { [string]: Color3 }

type __theme_binding = {
	instance: Instance,
	property: string,
	key: string?,
	resolve: (() -> any)?,
}

type __asset_fonts = {
	primary: string,
}

type __asset_textures = {
	window_glow: string,
	scroll_bar: string,
}

type __assets_catalog = {
	fonts: __asset_fonts,
	textures: __asset_textures,
	icons: { [string]: string },
}

type __icon_entry = string | {
	id: string,
	rect_offset: Vector2?,
	rect_size: Vector2?,
}

type __notify_kind = {
	key: string,
	glyph: string,
}

type __notify_profile = {
	ax: number,
	ay: number,
	xs: number,
	ys: number,
	shown: number,
	hidden: number,
	sign: number,
}

type __notify_entry = {
	card: GuiObject,
	height: number,
	dismissing: boolean,
	dismiss: (() -> ())?,
}

type __notify_options = {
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

type __bind_entry = {
	flag: string,
	label: string,
	key: EnumItem?,
	Flag: string?,
	Label: string?,
	Key: EnumItem?,
	_sync: ((key: EnumItem?) -> ())?,
}

type __keybind_attach_settings = {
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

type __bell_attach_settings = {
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

type __keybind_handle = {
	chip: TextButton,
	get: () -> EnumItem?,
	disconnect: (() -> ())?,
	Chip: TextButton?,
	Get: (() -> EnumItem?)?,
	Disconnect: (() -> ())?,
}

type __bell_handle = {
	bell: ImageButton,
	is_enabled: () -> boolean,
	Bell: ImageButton?,
	IsEnabled: (() -> boolean)?,
}

type __window_config = {
	Title: string?,
	Name: string?,
	Subtitle: string?,
	SubTitle: string?,
	ToggleKey: EnumItem?,
	Keybind: EnumItem?,
	Accent: Color3?,
	Theme: __theme_overrides?,
	Icon: string?,
	ConfigFolder: (string | boolean)?,
	ConfigName: string?,
	MediaFolder: string?,
	SheetApiUrl: string?,
	CleanupKey: string?,
	OnDestroy: (() -> ())?,
	AutoSave: boolean?,
	OnConfigLoaded: (() -> ())?,
	SectionFlagPrefix: string?,
	UnlockFirstPerson: boolean?,
	BindGameCursor: boolean?,
	ConfigTab: boolean?,
	title: string?,
	name: string?,
	subtitle: string?,
	toggle_key: EnumItem?,
	keybind: EnumItem?,
	accent: Color3?,
	theme: __theme_overrides?,
	icon: string?,
	config_folder: (string | boolean)?,
	config_name: string?,
	media_folder: string?,
	sheet_api_url: string?,
	cleanup_key: string?,
	on_destroy: (() -> ())?,
	auto_save: boolean?,
	on_config_loaded: (() -> ())?,
	section_flag_prefix: string?,
	unlock_first_person: boolean?,
	bind_game_cursor: boolean?,
	config_tab: boolean?,
}

type __tab_config = {
	Title: string?,
	Name: string?,
	Icon: string?,
	Internal: boolean?,
	LayoutOrder: number?,
	OnSelect: ((tab: __tab_api) -> ())?,
	title: string?,
	name: string?,
	icon: string?,
	internal: boolean?,
	layout_order: number?,
	on_select: ((tab: __tab_api) -> ())?,
}

type __module_config = {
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

type __toggle_config = {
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

type __slider_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Min: number?,
	Max: number?,
	Default: number?,
	Decimals: number?,
	Increment: number?,
	Suffix: string?,
	Callback: ((value: number) -> ())?,
	title: string?,
	name: string?,
	flag: string?,
	min: number?,
	max: number?,
	default: number?,
	decimals: number?,
	increment: number?,
	suffix: string?,
	callback: ((value: number) -> ())?,
}

type __dropdown_config = {
	Title: string?,
	Name: string?,
	Flag: string?,
	Options: { string }?,
	Default: any?,
	Multi: boolean?,
	MaxVisible: number?,
	Maximum_options: number?,
	MaximumOptions: number?,
	Search: boolean?,
	SearchPlaceholder: string?,
	Lazy: boolean?,
	MaxRender: number?,
	OnOpen: ((...any) -> ())?,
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
	maximum_options: number?,
	search: boolean?,
	search_placeholder: string?,
	lazy: boolean?,
	max_render: number?,
	on_open: ((...any) -> ())?,
	keybind: boolean?,
	notify: boolean?,
	callback: ((value: any) -> ())?,
}

type __keybind_config = {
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

type __input_config = {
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

type __button_config = {
	Title: string?,
	Name: string?,
	Callback: (() -> ())?,
	title: string?,
	name: string?,
	callback: (() -> ())?,
}

type __colorpicker_config = {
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

type __paragraph_config = {
	Title: string?,
	Name: string?,
	Text: string?,
	RichText: boolean?,
	ColorKey: string?,
	Flag: string?,
	OnResize: (() -> ())?,
	title: string?,
	name: string?,
	text: string?,
	rich_text: boolean?,
	color_key: string?,
	flag: string?,
	on_resize: (() -> ())?,
}

type __divider_config = {
	Height: number?,
	height: number?,
}

type __controller = {
	Type: string,
	Value: any?,
	Options: { string }?,
	Root: GuiObject,
	Set: ((self: __controller, value: any, skip_callback: boolean?, instant: boolean?) -> ())?,
	Get: ((self: __controller) -> any)?,
	SetOptions: ((self: __controller, options: { string }) -> ())?,
	SetTitle: ((self: __controller, title: string) -> ())?,
	SetRainbow: ((self: __controller, state: boolean) -> ())?,
	IsOpen: ((self: __controller) -> boolean)?,
	GetOrder: ((self: __controller) -> { any })?,
	type: string?,
	value: any?,
	options: { string }?,
	root: GuiObject?,
	set: ((self: __controller, value: any, skip_callback: boolean?, instant: boolean?) -> ())?,
	get: ((self: __controller) -> any)?,
	set_options: ((self: __controller, options: { string }) -> ())?,
	set_title: ((self: __controller, title: string) -> ())?,
	set_rainbow: ((self: __controller, state: boolean) -> ())?,
	is_open: ((self: __controller) -> boolean)?,
	get_order: ((self: __controller) -> { any })?,
}

type __media_meta = {
	fps: number?,
	frames: number?,
	cols: number?,
	rows: number?,
	frame_w: number?,
	frame_h: number?,
	cellW: number?,
	cellH: number?,
	count: number?,
	counts: { number }?,
	delayMs: number?,
	ext: string?,
	pages: { string }?,
	[string]: any,
}

type __module_api = {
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
	Textbox: ((self: __module_api, config: __input_config?) -> __controller)?,
	TextBox: ((self: __module_api, config: __input_config?) -> __controller)?,
	textbox: ((self: __module_api, config: __input_config?) -> __controller)?,
	text_box: ((self: __module_api, config: __input_config?) -> __controller)?,
	Button: (self: __module_api, config: __button_config?) -> __controller,
	Colorpicker: (self: __module_api, config: __colorpicker_config?) -> __controller,
	ColorPicker: ((self: __module_api, config: __colorpicker_config?) -> __controller)?,
	color_picker: ((self: __module_api, config: __colorpicker_config?) -> __controller)?,
	Paragraph: (self: __module_api, config: __paragraph_config?) -> __controller,
	Divider: (self: __module_api, config: __divider_config?) -> __controller,
	Label: (self: __module_api, text: string | __paragraph_config) -> __controller,
	CreateToggle: ((self: __module_api, config: __toggle_config?) -> __controller)?,
	CreateSlider: ((self: __module_api, config: __slider_config?) -> __controller)?,
	CreateDropdown: ((self: __module_api, config: __dropdown_config?) -> __controller)?,
	CreateKeybind: ((self: __module_api, config: __keybind_config?) -> __controller)?,
	CreateInput: ((self: __module_api, config: __input_config?) -> __controller)?,
	CreateTextbox: ((self: __module_api, config: __input_config?) -> __controller)?,
	CreateTextBox: ((self: __module_api, config: __input_config?) -> __controller)?,
	CreateButton: ((self: __module_api, config: __button_config?) -> __controller)?,
	CreateColorpicker: ((self: __module_api, config: __colorpicker_config?) -> __controller)?,
	CreateColorPicker: ((self: __module_api, config: __colorpicker_config?) -> __controller)?,
	CreateParagraph: ((self: __module_api, config: __paragraph_config?) -> __controller)?,
	CreateDivider: ((self: __module_api, config: __divider_config?) -> __controller)?,
	CreateLabel: ((self: __module_api, text: string | __paragraph_config) -> __controller)?,
	create_toggle: ((self: __module_api, config: __toggle_config?) -> __controller)?,
	create_slider: ((self: __module_api, config: __slider_config?) -> __controller)?,
	create_dropdown: ((self: __module_api, config: __dropdown_config?) -> __controller)?,
	create_keybind: ((self: __module_api, config: __keybind_config?) -> __controller)?,
	create_input: ((self: __module_api, config: __input_config?) -> __controller)?,
	create_textbox: ((self: __module_api, config: __input_config?) -> __controller)?,
	create_text_box: ((self: __module_api, config: __input_config?) -> __controller)?,
	create_button: ((self: __module_api, config: __button_config?) -> __controller)?,
	create_colorpicker: ((self: __module_api, config: __colorpicker_config?) -> __controller)?,
	create_color_picker: ((self: __module_api, config: __colorpicker_config?) -> __controller)?,
	create_paragraph: ((self: __module_api, config: __paragraph_config?) -> __controller)?,
	create_divider: ((self: __module_api, config: __divider_config?) -> __controller)?,
	create_label: ((self: __module_api, text: string | __paragraph_config) -> __controller)?,
	[string]: any,
}

type __tab_api = {
	Window: __window_api,
	Title: string,
	Index: number,
	Internal: boolean,
	Button: TextButton,
	Glyph: ImageLabel?,
	Text: TextLabel,
	Page: Frame,
	Scroller: ScrollingFrame,
	Left: Frame,
	Right: Frame,
	Modules: { __module_api },
	Select: (self: __tab_api, instant: boolean?) -> (),
	SyncIndicator: (self: __tab_api, animate: boolean?) -> (),
	Module: (self: __tab_api, config: __module_config?) -> __module_api,
	CreateModule: (self: __tab_api, config: __module_config?) -> __module_api,
	Section: ((self: __tab_api, config: any?) -> any)?,
	section: ((self: __tab_api, config: any?) -> any)?,
	OnSelect: ((tab: __tab_api) -> ())?,
	on_select: ((tab: __tab_api) -> ())?,
	[string]: any,
}

type __window_api = {
	Tabs: { __tab_api },
	ActiveTab: __tab_api?,
	Open: boolean,
	ToggleKey: EnumItem,
	Keybind: EnumItem?,
	keybind: EnumItem?,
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
	OnConfigLoaded: (() -> ())?,
	on_config_loaded: (() -> ())?,
	GuiTab: __tab_api?,
	gui_tab: __tab_api?,
	ConfigTab: __tab_api?,
	config_tab: __tab_api?,
	ConfigsTab: __tab_api?,
	configs_tab: __tab_api?,
	RefreshConfigs: ((self: __window_api, select_name: string?) -> ())?,
	refresh_configs: ((self: __window_api, select_name: string?) -> ())?,
	_destroying: boolean?,
	CompactPillActive: (self: __window_api) -> boolean,
	RefreshMinimized: (self: __window_api) -> (),
	Toggle: (self: __window_api) -> (),
	SetVisible: (self: __window_api, state: boolean) -> (),
	Destroy: (self: __window_api) -> (),
	Tab: (self: __window_api, config: __tab_config?) -> __tab_api,
	CreateTab: ((self: __window_api, config: __tab_config?) -> __tab_api)?,
	create_tab: ((self: __window_api, config: __tab_config?) -> __tab_api)?,
	Notify: (self: __window_api, options: __notify_options | string, text: string?) -> any,
	Load: ((self: __window_api, opts: any?) -> __window_api)?,
	load: ((self: __window_api, opts: any?) -> __window_api)?,
	LoadConfig: ((self: __window_api, opts: any?) -> __window_api)?,
	load_config: ((self: __window_api, opts: any?) -> __window_api)?,
	[string]: any,
}

type __core_state = {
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

type __hook_entry = {
	target: { [any]: any },
	key: any,
	original: (...any) -> ...any,
	undo: (() -> ())?,
}

type __env_module = {
	clone: <T>(object: T) -> T,
	filesystem: boolean,
	mobile: boolean,
	viewport: Vector2,
	overlay_display_order: number,
	gui_display_order: number,
	notify_display_order: number,
	notify_gui: ScreenGui?,
	fire_touch_interest: __exec_fn?,
	get_genv: (() -> { [string]: any }?)?,
	safe_parent: (() -> Instance?)?,
	gui_parent: (() -> Instance?)?,
	player_gui_parent: ((wait_timeout: number?) -> Instance?)?,
	parent_gui: ((gui: Instance) -> (boolean, Instance?))?,
	ensure_plugin_cap: ((force_flip: boolean?) -> number?)?,
	promote_gui: ((gui: Instance, order: number?) -> ())?,
	random_name: (() -> string)?,
	registry: (() -> { Instance })?,
	prune_registry: ((remove_gui: any?) -> ())?,
	adopt: ((gui: ScreenGui) -> ScreenGui)?,
	hide_drawing_host: (() -> boolean)?,
	guard_drawing: ((force: boolean?) -> ())?,
	bind_game_cursor: ((screen: ScreenGui) -> ())?,
	set_cursor_active: ((active: boolean) -> ())?,
	__set_cursor_active: ((active: boolean) -> ())?,
	teardown: (() -> ())?,
	[string]: any,
}

type __icons_module = {
	data: { [string]: __icon_entry },
	resolve: ((name: string?) -> string)?,
	[string]: any,
}

type __theme_module = {
	palette: __theme_palette,
	defaults: __theme_palette,
	key_aliases: { [string]: string },
	resolve_key: ((key: string) -> string?)?,
	bind: ((instance: Instance, property: string, key: string) -> Instance)?,
	bind_dynamic: ((instance: Instance, property: string, resolve: () -> any) -> Instance)?,
	unbind: ((instance: Instance) -> ())?,
	prune_roots: ((roots: { Instance }) -> ())?,
	set_batching: ((enabled: boolean) -> ())?,
	clear: (() -> ())?,
	__unbind: ((instance: Instance) -> ())?,
	__prune_roots: ((roots: { Instance }) -> ())?,
	__set_batching: ((enabled: boolean) -> ())?,
	__clear: (() -> ())?,
	set: ((overrides: __theme_overrides?) -> ())?,
	set_accent: ((color: Color3) -> ())?,
	reset: (() -> ())?,
	[string]: any,
}

type __config_module = {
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
	profiles_dir: (() -> string?)?,
	autoload_path: (() -> string?)?,
	sanitize_name: ((name: any) -> string)?,
	is_ignored_flag: ((flag: string) -> boolean)?,
	snapshot: (() -> { [string]: any })?,
	apply_payload: ((payload: any, save_after: boolean?) -> (boolean, any))?,
	list_profiles: (() -> { string })?,
	save_profile: ((name: any) -> (boolean, any))?,
	load_profile: ((name: any) -> (boolean, any))?,
	delete_profile: ((name: any) -> (boolean, any))?,
	get_autoload: (() -> string)?,
	set_autoload: ((name: any) -> (boolean, any))?,
	clear_autoload: (() -> (boolean, any))?,
	read_profile_raw: ((name: any) -> ({ [string]: any }?, string?))?,
	export_string: ((format: string?) -> (string?, string?))?,
	parse_string: ((raw: any) -> ({ [string]: any }?, string?))?,
	import_string: ((raw: any) -> (boolean, any))?,
	set_clipboard: ((text: string) -> (boolean, string?))?,
	get_clipboard: (() -> (string?, boolean))?,
	export_clipboard: ((format: string?) -> (boolean, string?))?,
	import_clipboard: ((fallback_raw: string?) -> (boolean, any))?,
	base64_encode: ((raw: string) -> string?)?,
	base64_decode: ((raw: string) -> string?)?,
	[string]: any,
}

type __notify_module = {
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

type __binds_module = {
	list: { __bind_entry },
	listeners: { () -> () },
	bells: { [string]: (state: boolean) -> () }?,
	binding: boolean,
	changed: (() -> ())?,
	on_changed: ((listener: () -> ()) -> ())?,
	attach_keybind: ((settings: __keybind_attach_settings) -> __keybind_handle?)?,
	attach_bell: ((settings: __bell_attach_settings) -> __bell_handle)?,
	reset: (() -> ())?,
	__reset: (() -> ())?,
	set_batching: ((enabled: boolean) -> ())?,
	__set_batching: ((enabled: boolean) -> ())?,
	register_trigger: ((key: EnumItem?, callback: () -> ()) -> any)?,
	__register_trigger: ((key: EnumItem?, callback: () -> ()) -> any)?,
	update_trigger: ((handle: any, key: EnumItem?) -> ())?,
	__update_trigger: ((handle: any, key: EnumItem?) -> ())?,
	unregister_trigger: ((handle: any) -> ())?,
	__unregister_trigger: ((handle: any) -> ())?,
	begin_capture: ((callback: (input: InputObject) -> boolean) -> ())?,
	__begin_capture: ((callback: (input: InputObject) -> boolean) -> ())?,
	cancel_capture: ((callback: ((input: InputObject) -> boolean)?) -> ())?,
	__cancel_capture: ((callback: ((input: InputObject) -> boolean)?) -> ())?,
	[string]: any,
}

type __util_module = {
	font: ((weight: EnumItem?) -> Font)?,
	connect: ((signal: RBXScriptSignal, callback: (...any) -> ...any) -> RBXScriptConnection)?,
	disconnect: ((conn: RBXScriptConnection?) -> ())?,
	__disconnect: ((conn: RBXScriptConnection?) -> ())?,
	begin_drag: ((on_move: ((position: Vector3) -> ())?, on_end: (() -> ())?) -> ())?,
	__begin_drag: ((on_move: ((position: Vector3) -> ())?, on_end: (() -> ())?) -> ())?,
	end_drag: ((silent: boolean?) -> ())?,
	__end_drag: ((silent: boolean?) -> ())?,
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
	create: ((class_name: string, props: { [string]: any }?, children: { Instance }?) -> any)?,
	pick: ((cfg: { [string]: any }?, ...string) -> any)?,
	bind_theme: ((instance: Instance, property: string, key: string) -> Instance)?,
	bind_theme_dynamic: ((instance: Instance, property: string, resolve: () -> any) -> Instance)?,
	hook_registry: (() -> { __hook_entry })?,
	hook_method: ((target: { [any]: any }, key: any, make_replacement: ((...any) -> ...any) -> ((...any) -> ...any)?) -> ((...any) -> ...any)?)?,
	[string]: any,
}

type __components_module = {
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

type __module_factory = {
	create: ((tab: __tab_api, config: __module_config?) -> __module_api)?,
	[string]: any,
}

type __tab_factory = {
	indicator_position: ((window: __window_api, tab: __tab_api) -> number)?,
	slide_indicator: ((window: __window_api, tab: __tab_api, animate: boolean?) -> ())?,
	create: ((window: __window_api, config: __tab_config?) -> __tab_api)?,
	[string]: any,
}

type __page_factory = {
	create: ((parent: Instance?) -> (Frame, ScrollingFrame, Frame, Frame))?,
	[string]: any,
}

type __media_module = {
	api_base: (() -> string?)?,
	api_base_candidates: (() -> { string })?,
	fetch: ((media_url: string) -> ({ string }?, any))?,
	save: ((media_url: string, save_name: string?) -> (boolean, any))?,
	list: (() -> { string })?,
	delete: ((name: string) -> (boolean, any))?,
	stop: ((window: __window_api?) -> ())?,
	set_opacity: ((value: number, window: __window_api?) -> ())?,
	set_paused: ((state: boolean) -> ())?,
	is_paused: (() -> boolean)?,
	show_static: ((asset: string, window: __window_api?) -> ())?,
	play_pages: ((assets: { string }, meta: __media_meta, window: __window_api?) -> ())?,
	apply: ((name: any, window: __window_api?) -> ())?,
	[string]: any,
}

type __window_factory = {
	block_drag: boolean,
	dragging: boolean,
	open: ((config: __window_config?) -> __window_api)?,
	bind_game_cursor: ((screen: ScreenGui) -> ())?,
	mount_config_tab: ((win: __window_api, preloaded_autoload: string?) -> __tab_api?)?,
	[string]: any,
}

type __core_proxy = { [string]: any }

type __core_bus = {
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

type __zenthra_api = {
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
	Core: __core_proxy,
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
	core: __core_proxy,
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
	ListConfigs: ((...any) -> { string })?,
	SaveConfigProfile: ((...any) -> (boolean, any))?,
	LoadConfigProfile: ((...any) -> (boolean, any))?,
	DeleteConfigProfile: ((...any) -> (boolean, any))?,
	GetAutoloadConfig: ((...any) -> string)?,
	SetAutoloadConfig: ((...any) -> (boolean, any))?,
	ExportConfig: ((...any) -> (string?, string?))?,
	ImportConfig: ((...any) -> (boolean, any))?,
	ApplyConfig: ((...any) -> (boolean, any))?,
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
	list_configs: ((...any) -> { string })?,
	save_config_profile: ((...any) -> (boolean, any))?,
	load_config_profile: ((...any) -> (boolean, any))?,
	delete_config_profile: ((...any) -> (boolean, any))?,
	get_autoload_config: ((...any) -> string)?,
	set_autoload_config: ((...any) -> (boolean, any))?,
	export_config: ((...any) -> (string?, string?))?,
	import_config: ((...any) -> (boolean, any))?,
	apply_config: ((...any) -> (boolean, any))?,
	get_flag: ((...any) -> any)?,
	init: ((self: __zenthra_api) -> __zenthra_api)?,
	_applyingConfigPayload: { [string]: any }?,
	_applying_config_payload: { [string]: any }?,
}

type __state_bundle = {
	rt: __runtime,
	core: __core_bus,
	core_proxy: __core_proxy,
	zenthra: __zenthra_api,
}

local __modules: { [string]: () -> any } = {}
local __cache: { [string]: any } = {}
local __loading: { [string]: boolean } = {}

local function __require(id: string): any
	local cached = __cache[id]
	if cached ~= nil then
		return cached
	end
	local factory = __modules[id]
	if factory == nil then
		error("[zenthra] missing module: " .. tostring(id))
	end
	if __loading[id] then
		error("[zenthra] circular require: " .. tostring(id))
	end
	__loading[id] = true
	local result = factory()
	__loading[id] = nil
	if result == nil then
		result = true
	end
	__cache[id] = result
	return result
end

__modules["assets/assets"] = function(): any
local __fonts: __asset_fonts = {
	primary = "rbxasset://fonts/families/GothamSSm.json",
}

local __textures: __asset_textures = {
	window_glow = "rbxassetid://17290899982",
	scroll_bar = "rbxasset://textures/ui/Scroll/scroll-middle.png",
}

local __icons: { [string]: string } = {
	activity = "rbxassetid://10709752035",
	alarm = "rbxassetid://10709752630",
	alert = "rbxassetid://10709753149",
	anchor = "rbxassetid://10709761530",
	archive = "rbxassetid://10709762233",
	award = "rbxassetid://10709769406",
	bag = "rbxassetid://10734952273",
	ban = "rbxassetid://10709798100",
	battery = "rbxassetid://10709774640",
	bell = "rbxassetid://10709775704",
	["bell-off"] = "rbxassetid://10709775320",
	bike = "rbxassetid://10709775894",
	bluetooth = "rbxassetid://10709776655",
	bot = "rbxassetid://10709782230",
	box = "rbxassetid://10709782497",
	brush = "rbxassetid://10709782758",
	bug = "rbxassetid://10709782845",
	calendar = "rbxassetid://10709789505",
	camera = "rbxassetid://10709789686",
	car = "rbxassetid://10709789810",
	cart = "rbxassetid://10734952479",
	check = "rbxassetid://10709790644",
	checkbox = "rbxassetid://10709790537",
	chevronDown = "rbxassetid://10709790948",
	chevronLeft = "rbxassetid://10709791281",
	chevronRight = "rbxassetid://10709791437",
	chevronUp = "rbxassetid://10709791523",
	clipboard = "rbxassetid://10709799288",
	clock = "rbxassetid://10709805144",
	cloud = "rbxassetid://10709806740",
	code = "rbxassetid://10709810463",
	coins = "rbxassetid://10709811110",
	columns = "rbxassetid://10709811261",
	command = "rbxassetid://10709811365",
	compass = "rbxassetid://10709811445",
	copy = "rbxassetid://10709812159",
	cpu = "rbxassetid://10709813383",
	crosshair = "rbxassetid://10734977012",
	crown = "rbxassetid://10709818626",
	cursor = "rbxassetid://10734898476",
	database = "rbxassetid://10709818996",
	diamond = "rbxassetid://10709819149",
	dollar = "rbxassetid://10723343958",
	download = "rbxassetid://10723344270",
	droplet = "rbxassetid://10723344432",
	edit = "rbxassetid://10734883598",
	egg = "rbxassetid://10723345518",
	external = "rbxassetid://10723346684",
	eye = "rbxassetid://10723346959",
	["eye-off"] = "rbxassetid://10723346871",
	file = "rbxassetid://10723374641",
	film = "rbxassetid://10723374981",
	filter = "rbxassetid://10723375128",
	fingerprint = "rbxassetid://10723375250",
	flame = "rbxassetid://10723376114",
	folder = "rbxassetid://10723387563",
	form = "rbxassetid://10723387841",
	gamepad = "rbxassetid://10723395457",
	["gamepad-2"] = "rbxassetid://10723395215",
	gauge = "rbxassetid://10723395708",
	gem = "rbxassetid://10723396000",
	ghost = "rbxassetid://10723396107",
	gift = "rbxassetid://10723396402",
	globe = "rbxassetid://10723404337",
	grab = "rbxassetid://10723404472",
	grid = "rbxassetid://10723404936",
	hammer = "rbxassetid://10723405360",
	hand = "rbxassetid://10723405649",
	headphones = "rbxassetid://10723406165",
	heart = "rbxassetid://10723406885",
	help = "rbxassetid://10723406988",
	home = "rbxassetid://10723407389",
	hourglass = "rbxassetid://10723407498",
	image = "rbxassetid://10723415040",
	inbox = "rbxassetid://10723415335",
	info = "rbxassetid://10723415903",
	input = "rbxassetid://10734982297",
	joystick = "rbxassetid://10723416527",
	key = "rbxassetid://10723416652",
	keyboard = "rbxassetid://10723416765",
	laptop = "rbxassetid://10723423881",
	layers = "rbxassetid://10723424505",
	layout = "rbxassetid://10723425376",
	lightning = "rbxassetid://10709805727",
	link = "rbxassetid://10723426722",
	list = "rbxassetid://10723433811",
	loader = "rbxassetid://10723434070",
	lock = "rbxassetid://10723434711",
	magnet = "rbxassetid://10723435069",
	mail = "rbxassetid://10734885430",
	map = "rbxassetid://10734886202",
	["map-pin"] = "rbxassetid://10734886004",
	maximize = "rbxassetid://10734941912",
	medal = "rbxassetid://10734887072",
	menu = "rbxassetid://10734887784",
	message = "rbxassetid://10734888228",
	mic = "rbxassetid://10734888864",
	["mic-off"] = "rbxassetid://10734888646",
	minimize = "rbxassetid://10734895698",
	minus = "rbxassetid://10734896206",
	monitor = "rbxassetid://10734896881",
	moon = "rbxassetid://10734897102",
	mouse = "rbxassetid://10734898592",
	move = "rbxassetid://10734900011",
	music = "rbxassetid://10734905958",
	navigation = "rbxassetid://10734906744",
	package = "rbxassetid://10734909540",
	paintbrush = "rbxassetid://10734910187",
	palette = "rbxassetid://10734910430",
	pause = "rbxassetid://10734919336",
	pencil = "rbxassetid://10734919691",
	percent = "rbxassetid://10734919919",
	phone = "rbxassetid://10734921524",
	plane = "rbxassetid://10734922971",
	play = "rbxassetid://10734923549",
	plus = "rbxassetid://10734924532",
	pointer = "rbxassetid://10734929723",
	power = "rbxassetid://10734930466",
	["power-off"] = "rbxassetid://10734930257",
	printer = "rbxassetid://10734930632",
	puzzle = "rbxassetid://10734930886",
	radio = "rbxassetid://10734931596",
	refresh = "rbxassetid://10734933222",
	["repeat"] = "rbxassetid://10734933966",
	rewind = "rbxassetid://10734934347",
	rocket = "rbxassetid://10734934585",
	rotate = "rbxassetid://10734940654",
	ruler = "rbxassetid://10734941018",
	save = "rbxassetid://10734941499",
	scale = "rbxassetid://10734941912",
	scan = "rbxassetid://10734942565",
	scroll = "rbxassetid://10734943448",
	search = "rbxassetid://10734943674",
	send = "rbxassetid://10734943902",
	server = "rbxassetid://10734949856",
	settings = "rbxassetid://10734950309",
	share = "rbxassetid://10734950813",
	shield = "rbxassetid://10734951847",
	shuffle = "rbxassetid://10734953451",
	sidebar = "rbxassetid://10734954301",
	skip = "rbxassetid://10734961809",
	skull = "rbxassetid://10734962068",
	sliders = "rbxassetid://10734963400",
	smartphone = "rbxassetid://10734963940",
	snowflake = "rbxassetid://10734964600",
	sparkles = "rbxassetid://10734965572",
	speaker = "rbxassetid://10734965419",
	star = "rbxassetid://10734966248",
	stop = "rbxassetid://10734972621",
	sun = "rbxassetid://10734974297",
	sword = "rbxassetid://10734975486",
	swords = "rbxassetid://10734975692",
	sync = "rbxassetid://10734933056",
	table = "rbxassetid://10734976230",
	tablet = "rbxassetid://10734976394",
	tag = "rbxassetid://10734976528",
	target = "rbxassetid://10734977012",
	terminal = "rbxassetid://10734982144",
	timer = "rbxassetid://10734984606",
	toggle = "rbxassetid://10734985040",
	trash = "rbxassetid://10747362393",
	trophy = "rbxassetid://10747363809",
	truck = "rbxassetid://10747364031",
	tv = "rbxassetid://10747364593",
	umbrella = "rbxassetid://10747364971",
	unlink = "rbxassetid://10747365771",
	unlock = "rbxassetid://10747366027",
	upload = "rbxassetid://10747366434",
	user = "rbxassetid://10747373176",
	users = "rbxassetid://10747373426",
	video = "rbxassetid://10747374938",
	volume = "rbxassetid://10747376008",
	["volume-x"] = "rbxassetid://10747375880",
	wallet = "rbxassetid://10747376205",
	wand = "rbxassetid://10747376565",
	watch = "rbxassetid://10747376722",
	wifi = "rbxassetid://10747382504",
	["wifi-off"] = "rbxassetid://10747382268",
	wind = "rbxassetid://10747382750",
	x = "rbxassetid://10747384394",
	zap = "rbxassetid://10723345749",
	zoomIn = "rbxassetid://10747384552",
	zoomOut = "rbxassetid://10747384679",
}

local __assets: __assets_catalog = {
	fonts = __fonts,
	textures = __textures,
	icons = __icons,
}

return __assets
end

__modules["core/runtime"] = function(): any
local __assets: __assets_catalog = __require("assets/assets")


local __typeof = typeof
local __type = type
local __pcall = pcall

local __exec: __exec_api = {
	getgenv = (__typeof(getgenv) == "function") and getgenv or nil,
	gethui = (__typeof(gethui) == "function") and gethui or nil,
	compareinstances = (__typeof(compareinstances) == "function") and compareinstances or nil,
	loadstring = (__typeof(loadstring) == "function") and loadstring or nil,
	isfile = (__typeof(isfile) == "function") and isfile or nil,
	readfile = (__typeof(readfile) == "function") and readfile or nil,
	writefile = (__typeof(writefile) == "function") and writefile or nil,
	isfolder = (__typeof(isfolder) == "function") and isfolder or nil,
	makefolder = (__typeof(makefolder) == "function") and makefolder or nil,
	delfile = (__typeof(delfile) == "function") and delfile or nil,
	listfiles = (__typeof(listfiles) == "function") and listfiles or nil,
	request = (__typeof(request) == "function") and request or nil,
	http_request = (__typeof(http_request) == "function") and http_request or nil,
	getcustomasset = (__typeof(getcustomasset) == "function") and getcustomasset or nil,
	getsynasset = (__typeof(getsynasset) == "function") and getsynasset or nil,
	crypt = (__typeof(crypt) == "table") and crypt or nil,
	syn = (__typeof(syn) == "table") and syn or nil,
	filtergc = (__typeof(filtergc) == "function") and filtergc or nil,
	getgc = (__typeof(getgc) == "function") and getgc or nil,
	getrenv = (__typeof(getrenv) == "function") and getrenv or nil,
	setfenv = (__typeof(setfenv) == "function") and setfenv or nil,
	getfenv = (__typeof(getfenv) == "function") and getfenv or nil,
	newcclosure = (__typeof(newcclosure) == "function") and newcclosure or nil,
	hookfunction = (__typeof(hookfunction) == "function") and hookfunction or nil,
	firetouchinterest = (__typeof(firetouchinterest) == "function") and firetouchinterest or nil,
	drawing = ((__typeof(Drawing) == "table") or (__typeof(Drawing) == "userdata")) and Drawing or nil,
	setidentity = ((__typeof(setthreadidentity) == "function") and setthreadidentity)
		or ((__typeof(set_thread_identity) == "function") and set_thread_identity)
		or ((__typeof(setidentity) == "function") and setidentity)
		or nil,
	getidentity = ((__typeof(getthreadidentity) == "function") and getthreadidentity)
		or ((__typeof(get_thread_identity) == "function") and get_thread_identity)
		or ((__typeof(getidentity) == "function") and getidentity)
		or nil,
}

local __raw_cloneref: any = (__typeof(cloneref) == "function") and cloneref or nil

local function __has_find_first_child(inst: any): boolean
	return __type(inst.FindFirstChild) == "function"
end

local function __safe_clone<T>(object: T): T
	if object == nil then
		return object
	end
	if __raw_cloneref ~= nil then
		local ok, cloned = __pcall(__raw_cloneref, object)
		if ok and __typeof(cloned) == "Instance" then
			local ok_idx, has_find = __pcall(__has_find_first_child, cloned)
			if ok_idx and has_find == true then
				return cloned :: T
			end
		end
	end
	return object
end

local __cloneref: <T>(object: T) -> T = __safe_clone

local __vector3 = Vector3
local __cframe = CFrame
local __color3 = Color3
local __udim2 = UDim2
local __udim = UDim
local __vector2 = Vector2
local __tween_info = TweenInfo
local __enum = Enum
local __instance = Instance

local __stdlib: __stdlib_api = {
	math = math,
	string = string,
	table = table,
	task = task,
	os = os,
	utf8 = utf8,
	bit32 = bit32,
	buffer = buffer,
	vector2 = __vector2,
	vector3 = __vector3,
	cframe = __cframe,
	color3 = __color3,
	udim2 = __udim2,
	udim = __udim,
	tween_info = __tween_info,
	enum = __enum,
	instance = __instance,
	pairs = pairs,
	ipairs = ipairs,
	next = next,
	type = type,
	typeof = __typeof,
	tostring = tostring,
	tonumber = tonumber,
	pcall = pcall,
	select = select,
	rawget = rawget,
	rawset = rawset,
	setmetatable = setmetatable,
}

local __ctor: __ctor_api = {
	color_sequence = ColorSequence,
	color_sequence_keypoint = ColorSequenceKeypoint,
	number_sequence = NumberSequence,
	number_sequence_keypoint = NumberSequenceKeypoint,
	raycast_params = RaycastParams,
	random = Random,
	font = Font,
	v2 = __vector2.new,
	v3 = __vector3.new,
	cf = __cframe.new,
	cf_look_at = __cframe.lookAt,
	cfa = __cframe.Angles,
	tween_info = __tween_info.new,
	u2 = __udim2.new,
	u2_off = __udim2.fromOffset,
	u2_scl = __udim2.fromScale,
	u = __udim.new,
	c3_rgb = __color3.fromRGB,
	c3 = __color3.new,
	c3_hsv = __color3.fromHSV,
	inst = __instance.new,
	clock = os.clock,
}

local __game_inst: any = __safe_clone(game)

local function __get_service_raw(service_name: string): any
	return __game_inst:GetService(service_name)
end

local function __safe_service(service_name: string): any
	if __game_inst == nil then
		return nil
	end
	local ok, svc = __pcall(__get_service_raw, service_name)
	if ok and svc ~= nil then
		return __safe_clone(svc)
	end
	return nil
end

local function __read_local_player(players_svc: any): any
	return players_svc.LocalPlayer
end

local function __read_is_mobile(user_input_svc: any): boolean
	return (user_input_svc.TouchEnabled == true) and (user_input_svc.KeyboardEnabled ~= true)
end

local __players: any = __safe_service("Players")
local __replicated_storage: any = __safe_service("ReplicatedStorage")
local __collection_service: any = __safe_service("CollectionService")
local __run: any = __safe_service("RunService")
local __tween: any = __safe_service("TweenService")
local __user_input: any = __safe_service("UserInputService")
local __workspace: any = __safe_service("Workspace")
local __gui: any = __safe_service("GuiService")
local __http: any = __safe_service("HttpService")
local __encoding_service: any = __safe_service("EncodingService")
local __core_gui: any = __safe_service("CoreGui")

local __local_player: any = nil
if __players ~= nil then
	local ok_lp, lp = __pcall(__read_local_player, __players)
	if ok_lp then
		__local_player = lp
	end
end

local __svc: __service_map = {
	players = __players,
	replicated_storage = __replicated_storage,
	collection_service = __collection_service,
	run = __run,
	tween = __tween,
	user_input = __user_input,
	workspace = __workspace,
	gui = __gui,
	http = __http,
	encoding_service = __encoding_service,
	core_gui = __core_gui,
	local_player = __local_player,
}

local __is_mobile: boolean = false
if __user_input ~= nil then
	local ok_mob, mob = __pcall(__read_is_mobile, __user_input)
	if ok_mob and mob == true then
		__is_mobile = true
	end
end
local __filesystem_ready: boolean = (__exec.writefile ~= nil)
	and (__exec.readfile ~= nil)
	and (__exec.isfile ~= nil)
	and (__exec.isfolder ~= nil)
	and (__exec.makefolder ~= nil)

local __font_family: string = __assets.fonts.primary
local __weight: any = __enum.FontWeight
local __ease: EnumItem = __enum.EasingStyle.Quint
local __ease_in: EnumItem = __enum.EasingDirection.In
local __ease_out: EnumItem = __enum.EasingDirection.Out

local __tween_presets: __tween_presets = {
	fast = __ctor.tween_info(0.16, __ease, __ease_out),
	hover = __ctor.tween_info(0.18, __ease, __ease_out),
	normal = __ctor.tween_info(0.22, __ease, __ease_out),
	smooth = __ctor.tween_info(0.28, __ease, __ease_out),
	notify = __ctor.tween_info(0.34, __ease, __ease_out),
	exit_fast = __ctor.tween_info(0.18, __ease, __ease_in),
	exit_normal = __ctor.tween_info(0.22, __ease, __ease_in),
}

local __layout: __layout_metrics = {
	font_family = __font_family,
	weight = __weight,
	ease = __ease,
	ease_in = __ease_in,
	ease_out = __ease_out,
	row = __is_mobile and 30 or 24,
	option_h = __is_mobile and 30 or 24,
	field_h = __is_mobile and 34 or 30,
	tab_h = __is_mobile and 40 or 34,
	tab_pad = 8,
	tab_gap = 2,
	tab_indicator_slide = 0.22,
	width = 680,
	height = 468,
	topbar_h = 46,
	sidebar_w = 172,
	chip_h = 16,
	header_top = 46,
	control_h = __is_mobile and 36 or 30,
}

local __rt: __runtime = {
	exec = __exec,
	ctor = __ctor,
	stdlib = __stdlib,
	svc = __svc,
	cloneref = __cloneref,
	safe_clone = __safe_clone,
	safe_service = __safe_service,
	game_inst = __game_inst,
	local_player = __local_player,
	is_mobile = __is_mobile,
	filesystem_ready = __filesystem_ready,
	tween_presets = __tween_presets,
	font_family = __font_family,
	weight = __weight,
	ease = __ease,
	ease_in = __ease_in,
	ease_out = __ease_out,
	layout = __layout,
}

return __rt
end

__modules["core/state"] = function(): any
local __assets: __assets_catalog = __require("assets/assets")
local __rt: __runtime = __require("core/runtime")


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
local __options: { [string]: __controller } = {}
local __windows: { __window_api } = {}
local __notify_positions: { string } = { "Right Bottom", "Right Top", "Left Bottom", "Left Top" }
local __binds_list: { __bind_entry } = {}
local __icons_data: { [string]: __icon_entry } = {}
local __media_slot: __media_module = {}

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

local __core_proxy: __core_proxy = __setmetatable({}, {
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
end

__modules["core/env"] = function(): any
local __state: __state_bundle = __require("core/state")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __env: __env_module = __core.env

local __exec = __rt.exec
local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __enum = __stdlib.enum

local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __pairs = __stdlib.pairs
local __ipairs = __stdlib.ipairs
local __rawget = __stdlib.rawget
local __rawset = __stdlib.rawset
local __setmetatable = __stdlib.setmetatable
local __task_spawn = __stdlib.task.spawn
local __task_wait = __stdlib.task.wait
local __task_cancel = __stdlib.task.cancel
local __math_random = __stdlib.math.random
local __string_sub = __stdlib.string.sub
local __string_lower = __stdlib.string.lower
local __string_find = __stdlib.string.find
local __table_create = __stdlib.table.create
local __table_concat = __stdlib.table.concat
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear

local __inst = __ctor.inst
local __v2 = __ctor.v2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __clock = __ctor.clock

local __fallback_registry: { Instance } = {}
local __cap_ready: boolean = false
local __last_identity: number? = nil
local __gui_chars: string = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
local __gui_chars_len: number = #__gui_chars

local __drawing_host_hints: { string } = { "drawing", "dxdraw", "render", "overlay", "espgui" }
local __drawing_hosts: { [Instance]: boolean } = __setmetatable({}, { __mode = "k" })
local __drawing_host_probe_done: boolean = false
local __last_drawing_guard: number = 0

local __vp_ws_conn: RBXScriptConnection? = nil
local __vp_cam_conn: RBXScriptConnection? = nil
local __vp_poll_alive: boolean = false
local __vp_poll_token: number = 0
local __vp_poll_thread: thread? = nil

type __cursor_pair = {
	from: any,
	to: any,
	is_root: boolean,
	is_gui: boolean,
	is_img: boolean,
	is_txt: boolean,
}

local __cursor_overlay: Frame? = nil
local __cursor_source: any = nil
local __cursor_clone: any = nil
local __cursor_pairs: { __cursor_pair } = {}
local __cursor_rs_conn: RBXScriptConnection? = nil
local __cursor_pg_conn: RBXScriptConnection? = nil
local __cursor_if_conn: RBXScriptConnection? = nil
local __cursor_probe_conn: RBXScriptConnection? = nil
local __cursor_enabled: boolean = false
local __cursor_active: boolean = false
local __cursor_probed: boolean = false

local function __get_genv(): { [string]: any }?
	local fn = __exec.getgenv
	if fn == nil then
		return nil
	end
	local ok, env_tbl = __pcall(fn)
	if ok and __type(env_tbl) == "table" then
		return env_tbl :: { [string]: any }
	end
	return nil
end

local function __read_name(inst: any): string
	return inst.Name
end

local function __read_parent(inst: any): Instance?
	return inst.Parent
end

local function __write_parent(inst: any, target: Instance): ()
	inst.Parent = target
end

local function __destroy_instance(inst: any): ()
	inst:Destroy()
end

local function __disconnect_conn(conn: RBXScriptConnection): ()
	conn:Disconnect()
end

local function __read_local_player(players_svc: any): any
	return players_svc.LocalPlayer
end

local function __get_local_player(): any
	local lp = __svc.local_player
	if lp ~= nil then
		return lp
	end
	local players_svc = __svc.players
	if players_svc ~= nil then
		local ok_lp, found = __pcall(__read_local_player, players_svc)
		if ok_lp and found ~= nil then
			__svc.local_player = found
			return found
		end
	end
	return nil
end

local function __find_player_gui_raw(lp: any): any
	return lp:FindFirstChildOfClass("PlayerGui") or lp:FindFirstChild("PlayerGui")
end

local function __wait_player_gui_raw(lp: any, timeout: number): any
	return lp:WaitForChild("PlayerGui", timeout)
end

local function __find_player_gui_no_wait(): Instance?
	local lp = __get_local_player()
	if not lp then
		return nil
	end
	local ok_find, pg = __pcall(__find_player_gui_raw, lp)
	if ok_find and __typeof(pg) == "Instance" then
		return pg :: Instance
	end
	return nil
end

local function __wait_player_gui(timeout: number?): Instance?
	local lp = __get_local_player()
	if not lp then
		return nil
	end
	local ok_wait, pg = __pcall(__wait_player_gui_raw, lp, timeout or 5)
	if ok_wait and __typeof(pg) == "Instance" then
		return pg :: Instance
	end
	return nil
end

local function __player_gui_parent(wait_timeout: number?): Instance?
	local pg = __find_player_gui_no_wait()
	if pg ~= nil then
		return pg
	end
	if __type(wait_timeout) == "number" and (wait_timeout :: number) > 0 then
		return __wait_player_gui(wait_timeout)
	end
	return nil
end

local function __get_core_gui(): Instance?
	local cg = __svc.core_gui
	if __typeof(cg) == "Instance" then
		return cg :: Instance
	end
	local fetched = __rt.safe_service("CoreGui")
	if __typeof(fetched) == "Instance" then
		__svc.core_gui = fetched
		return fetched :: Instance
	end
	return nil
end

local function __is_same_instance(a: any, b: any): boolean
	if a == b then
		return true
	end
	if __exec.compareinstances ~= nil then
		local ok_cmp, same = __pcall(__exec.compareinstances, a, b)
		if ok_cmp and same == true then
			return true
		end
	end
	return false
end

local function __is_player_gui_or_descendant(inst: any, player_gui: Instance?): boolean
	if not player_gui or __typeof(inst) ~= "Instance" then
		return false
	end
	if __is_same_instance(inst, player_gui) then
		return true
	end
	local ok_check, is_descendant = __pcall(inst.IsDescendantOf, inst, player_gui)
	return ok_check and is_descendant == true
end

local function __is_usable_hidden_container(hidden: any, player_gui: Instance?): boolean
	if __typeof(hidden) ~= "Instance" or __is_player_gui_or_descendant(hidden, player_gui) then
		return false
	end
	local ok_name, name_val = __pcall(__read_name, hidden)
	if not ok_name or name_val == "RobloxGui" then
		return false
	end
	local ok_layer, is_layer = __pcall(hidden.IsA, hidden, "LayerCollector")
	if not ok_layer or is_layer then
		return false
	end
	local ok_screen, is_screen = __pcall(hidden.IsA, hidden, "ScreenGui")
	if ok_screen and is_screen then
		return false
	end
	local ok_kids = __pcall(hidden.GetChildren, hidden)
	return ok_kids == true
end

local function __try_parent_gui(gui: any, container: any): boolean
	if __typeof(gui) ~= "Instance" or __typeof(container) ~= "Instance" then
		return false
	end
	local ok_set = __pcall(__write_parent, gui, container)
	if not ok_set then
		return false
	end
	local ok_check, parent_now = __pcall(__read_parent, gui)
	return ok_check and parent_now ~= nil
end

local function __ensure_plugin_cap(_force_flip: boolean?): number?
	local set_id = __exec.setidentity
	if not set_id then
		return nil
	end
	local get_id = __exec.getidentity
	local prev: number? = nil
	if get_id then
		local ok_cur, cur = __pcall(get_id)
		if ok_cur and __type(cur) == "number" then
			prev = cur :: number
		end
	end
	__pcall(set_id, 8)
	__last_identity = prev
	__cap_ready = true
	return prev
end

local function __parent_gui(gui: Instance): (boolean, Instance?)
	if __typeof(gui) ~= "Instance" then
		return false, nil
	end
	local player_gui: Instance? = __find_player_gui_no_wait()

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			if __try_parent_gui(gui, hidden) then
				return true, hidden :: Instance
			end
		end
	end

	local prev_id: number? = __ensure_plugin_cap(true)
	local cg = __get_core_gui()
	if __typeof(cg) == "Instance" then
		local ok_parent = __try_parent_gui(gui, cg)
		if __exec.setidentity and __type(prev_id) == "number" then
			__pcall(__exec.setidentity, prev_id :: number)
		end
		if ok_parent then
			return true, cg :: Instance
		end
	elseif __exec.setidentity and __type(prev_id) == "number" then
		__pcall(__exec.setidentity, prev_id :: number)
	end

	local pg = player_gui or __wait_player_gui(5)
	if __typeof(pg) == "Instance" then
		if __try_parent_gui(gui, pg) then
			return true, pg :: Instance
		end
	end

	return false, nil
end

local function __safe_parent(): Instance?
	local player_gui: Instance? = __find_player_gui_no_wait()

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			return hidden :: Instance
		end
	end

	local cg = __get_core_gui()
	local ok_core: boolean = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
	if not ok_core then
		local prev_id: number? = __ensure_plugin_cap(true)
		cg = __get_core_gui()
		ok_core = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
		if __exec.setidentity and __type(prev_id) == "number" then
			__pcall(__exec.setidentity, prev_id :: number)
		end
	end
	if ok_core then
		return cg :: Instance
	end

	return player_gui or __wait_player_gui(5) or cg
end

local function __gui_parent(): Instance?
	local player_gui: Instance? = __find_player_gui_no_wait()

	if __exec.gethui then
		local ok_h, hidden = __pcall(__exec.gethui)
		if ok_h and __is_usable_hidden_container(hidden, player_gui) then
			return hidden :: Instance
		end
	end

	local cg = __get_core_gui()
	local ok_core = __typeof(cg) == "Instance" and __pcall(__read_name, cg)
	if ok_core then
		return cg :: Instance
	end

	return player_gui or __wait_player_gui(5)
end

local function __apply_screen_props(gui: any, order: number, check_diff: boolean): ()
	if check_diff then
		if gui.IgnoreGuiInset ~= true then
			gui.IgnoreGuiInset = true
		end
		if gui.ResetOnSpawn ~= false then
			gui.ResetOnSpawn = false
		end
		if gui.AutoLocalize ~= false then
			gui.AutoLocalize = false
		end
		if gui.DisplayOrder ~= order then
			gui.DisplayOrder = order
		end
		if gui.Enabled ~= true then
			gui.Enabled = true
		end
	else
		gui.IgnoreGuiInset = true
		gui.ResetOnSpawn = false
		gui.AutoLocalize = false
		gui.DisplayOrder = order
		gui.Enabled = true
	end
end

local function __promote_gui(gui: ScreenGui, order: number?): ()
	if __typeof(gui) ~= "Instance" then
		return
	end
	local ok_screen, is_screen = __pcall(gui.IsA, gui, "ScreenGui")
	if not ok_screen or not is_screen then
		return
	end

	local resolved_order: number = order or __env.gui_display_order
	local ok_props = __pcall(__apply_screen_props, gui, resolved_order, true)
	if not ok_props then
		__ensure_plugin_cap(true)
		__pcall(__apply_screen_props, gui, resolved_order, false)
	end

	local g: any = gui
	__pcall(function()
		g.ClipToDeviceSafeArea = false
	end)
	__pcall(function()
		g.SafeAreaCompatibility = __enum.SafeAreaCompatibility.None
	end)
	__pcall(function()
		g.ScreenInsets = __enum.ScreenInsets.None
	end)
	__pcall(function()
		g.ZIndexBehavior = __enum.ZIndexBehavior.Sibling
	end)

	local target_parent: Instance? = __gui_parent()
	if not target_parent then
		__parent_gui(gui)
		return
	end

	local function __in_target_parent(): boolean
		local ok_p, parent_now = __pcall(__read_parent, gui)
		if not ok_p or not parent_now then
			return false
		end
		if __is_same_instance(parent_now, target_parent) then
			return true
		end
		local ok_is, is_core = __pcall(parent_now.IsA, parent_now, "CoreGui")
		return ok_is and is_core == true
	end

	if not __in_target_parent() then
		local ok_set = __try_parent_gui(gui, target_parent)
		if not ok_set or not __in_target_parent() then
			local ok_fallback = __parent_gui(gui)
			if not ok_fallback then
				__task_spawn(function()
					__ensure_plugin_cap(true)
					local ok_alive, parent_now = __pcall(__read_parent, gui)
					if ok_alive and parent_now == nil then
						__parent_gui(gui)
					end
				end)
			end
		end
	end
end

local function __random_name(): string
	local n: number = __math_random(9, 15)
	local parts: { string } = __table_create(n)
	for index = 1, n do
		local pick: number = __math_random(1, __gui_chars_len)
		parts[index] = __string_sub(__gui_chars, pick, pick)
	end
	return __table_concat(parts)
end

local function __registry(): { Instance }
	local genv = __get_genv()
	if genv then
		local registry = __rawget(genv, "__ZenthraGuis")
		if __type(registry) ~= "table" then
			registry = {}
			__rawset(genv, "__ZenthraGuis", registry)
		end
		return registry :: { Instance }
	end
	return __fallback_registry
end

local function __prune_registry(remove_gui: any?): ()
	local registry: { Instance } = __registry()
	if remove_gui == true then
		for index = #registry, 1, -1 do
			local item = registry[index]
			if __typeof(item) == "Instance" then
				__pcall(__destroy_instance, item)
			end
			__table_remove(registry, index)
		end
		return
	end

	local target_inst: Instance? = (__typeof(remove_gui) == "Instance") and (remove_gui :: Instance) or nil
	for index = #registry, 1, -1 do
		local item = registry[index]
		if __typeof(item) ~= "Instance" or (target_inst ~= nil and item == target_inst) then
			__table_remove(registry, index)
		end
	end
end

local function __protect_gui_instance(gui: any): ()
	local genv = __get_genv()
	local protect: any = genv and __rawget(genv, "protectgui") or nil
	if __typeof(protect) ~= "function" then
		local syn_tbl = (genv and __rawget(genv, "syn")) or __exec.syn
		protect = (__type(syn_tbl) == "table") and (syn_tbl :: any).protect_gui or nil
	end
	if __typeof(protect) == "function" then
		__pcall(protect, gui)
	end
end

local function __adopt(gui: ScreenGui): ScreenGui
	if __typeof(gui) ~= "Instance" then
		return gui
	end
	__protect_gui_instance(gui)

	local registry: { Instance } = __registry()
	for index = #registry, 1, -1 do
		if __typeof(registry[index]) ~= "Instance" then
			__table_remove(registry, index)
		elseif registry[index] == (gui :: any) then
			return gui
		end
	end
	__table_insert(registry, gui :: Instance)
	return gui
end

local function __read_drawing_new(drawing_lib: any): boolean
	return __type(drawing_lib.new) == "function"
end

local function __get_drawing_lib(): any
	local drawing_lib: any = __exec.drawing
	if drawing_lib == nil then
		local genv = __get_genv()
		if genv ~= nil then
			drawing_lib = __rawget(genv, "Drawing")
		end
	end
	if drawing_lib == nil then
		return nil
	end
	local ok_new, has_new = __pcall(__read_drawing_new, drawing_lib)
	if ok_new and has_new == true then
		return drawing_lib
	end
	return nil
end

local function __drawing_relocation_target(): Instance?
	local hidden = __safe_parent()
	local player_gui = __find_player_gui_no_wait()
	if hidden == nil or __is_player_gui_or_descendant(hidden, player_gui) then
		return nil
	end
	return hidden
end

local function __conceal_drawing_host(gui: any, hidden: Instance?): boolean
	if __typeof(gui) ~= "Instance" then
		return false
	end
	local changed: boolean = false
	__protect_gui_instance(gui)

	local ok_name, raw_name = __pcall(__read_name, gui)
	if ok_name and __type(raw_name) == "string" then
		local lowered: string = __string_lower(raw_name)
		for _, hint in __ipairs(__drawing_host_hints) do
			if __string_find(lowered, hint, 1, true) ~= nil then
				__pcall(function()
					gui.Name = __random_name()
				end)
				changed = true
				break
			end
		end
	end

	__pcall(function()
		if gui:IsA("ScreenGui") and gui.ResetOnSpawn then
			gui.ResetOnSpawn = false
			changed = true
		end
	end)

	if hidden ~= nil then
		local ok_parent, parent_now = __pcall(__read_parent, gui)
		if ok_parent and not __is_same_instance(parent_now, hidden) then
			if __try_parent_gui(gui, hidden) then
				changed = true
			end
		end
	end

	return changed
end

local function __remove_probe_drawing(probe: any): ()
	if __type(probe.Remove) == "function" then
		probe:Remove()
	elseif __type(probe.Destroy) == "function" then
		probe:Destroy()
	end
end

local function __hide_drawing_host(): boolean
	local drawing_lib = __get_drawing_lib()
	if drawing_lib == nil then
		return false
	end

	local hidden: Instance? = __drawing_relocation_target()
	local touched: number = 0
	local has_live_host: boolean = false

	for gui in __pairs(__drawing_hosts) do
		local ok_p, parent_now = __pcall(__read_parent, gui)
		if ok_p and parent_now ~= nil then
			has_live_host = true
			if __conceal_drawing_host(gui, hidden) then
				touched += 1
			end
		end
	end

	if has_live_host and __drawing_host_probe_done then
		return touched > 0
	end

	local roots: { Instance } = {}
	local cg = __get_core_gui()
	if cg ~= nil then
		__table_insert(roots, cg)
	end
	if #roots == 0 then
		__drawing_host_probe_done = true
		return touched > 0
	end

	local ours: { [Instance]: boolean } = {}
	for _, gui in __ipairs(__registry()) do
		ours[gui] = true
	end

	for _, root in __ipairs(roots) do
		local ok_ch, children = __pcall(root.GetChildren, root)
		if ok_ch and __type(children) == "table" then
			for _, child in __ipairs(children :: { Instance }) do
				local ok_is, is_layer = __pcall(child.IsA, child, "LayerCollector")
				if ok_is and is_layer and not ours[child] and not __drawing_hosts[child] then
					local ok_nm, child_name = __pcall(__read_name, child)
					if ok_nm and __type(child_name) == "string" then
						local lowered: string = __string_lower(child_name)
						for _, hint in __ipairs(__drawing_host_hints) do
							if __string_find(lowered, hint, 1, true) ~= nil then
								__drawing_hosts[child] = true
								has_live_host = true
								if __conceal_drawing_host(child, hidden) then
									touched += 1
								end
								break
							end
						end
					end
				end
			end
		end
	end

	__drawing_host_probe_done = true

	return touched > 0
end

local function __guard_drawing(force: boolean?): ()
	if not force and __drawing_host_probe_done then
		for gui in __pairs(__drawing_hosts) do
			local ok_p, parent_now = __pcall(__read_parent, gui)
			if ok_p and parent_now ~= nil then
				return
			end
		end
	end
	local now: number = __clock()
	if not force and (now - __last_drawing_guard) < 3 then
		return
	end
	__last_drawing_guard = now
	__pcall(__hide_drawing_host)
end

local function __is_valid_cursor_source(candidate: any): boolean
	if __typeof(candidate) ~= "Instance" then
		return false
	end
	local ok_p, parent_now = __pcall(__read_parent, candidate)
	if not ok_p or parent_now == nil then
		return false
	end
	local ok_dmg, anc_dmg = __pcall(candidate.FindFirstAncestor, candidate, "DamageGraph")
	if ok_dmg and anc_dmg ~= nil then
		return false
	end
	local ok_cat, anc_cat = __pcall(candidate.FindFirstAncestor, candidate, "GUI_Catalog")
	if ok_cat and anc_cat ~= nil then
		return false
	end
	local ok_txt, is_txt = __pcall(candidate.IsA, candidate, "TextLabel")
	if ok_txt and is_txt then
		return false
	end
	local ok_sub, sub_txt = __pcall(candidate.FindFirstChildWhichIsA, candidate, "TextLabel", true)
	if ok_sub and sub_txt ~= nil then
		return false
	end
	return true
end

local function __sync_cursor_prop(to: any, from: any, prop: string): ()
	local value = from[prop]
	if to[prop] ~= value then
		to[prop] = value
	end
end

local function __drop_env_conn(conn: RBXScriptConnection?): ()
	if conn == nil then
		return
	end
	local disc = __core.util.__disconnect
	if __type(disc) == "function" then
		__pcall(disc, conn)
		return
	end
	__pcall(__disconnect_conn, conn)
	local conns = __core.state.connections
	local count: number = #conns
	for idx = count, 1, -1 do
		if conns[idx] == conn then
			if idx < count then
				conns[idx] = conns[count]
			end
			conns[count] = nil :: any
			break
		end
	end
end

local function __track_env_conn(signal: any, fn: (...any) -> ()): RBXScriptConnection?
	if signal == nil then
		return nil
	end
	local util_conn = __core.util.__connect
	if __type(util_conn) == "function" then
		local ok_u, c_u = __pcall(util_conn, signal, fn)
		if ok_u and c_u ~= nil then
			return c_u :: RBXScriptConnection
		end
		return nil
	end
	local ok_c, c_raw = __pcall(signal.Connect, signal, fn)
	if ok_c and c_raw ~= nil then
		__table_insert(__core.state.connections, c_raw :: RBXScriptConnection)
		return c_raw :: RBXScriptConnection
	end
	return nil
end

local function __collect_cursor_pairs(from: any, to: any, is_root: boolean, out: { __cursor_pair }): ()
	if __typeof(from) ~= "Instance" or __typeof(to) ~= "Instance" then
		return
	end
	local ok_fg, f_gui = __pcall(from.IsA, from, "GuiObject")
	local ok_tg, t_gui = __pcall(to.IsA, to, "GuiObject")
	local ok_fi, f_img = __pcall(from.IsA, from, "ImageLabel")
	local ok_ti, t_img = __pcall(to.IsA, to, "ImageLabel")
	local ok_ft, f_txt = __pcall(from.IsA, from, "TextLabel")
	local ok_tt, t_txt = __pcall(to.IsA, to, "TextLabel")
	out[#out + 1] = {
		from = from,
		to = to,
		is_root = is_root,
		is_gui = ok_fg and ok_tg and f_gui == true and t_gui == true,
		is_img = ok_fi and ok_ti and f_img == true and t_img == true,
		is_txt = ok_ft and ok_tt and f_txt == true and t_txt == true,
	}
	local ok_ch, children = __pcall(from.GetChildren, from)
	if ok_ch and __type(children) == "table" then
		for _, child in __ipairs(children :: { Instance }) do
			local ok_fc, copy = __pcall(to.FindFirstChild, to, child.Name)
			if ok_fc and copy ~= nil then
				__collect_cursor_pairs(child, copy, false, out)
			end
		end
	end
end

local function __paint_cursor_cached(): ()
	for idx = 1, #__cursor_pairs do
		local pair: __cursor_pair = __cursor_pairs[idx]
		local from = pair.from
		local to = pair.to
		if pair.is_gui then
			__sync_cursor_prop(to, from, "Visible")
			__sync_cursor_prop(to, from, "AnchorPoint")
			__sync_cursor_prop(to, from, "Rotation")
			if pair.is_root then
				local abs = from.AbsolutePosition
				local size = from.AbsoluteSize
				local anc = from.AnchorPoint
				local parent = to.Parent
				local origin = (parent and parent:IsA("GuiObject")) and parent.AbsolutePosition or __v2(0, 0)
				local want_size = __u2_off(size.X, size.Y)
				local want_pos = __u2_off(
					abs.X + size.X * anc.X - origin.X,
					abs.Y + size.Y * anc.Y - origin.Y
				)
				if to.Size ~= want_size then
					to.Size = want_size
				end
				if to.Position ~= want_pos then
					to.Position = want_pos
				end
			else
				__sync_cursor_prop(to, from, "Size")
				__sync_cursor_prop(to, from, "Position")
			end
		end
		if pair.is_img then
			__sync_cursor_prop(to, from, "Image")
			__sync_cursor_prop(to, from, "ImageColor3")
			__sync_cursor_prop(to, from, "ImageTransparency")
			__sync_cursor_prop(to, from, "ImageRectOffset")
			__sync_cursor_prop(to, from, "ImageRectSize")
			__sync_cursor_prop(to, from, "ScaleType")
		end
		if pair.is_txt then
			__sync_cursor_prop(to, from, "Text")
			__sync_cursor_prop(to, from, "TextColor3")
			__sync_cursor_prop(to, from, "TextTransparency")
			__sync_cursor_prop(to, from, "TextStrokeTransparency")
			__sync_cursor_prop(to, from, "TextSize")
		end
	end
end

local function __sync_viewport_from_cam(cam: any): ()
	if cam == nil then
		return
	end
	local sz = cam.ViewportSize
	if __typeof(sz) == "Vector2" and sz.X > 0 and sz.Y > 0 then
		__env.viewport = sz
	end
end

local function __stop_vp_poll(): ()
	__vp_poll_alive = false
	__vp_poll_token += 1
	local thr = __vp_poll_thread
	__vp_poll_thread = nil
	if thr ~= nil and __task_cancel ~= nil then
		__pcall(__task_cancel, thr)
	end
end

local function __start_vp_poll_fallback(): ()
	__stop_vp_poll()
	if __svc.workspace == nil or __task_wait == nil then
		return
	end
	__vp_poll_alive = true
	__vp_poll_token += 1
	local tok: number = __vp_poll_token
	__vp_poll_thread = __task_spawn(function()
		while __vp_poll_alive and __vp_poll_token == tok do
			__task_wait(0.3)
			if not __vp_poll_alive or __vp_poll_token ~= tok then
				break
			end
			local ws = __svc.workspace
			if ws ~= nil then
				local ok_c, cur_cam = __pcall(function()
					return ws.CurrentCamera
				end)
				if ok_c and cur_cam ~= nil then
					__pcall(__sync_viewport_from_cam, cur_cam)
				end
			end
		end
	end)
end

local function __bind_camera_viewport(cam: any): ()
	if __vp_cam_conn ~= nil then
		local prev = __vp_cam_conn
		__vp_cam_conn = nil
		__drop_env_conn(prev)
	end
	__stop_vp_poll()
	if cam == nil then
		return
	end
	__pcall(__sync_viewport_from_cam, cam)
	local ok_sig, sig = __pcall(function()
		return cam:GetPropertyChangedSignal("ViewportSize")
	end)
	if ok_sig and sig ~= nil then
		__vp_cam_conn = __track_env_conn(sig, function()
			__pcall(__sync_viewport_from_cam, cam)
		end)
	end
	if __vp_cam_conn == nil then
		__start_vp_poll_fallback()
	end
end

local function __stop_viewport_tracker(): ()
	__stop_vp_poll()
	if __vp_ws_conn ~= nil then
		local prev_ws = __vp_ws_conn
		__vp_ws_conn = nil
		__drop_env_conn(prev_ws)
	end
	if __vp_cam_conn ~= nil then
		local prev_cam = __vp_cam_conn
		__vp_cam_conn = nil
		__drop_env_conn(prev_cam)
	end
end

local function __start_viewport_tracker(): ()
	__stop_viewport_tracker()
	local ws = __svc.workspace
	if ws == nil then
		return
	end
	local ok_cam, cam = __pcall(function()
		return ws.CurrentCamera
	end)
	if ok_cam and cam ~= nil then
		__bind_camera_viewport(cam)
	end
	local ok_sig, sig = __pcall(function()
		return ws:GetPropertyChangedSignal("CurrentCamera")
	end)
	if ok_sig and sig ~= nil then
		__vp_ws_conn = __track_env_conn(sig, function()
			local ok_next, next_cam = __pcall(function()
				return ws.CurrentCamera
			end)
			__bind_camera_viewport(if ok_next then next_cam else nil)
		end)
	end
end

local function __ensure_viewport_tracker(): ()
	if __vp_ws_conn == nil or (__vp_ws_conn :: any).Connected ~= true then
		__start_viewport_tracker()
	end
end

local function __disconnect_cursor_watchers(): ()
	if __cursor_pg_conn ~= nil then
		local c = __cursor_pg_conn
		__cursor_pg_conn = nil
		__drop_env_conn(c)
	end
	if __cursor_if_conn ~= nil then
		local c = __cursor_if_conn
		__cursor_if_conn = nil
		__drop_env_conn(c)
	end
	if __cursor_probe_conn ~= nil then
		local c = __cursor_probe_conn
		__cursor_probe_conn = nil
		__drop_env_conn(c)
	end
end

local function __disconnect_cursor_render(): ()
	if __cursor_rs_conn ~= nil then
		local c = __cursor_rs_conn
		__cursor_rs_conn = nil
		__drop_env_conn(c)
	end
end

local function __destroy_cursor_clone(): ()
	__table_clear(__cursor_pairs)
	if __cursor_clone ~= nil then
		local dead = __cursor_clone
		__cursor_clone = nil
		__pcall(__destroy_instance, dead)
	end
end

local function __reset_cursor_state(): ()
	__disconnect_cursor_render()
	__disconnect_cursor_watchers()
	__destroy_cursor_clone()
	__cursor_source = nil
	__cursor_overlay = nil
	__cursor_enabled = false
	__cursor_active = false
	__cursor_probed = false
end

local function __mount_cursor_source(candidate: any): boolean
	local overlay = __cursor_overlay
	if overlay == nil or overlay.Parent == nil then
		return false
	end
	if not __is_valid_cursor_source(candidate) then
		return false
	end
	__destroy_cursor_clone()
	local ok_clone, cloned = __pcall(candidate.Clone, candidate)
	if not ok_clone or cloned == nil then
		return false
	end
	cloned.Name = "Cursor"
	local ok_gui, is_gui = __pcall(cloned.IsA, cloned, "GuiObject")
	if ok_gui and is_gui == true then
		cloned.ZIndex = 100001
		cloned.Active = false
	end
	local ok_parent = __pcall(__write_parent, cloned, overlay)
	if not ok_parent then
		__ensure_plugin_cap(true)
		ok_parent = __pcall(__write_parent, cloned, overlay)
	end
	if not ok_parent or cloned.Parent ~= overlay then
		__pcall(__destroy_instance, cloned)
		return false
	end
	__cursor_source = candidate
	__cursor_clone = cloned
	__collect_cursor_pairs(candidate, cloned, true, __cursor_pairs)
	return true
end

local function __probe_cursor_once(): boolean
	local player_gui = __find_player_gui_no_wait()
	if player_gui == nil then
		return false
	end
	local ok_if, iface = __pcall(player_gui.FindFirstChild, player_gui, "Interface")
	local candidate: any = nil
	if ok_if and iface ~= nil then
		local ok_c, found = __pcall(iface.FindFirstChild, iface, "Cursor")
		if ok_c then
			candidate = found
		end
	end
	if __mount_cursor_source(candidate) then
		return true
	end
	local ok_deep, deep = __pcall(player_gui.FindFirstChild, player_gui, "Cursor", true)
	if ok_deep and deep ~= nil then
		return __mount_cursor_source(deep)
	end
	return false
end

local __start_cursor_render: () -> ()
local __attach_cursor_watchers: () -> ()

__attach_cursor_watchers = function(): ()
	__disconnect_cursor_watchers()
	if not __cursor_enabled or not __cursor_active or __cursor_source ~= nil then
		return
	end
	local player_gui = __find_player_gui_no_wait()
	if player_gui == nil then
		return
	end
	local function __watch_interface(iface: any): ()
		if __cursor_if_conn ~= nil then
			local prev = __cursor_if_conn
			__cursor_if_conn = nil
			__drop_env_conn(prev)
		end
		if iface == nil then
			return
		end
		local ok_sig, sig = __pcall(function()
			return iface.ChildAdded
		end)
		if ok_sig and sig ~= nil then
			__cursor_if_conn = __track_env_conn(sig, function(child: any)
				if not __cursor_enabled or not __cursor_active or __cursor_source ~= nil then
					return
				end
				local ok_nm, nm = __pcall(__read_name, child)
				if ok_nm and nm == "Cursor" and __mount_cursor_source(child) then
					__disconnect_cursor_watchers()
					__start_cursor_render()
				end
			end)
		end
	end
	local ok_if, existing_if = __pcall(player_gui.FindFirstChild, player_gui, "Interface")
	if ok_if and existing_if ~= nil then
		__watch_interface(existing_if)
	end
	local ok_pg_sig, pg_sig = __pcall(function()
		return player_gui.ChildAdded
	end)
	if ok_pg_sig and pg_sig ~= nil then
		__cursor_pg_conn = __track_env_conn(pg_sig, function(child: any)
			if not __cursor_enabled or not __cursor_active or __cursor_source ~= nil then
				return
			end
			local ok_nm, nm = __pcall(__read_name, child)
			if not ok_nm then
				return
			end
			if nm == "Cursor" then
				if __mount_cursor_source(child) then
					__disconnect_cursor_watchers()
					__start_cursor_render()
				end
			elseif nm == "Interface" then
				local ok_fc, found = __pcall(child.FindFirstChild, child, "Cursor")
				if ok_fc and found ~= nil and __mount_cursor_source(found) then
					__disconnect_cursor_watchers()
					__start_cursor_render()
					return
				end
				__watch_interface(child)
			end
		end)
	end
end

__start_cursor_render = function(): ()
	if not __cursor_enabled or not __cursor_active or __svc.run == nil then
		return
	end
	if __cursor_rs_conn ~= nil and (__cursor_rs_conn :: any).Connected == true then
		return
	end
	if __cursor_source == nil or __cursor_clone == nil or __cursor_overlay == nil then
		return
	end
	local overlay = __cursor_overlay
	__cursor_rs_conn = __track_env_conn(__svc.run.RenderStepped, function()
		if not __cursor_enabled or not __cursor_active or overlay.Parent == nil then
			__disconnect_cursor_render()
			if overlay.Parent == nil then
				__reset_cursor_state()
			elseif overlay.Visible then
				__pcall(function()
					overlay.Visible = false
				end)
			end
			return
		end
		local src = __cursor_source
		local cln = __cursor_clone
		local ok_sp, src_parent = __pcall(__read_parent, src)
		if not ok_sp or src_parent == nil or cln == nil or cln.Parent ~= overlay then
			__cursor_source = nil
			__destroy_cursor_clone()
			if overlay.Visible then
				__pcall(function()
					overlay.Visible = false
				end)
			end
			__disconnect_cursor_render()
			__attach_cursor_watchers()
			return
		end
		__pcall(__paint_cursor_cached)
		if not overlay.Visible then
			__pcall(function()
				overlay.Visible = true
			end)
		end
	end)
end

local function __set_cursor_active(active: boolean): ()
	if active == true then
		__ensure_viewport_tracker()
		local overlay = __cursor_overlay
		if not __cursor_enabled or overlay == nil or overlay.Parent == nil then
			return
		end
		__cursor_active = true
		if __cursor_source ~= nil then
			local ok_sp, src_parent = __pcall(__read_parent, __cursor_source)
			if not ok_sp or src_parent == nil or __cursor_clone == nil or __cursor_clone.Parent ~= overlay then
				__cursor_source = nil
				__destroy_cursor_clone()
			end
		end
		if __cursor_source == nil and not __cursor_probed then
			__cursor_probed = true
			__probe_cursor_once()
		end
		if __cursor_source ~= nil then
			__disconnect_cursor_watchers()
			__start_cursor_render()
		else
			if overlay.Visible then
				__pcall(function()
					overlay.Visible = false
				end)
			end
			__disconnect_cursor_render()
			__attach_cursor_watchers()
		end
		return
	end

	for _, win: any in __ipairs(__zenthra.Windows) do
		if win.Open == true and win._destroying ~= true then
			return
		end
	end
	__cursor_active = false
	__disconnect_cursor_render()
	__disconnect_cursor_watchers()
	if __cursor_overlay ~= nil and __cursor_overlay.Visible then
		local ov = __cursor_overlay
		__pcall(function()
			ov.Visible = false
		end)
	end
end

local function __bind_game_cursor(screen: ScreenGui): ()
	if __typeof(screen) ~= "Instance" or __svc.run == nil then
		return
	end
	if __cursor_overlay ~= nil and __cursor_overlay.Parent == screen then
		return
	end

	__reset_cursor_state()

	local overlay = __inst("Frame") :: Frame
	overlay.Name = __random_name()
	overlay.BackgroundTransparency = 1
	overlay.BorderSizePixel = 0
	overlay.Size = __u2_scl(1, 1)
	overlay.Visible = false
	overlay.Active = false
	overlay.ZIndex = 100000
	local ok_overlay = __pcall(__write_parent, overlay, screen)
	if not ok_overlay then
		__ensure_plugin_cap(true)
		__pcall(__write_parent, overlay, screen)
	end

	__cursor_overlay = overlay
	__cursor_enabled = true
	__cursor_probed = false
	__set_cursor_active(true)
end

local function __teardown(): ()
	local genv = __get_genv()
	__stop_viewport_tracker()
	__reset_cursor_state()
	__drawing_host_probe_done = false
	__last_drawing_guard = 0
	__table_clear(__drawing_hosts)

	__core.state.pending_config_token = (__core.state.pending_config_token or 0) + 1
	__core.config._queued = false
	__core.window.dragging = false
	__core.window.block_drag = false

	local end_drag = __core.util.__end_drag
	if __type(end_drag) == "function" then
		__pcall(end_drag, true)
	end

	local on_destroy = __core.state.on_destroy
	__core.state.on_destroy = nil
	if __type(on_destroy) == "function" then
		__pcall(on_destroy)
	end

	local media = __core.media
	local stop_fn: any = media and (media.__stop or media.stop or media.Stop) or nil
	if __type(stop_fn) == "function" then
		for _, win in __ipairs(__zenthra.Windows) do
			__pcall(stop_fn, win)
		end
	end

	local bind_name = __core.state.ui_mouse_bind
	__core.state.ui_mouse_bind = nil
	if bind_name and __svc.run ~= nil then
		__pcall(function()
			__svc.run:UnbindFromRenderStep(bind_name)
		end)
	end

	__core.state.ui_cursor_unlocked = false
	__core.state.ui_orbit_lock = false
	__core.state.thirdperson_active = false
	__core.state.get_shooter_mouse_locked = nil

	local reset_binds = __core.binds.__reset
	if __type(reset_binds) == "function" then
		__pcall(reset_binds)
	end

	for _, conn in __ipairs(__core.state.connections) do
		__pcall(__disconnect_conn, conn)
	end
	__table_clear(__core.state.connections)

	local clear_theme = __core.theme.__clear
	if __type(clear_theme) == "function" then
		__pcall(clear_theme)
	else
		__table_clear(__core.state.theme_bindings)
	end

	__table_clear(__zenthra.Options)
	__table_clear(__zenthra.Binds)
	__table_clear(__core.binds.listeners)
	__core.binds.binding = false

	local registry = __registry()
	for _, gui in __ipairs(registry) do
		if __typeof(gui) == "Instance" then
			__pcall(__destroy_instance, gui)
		end
	end
	__table_clear(registry)

	if genv then
		__rawset(genv, "__ZenthraTeardown", nil)
	end
end

__env.__get_genv = __get_genv
__env.__safe_parent = __safe_parent
__env.__gui_parent = __gui_parent
__env.__player_gui_parent = __player_gui_parent
__env.__parent_gui = __parent_gui
__env.__ensure_plugin_cap = __ensure_plugin_cap
__env.__promote_gui = __promote_gui
__env.__random_name = __random_name
__env.__registry = __registry
__env.__prune_registry = __prune_registry
__env.__adopt = __adopt
__env.__hide_drawing_host = __hide_drawing_host
__env.__guard_drawing = __guard_drawing
__env.__bind_game_cursor = __bind_game_cursor
__env.__set_cursor_active = __set_cursor_active
__env.__teardown = __teardown

__env.get_genv = __get_genv
__env.safe_parent = __safe_parent
__env.gui_parent = __gui_parent
__env.player_gui_parent = __player_gui_parent
__env.parent_gui = __parent_gui
__env.ensure_plugin_cap = __ensure_plugin_cap
__env.promote_gui = __promote_gui :: any
__env.random_name = __random_name
__env.registry = __registry
__env.prune_registry = __prune_registry :: any
__env.adopt = __adopt
__env.hide_drawing_host = __hide_drawing_host
__env.guard_drawing = __guard_drawing
__env.bind_game_cursor = __bind_game_cursor
__env.set_cursor_active = __set_cursor_active
__env.teardown = __teardown

__core.window.__bind_game_cursor = __bind_game_cursor
__core.window.bind_game_cursor = __bind_game_cursor

do
	__ensure_plugin_cap(false)
	local genv = __get_genv()
	local previous = genv and __rawget(genv, "__ZenthraTeardown") or nil
	if __type(previous) == "function" then
		__pcall(previous)
	end

	local registry = __registry()
	for _, gui in __ipairs(registry) do
		if __typeof(gui) == "Instance" then
			__pcall(__destroy_instance, gui)
		end
	end
	__table_clear(registry)

	if genv then
		__rawset(genv, "__ZenthraTeardown", __teardown)
	end
	__start_viewport_tracker()
end

return __env
end

__modules["core/icons"] = function(): any
local __state: __state_bundle = __require("core/state")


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
end

__modules["core/util"] = function(): any
local __state: __state_bundle = __require("core/state")
local __env: __env_module = __require("core/env")
local __icons: __icons_module = __require("core/icons")
local __theme: __theme_module = __require("core/theme")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __util: __util_module = __core.util

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __layout = __rt.layout
local __presets: __tween_presets = __rt.tween_presets

local __enum = __stdlib.enum
local __pcall = __stdlib.pcall
local __pairs = __stdlib.pairs
local __ipairs = __stdlib.ipairs
local __select = __stdlib.select
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __tostring = __stdlib.tostring
local __rawget = __stdlib.rawget
local __rawset = __stdlib.rawset
local __setmetatable = __stdlib.setmetatable
local __math_floor = __stdlib.math.floor
local __string_gsub = __stdlib.string.gsub
local __string_match = __stdlib.string.match
local __table_insert = __stdlib.table.insert
local __table_create = __stdlib.table.create

local __inst = __ctor.inst
local __u = __ctor.u
local __font_ctor = __ctor.font
local __tween_info = __ctor.tween_info
local __num_seq = __ctor.number_sequence
local __num_seq_kp = __ctor.number_sequence_keypoint

local __ease: EnumItem = __rt.ease
local __ease_in: EnumItem = __rt.ease_in
local __ease_out: EnumItem = __rt.ease_out
local __enum_mb1: EnumItem = __enum.UserInputType.MouseButton1
local __enum_touch: EnumItem = __enum.UserInputType.Touch
local __enum_move: EnumItem = __enum.UserInputType.MouseMovement
local __enum_playing: EnumItem = __enum.PlaybackState.Playing

local __font_cache: { [any]: Font } = __core.state.font_cache
local __connections: { RBXScriptConnection } = __core.state.connections
local __conn_idx: { [RBXScriptConnection]: number } = __setmetatable({}, { __mode = "k" })
local __active_tweens: { [Instance]: { [string]: Tween } } = __setmetatable({}, { __mode = "k" })
local __fallback_hooks: { __hook_entry } = {}

local __tween_info_cache: { [any]: { [any]: { [number]: TweenInfo } } } = {
	[__ease] = {
		[__ease_out] = {
			[0.16] = __presets.fast,
			[0.18] = __presets.hover,
			[0.22] = __presets.normal,
			[0.28] = __presets.smooth,
			[0.34] = __presets.notify,
		},
		[__ease_in] = {
			[0.18] = __presets.exit_fast,
			[0.22] = __presets.exit_normal,
		},
	},
}

local __drag_active: boolean = false
local __drag_move_cb: ((position: Vector3) -> ())? = nil
local __drag_end_cb: (() -> ())? = nil
local __drag_move_conn: RBXScriptConnection? = nil
local __drag_end_conn: RBXScriptConnection? = nil

local function __pick(cfg: { [string]: any }?, ...: string): any
	if __type(cfg) ~= "table" then
		return nil
	end
	local count: number = __select("#", ...)
	local tbl: { [string]: any } = cfg :: { [string]: any }
	for index = 1, count do
		local key: any = __select(index, ...)
		if key ~= nil then
			local value = tbl[key]
			if value ~= nil then
				return value
			end
		end
	end
	return nil
end

local function __connect(signal: RBXScriptSignal, fn: (...any) -> ()): RBXScriptConnection
	local conn: RBXScriptConnection = signal:Connect(fn)
	local next_idx: number = #__connections + 1
	__connections[next_idx] = conn
	__conn_idx[conn] = next_idx
	return conn
end

local function __disconnect(conn: RBXScriptConnection?): ()
	if conn == nil then
		return
	end
	local c: RBXScriptConnection = conn :: RBXScriptConnection
	__pcall((c :: any).Disconnect, c)
	local idx: number? = __conn_idx[c]
	__conn_idx[c] = nil
	local count: number = #__connections
	if idx ~= nil and idx >= 1 and idx <= count and __connections[idx] == c then
		local last: RBXScriptConnection = __connections[count]
		__connections[count] = nil :: any
		if idx < count and last ~= nil then
			__connections[idx] = last
			__conn_idx[last] = idx
		end
		return
	end
	for scan = count, 1, -1 do
		if __connections[scan] == c then
			local last: RBXScriptConnection = __connections[count]
			__connections[count] = nil :: any
			if scan < count and last ~= nil then
				__connections[scan] = last
				__conn_idx[last] = scan
			end
			break
		end
	end
end

local function __end_drag(silent: boolean?): ()
	local was_active: boolean = __drag_active
	local end_cb = __drag_end_cb
	__drag_active = false
	__drag_move_cb = nil
	__drag_end_cb = nil
	if __drag_move_conn ~= nil then
		local move_c = __drag_move_conn
		__drag_move_conn = nil
		__disconnect(move_c)
	end
	if __drag_end_conn ~= nil then
		local end_c = __drag_end_conn
		__drag_end_conn = nil
		__disconnect(end_c)
	end
	if was_active then
		__core.window.block_drag = false
		if silent ~= true and end_cb ~= nil then
			__pcall(end_cb)
		end
	end
end

local function __begin_drag(on_move: ((position: Vector3) -> ())?, on_end: (() -> ())?): ()
	if __drag_active then
		__end_drag(false)
	end
	__drag_active = true
	__drag_move_cb = on_move
	__drag_end_cb = on_end
	__core.window.block_drag = true
	local uis = __svc.user_input
	if uis == nil then
		return
	end
	if on_move ~= nil then
		__drag_move_conn = __connect(uis.InputChanged, function(input: InputObject)
			if not __drag_active then
				return
			end
			local kind = input.UserInputType
			if kind == __enum_move or kind == __enum_touch then
				local move_cb = __drag_move_cb
				if move_cb ~= nil then
					move_cb(input.Position)
				end
			end
		end)
	end
	__drag_end_conn = __connect(uis.InputEnded, function(input: InputObject)
		if not __drag_active then
			return
		end
		local kind = input.UserInputType
		if kind == __enum_mb1 or kind == __enum_touch then
			__end_drag(false)
		end
	end)
end

local function __hook_registry(): { __hook_entry }
	local get_genv = __rt.exec.getgenv
	if get_genv ~= nil then
		local ok_env, genv = __pcall(get_genv)
		if ok_env and __type(genv) == "table" then
			local registry = __rawget(genv, "__ZenthraHooks")
			if __type(registry) ~= "table" then
				registry = {}
				__rawset(genv, "__ZenthraHooks", registry)
			end
			return registry :: { __hook_entry }
		end
	end
	return __fallback_hooks
end

local function __hook_method(
	target: { [any]: any },
	key: any,
	make_replacement: ((...any) -> ...any) -> ((...any) -> ...any)?
): ((...any) -> ...any)?
	if __type(target) ~= "table" or __type(make_replacement) ~= "function" then
		return nil
	end

	local registry: { __hook_entry } = __hook_registry()
	local slot: __hook_entry? = nil
	for _, entry in __ipairs(registry) do
		if entry.target == target and entry.key == key then
			slot = entry
			break
		end
	end

	if slot ~= nil then
		if slot.undo ~= nil then
			__pcall(slot.undo)
			slot.undo = nil
		end
		if __type(slot.original) == "function" then
			target[key] = slot.original
		end
	end

	local original: any = target[key]
	if __type(original) ~= "function" then
		return nil
	end

	local reach_original: (...any) -> ...any = original
	local function __call_original(...: any): ...any
		return reach_original(...)
	end

	local inner_replacement: any = make_replacement(__call_original)
	if __type(inner_replacement) ~= "function" then
		return nil
	end

	local function __replacement(...: any): ...any
		return inner_replacement(...)
	end

	local entry: __hook_entry = slot or {
		target = target,
		key = key,
		original = original,
		undo = nil,
	}
	entry.original = original
	entry.undo = nil

	local hook_fn = __rt.exec.hookfunction
	if __type(hook_fn) == "function" then
		local ok_hook, restored = __pcall(hook_fn, original, __replacement)
		if ok_hook and __type(restored) == "function" then
			reach_original = restored
			entry.undo = function()
				__pcall(hook_fn, original, restored)
			end
			if slot == nil then
				__table_insert(registry, entry)
			end
			return __call_original
		end
	end

	target[key] = __replacement
	entry.undo = function()
		target[key] = original
	end
	if slot == nil then
		__table_insert(registry, entry)
	end
	return __call_original
end

local function __bind_theme(inst: Instance, prop: string, key: string): Instance
	return __theme.__bind(inst, prop, key)
end

local function __bind_theme_dynamic(inst: Instance, prop: string, resolve: () -> any): Instance
	return __theme.__bind_dynamic(inst, prop, resolve)
end

local function __font(weight: Enum.FontWeight?): Font
	local resolved_weight: any = weight or __layout.weight.Medium
	local cached: Font? = __font_cache[resolved_weight]
	if not cached then
		cached = __font_ctor.new(__layout.font_family, resolved_weight)
		__font_cache[resolved_weight] = cached :: Font
	end
	return cached :: Font
end

local function __set_instance_parent(inst: Instance, parent: Instance): ()
	inst.Parent = parent
end

local function __create(
	class_name: string,
	props: { [string]: any }?,
	children: { Instance }?
): Instance
	local instance: Instance = __inst(class_name)
	local target: any = instance
	local parent: Instance? = nil

	if props ~= nil then
		parent = props.Parent
		for property, value in __pairs(props) do
			if property ~= "Parent" then
				target[property] = value
			end
		end
	end

	if children ~= nil then
		for _, child in __ipairs(children) do
			child.Parent = instance
		end
	end

	if parent ~= nil then
		local ok_parent = __pcall(__set_instance_parent, instance, parent)
		if not ok_parent then
			__env.__ensure_plugin_cap(true)
			__pcall(__set_instance_parent, instance, parent)
		end
	end

	return instance
end

local function __create_tween_direct(svc: any, inst: Instance, info: TweenInfo, props: { [string]: any }): Tween
	return svc:Create(inst, info, props)
end

local function __resolve_tween_info(duration: number, style: EnumItem, direction: EnumItem): TweenInfo
	local by_style = __tween_info_cache[style]
	if by_style == nil then
		by_style = {}
		__tween_info_cache[style] = by_style
	end
	local by_dir = by_style[direction]
	if by_dir == nil then
		by_dir = {}
		by_style[direction] = by_dir
	end
	local cached = by_dir[duration]
	if cached ~= nil then
		return cached
	end
	local created: TweenInfo = __tween_info(duration, style, direction)
	by_dir[duration] = created
	return created
end

local function __is_notify_descendant(inst: Instance): boolean
	local ng = __core.notify.gui
	if ng == nil then
		return false
	end
	if inst == ng then
		return true
	end
	local ok, is_d = __pcall(inst.IsDescendantOf, inst, ng)
	return ok and is_d == true
end

local function __should_instant_tween(inst: Instance, eff_duration: number): boolean
	if eff_duration <= 0 then
		return true
	end
	local z_any: any = __zenthra
	if z_any._applying_config_payload ~= nil or z_any._applyingConfigPayload ~= nil then
		return not __is_notify_descendant(inst)
	end
	local windows = __zenthra.Windows
	local win_count: number = #windows
	if win_count == 0 then
		return false
	end
	local any_visible: boolean = false
	for idx = 1, win_count do
		local win: any = windows[idx]
		if win._ConfigLoading == true then
			return not __is_notify_descendant(inst)
		end
		local holder = win.Holder
		if win.Open == true or (holder ~= nil and holder.Visible == true) then
			any_visible = true
		end
	end
	if not any_visible then
		return not __is_notify_descendant(inst)
	end
	return false
end

local function __apply_props_direct(inst: Instance, props: { [string]: any }): ()
	local target: any = inst
	for prop, val in __pairs(props) do
		if target[prop] ~= val then
			target[prop] = val
		end
	end
end

local function __tween(
	inst: Instance,
	props: { [string]: any },
	duration: number?,
	style: Enum.EasingStyle?,
	direction: Enum.EasingDirection?
): Tween?
	if not inst or __type(props) ~= "table" then
		return nil
	end

	local inst_map = __active_tweens[inst]
	if inst_map ~= nil then
		for prop in __pairs(props) do
			local prev = inst_map[prop]
			if prev ~= nil then
				local prev_state = (prev :: any).PlaybackState
				if prev_state == nil or prev_state == __enum_playing then
					__pcall(prev.Cancel, prev)
				end
				inst_map[prop] = nil
			end
		end
	end

	local eff_duration: number = duration or 0.22
	if __should_instant_tween(inst, eff_duration) then
		local ok_dir = __pcall(__apply_props_direct, inst, props)
		if not ok_dir then
			__env.__ensure_plugin_cap(true)
			__pcall(__apply_props_direct, inst, props)
		end
		return nil
	end

	local eff_style: EnumItem = (style :: any) or __ease
	local eff_direction: EnumItem = (direction :: any) or __ease_out
	local info: TweenInfo = __resolve_tween_info(eff_duration, eff_style, eff_direction)

	local svc = __svc.tween
	local ok, animation = __pcall(__create_tween_direct, svc, inst, info, props)
	if not ok then
		__env.__ensure_plugin_cap(true)
		ok, animation = __pcall(__create_tween_direct, svc, inst, info, props)
	end
	if not ok or not animation then
		return nil
	end

	local active_map: { [string]: Tween }
	if inst_map == nil then
		active_map = {}
		__active_tweens[inst] = active_map
	else
		active_map = inst_map
	end
	for prop in __pairs(props) do
		active_map[prop] = animation
	end

	local ok_play = __pcall(animation.Play, animation)
	if not ok_play then
		for prop in __pairs(props) do
			if active_map[prop] == animation then
				active_map[prop] = nil
			end
		end
		return nil
	end

	return animation
end

local function __corner(radius: (number | UDim)?): UICorner
	local corner_radius: UDim = (__typeof(radius) == "UDim") and (radius :: UDim) or __u(0, (radius :: number?) or 8)
	return __create("UICorner", {
		CornerRadius = corner_radius,
	}) :: UICorner
end

local function __stroke(key: string?, thickness: number?, transparency: number?): UIStroke
	local outline = __create("UIStroke", {
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
	}) :: UIStroke
	__bind_theme(outline, "Color", key or "border")
	return outline
end

local function __gradient(
	resolve_color: (() -> ColorSequence)?,
	transparency: NumberSequence?,
	rotation: number?
): UIGradient
	local grad = __create("UIGradient", {
		Transparency = transparency or __num_seq.new(0),
		Rotation = rotation or 0,
	}) :: UIGradient
	if resolve_color ~= nil then
		__bind_theme_dynamic(grad, "Color", resolve_color)
	end
	return grad
end

local function __fade(...: any): NumberSequence
	local count: number = __select("#", ...)
	if count <= 0 then
		return __num_seq.new(0)
	end
	if count == 1 then
		local single: number = __select(1, ...)
		return __num_seq.new(single)
	end
	local points = __table_create(count)
	local denom: number = count - 1
	for index = 1, count do
		local value: number = __select(index, ...)
		points[index] = __num_seq_kp.new((index - 1) / denom, value)
	end
	return __num_seq.new(points)
end

local function __padding(top: number?, bottom: number?, left: number?, right: number?): UIPadding
	local t: number = top or 0
	local l: number = left or 0
	return __create("UIPadding", {
		PaddingTop = __u(0, t),
		PaddingBottom = __u(0, bottom or t),
		PaddingLeft = __u(0, l),
		PaddingRight = __u(0, right or l),
	}) :: UIPadding
end

local function __list(gap: number?, alignment: Enum.HorizontalAlignment?): UIListLayout
	return __create("UIListLayout", {
		Padding = __u(0, gap or 0),
		SortOrder = __enum.SortOrder.LayoutOrder,
		HorizontalAlignment = alignment or __enum.HorizontalAlignment.Left,
	}) :: UIListLayout
end

local function __flex_row(gap: number?): UIListLayout
	return __create("UIListLayout", {
		Padding = __u(0, gap or 6),
		FillDirection = __enum.FillDirection.Horizontal,
		VerticalAlignment = __enum.VerticalAlignment.Center,
		SortOrder = __enum.SortOrder.LayoutOrder,
	}) :: UIListLayout
end

local function __grow(): UIFlexItem
	return __create("UIFlexItem", {
		FlexMode = __enum.UIFlexMode.Fill,
	}) :: UIFlexItem
end

local function __label(props: { [string]: any }?, children: { Instance }?): TextLabel
	local cfg: { [string]: any } = props or {}
	local weight: Enum.FontWeight? = (cfg.Weight ~= nil) and cfg.Weight or cfg.weight
	local color_key: string? = (cfg.ColorKey ~= nil) and cfg.ColorKey or cfg.color_key
	cfg.Weight = nil
	cfg.weight = nil
	cfg.ColorKey = nil
	cfg.color_key = nil

	if cfg.BackgroundTransparency == nil then
		cfg.BackgroundTransparency = 1
	end
	cfg.FontFace = __font(weight or __layout.weight.Medium)
	cfg.TextSize = cfg.TextSize or 12
	cfg.TextXAlignment = cfg.TextXAlignment or __enum.TextXAlignment.Left
	cfg.AutoLocalize = false

	local text = __create("TextLabel", cfg, children) :: TextLabel
	__bind_theme(text, "TextColor3", color_key or "text")
	return text
end

local function __image(props: { [string]: any }?, children: { Instance }?): ImageLabel
	local cfg: { [string]: any } = props or {}
	local color_key: string? = (cfg.ColorKey ~= nil) and cfg.ColorKey or cfg.color_key
	cfg.ColorKey = nil
	cfg.color_key = nil

	local requested: any = cfg.Image
	local resolved_entry = __icons.__resolve_entry and __icons.__resolve_entry(requested) or nil
	if __type(resolved_entry) == "table" then
		local tbl: any = resolved_entry
		cfg.Image = (__type(tbl.id) == "string") and tbl.id or ""
		if cfg.ImageRectOffset == nil and tbl.rect_offset ~= nil then
			cfg.ImageRectOffset = tbl.rect_offset
		end
		if cfg.ImageRectSize == nil and tbl.rect_size ~= nil then
			cfg.ImageRectSize = tbl.rect_size
		end
	else
		cfg.Image = __icons.__resolve(requested)
	end

	if cfg.BackgroundTransparency == nil then
		cfg.BackgroundTransparency = 1
	end
	cfg.ScaleType = cfg.ScaleType or __enum.ScaleType.Fit

	local picture = __create("ImageLabel", cfg, children) :: ImageLabel
	if
		cfg.Image == ""
		and __type(requested) == "string"
		and requested ~= ""
		and __icons.pending ~= nil
	then
		__icons.pending[picture] = requested
	end
	if color_key ~= nil then
		__bind_theme(picture, "ImageColor3", color_key)
	end
	return picture
end

local function __hover(button: GuiButton, on_enter: () -> (), on_leave: () -> ()): (RBXScriptConnection, RBXScriptConnection)
	local hovered: boolean = false
	local c_enter: RBXScriptConnection = __connect(button.MouseEnter, function()
		if __core.window.dragging or __core.window.block_drag then
			return
		end
		hovered = true
		on_enter()
	end)
	local c_leave: RBXScriptConnection = __connect(button.MouseLeave, function()
		if not hovered then
			return
		end
		hovered = false
		if __core.window.dragging then
			return
		end
		on_leave()
	end)
	return c_enter, c_leave
end

local function __press(button: GuiButton, scaler: UIScale?): ()
	if not scaler then
		return
	end
	local target_scaler: UIScale = scaler
	local pressed: boolean = false
	__connect(button.MouseButton1Down, function()
		pressed = true
		__tween(target_scaler, { Scale = 0.97 }, 0.09)
	end)
	__connect(button.MouseButton1Up, function()
		if not pressed then
			return
		end
		pressed = false
		__tween(target_scaler, { Scale = 1 }, 0.28, __enum.EasingStyle.Back)
	end)
	__connect(button.MouseLeave, function()
		if not pressed then
			return
		end
		pressed = false
		__tween(target_scaler, { Scale = 1 }, 0.2)
	end)
end

local function __round(value: number, decimals: number?): number
	local factor: number = 10 ^ (decimals or 0)
	return __math_floor(value * factor + 0.5) / factor
end

local function __key_name(keycode: Enum.KeyCode?): string
	if __typeof(keycode) == "EnumItem" then
		local raw: string = __tostring(keycode)
		local stripped: string = __string_gsub(raw, "^Enum%.KeyCode%.", "")
		stripped = __string_gsub(stripped, "^Enum%.UserInputType%.", "")
		return stripped
	end
	return "None"
end

local function __lookup_keycode_member(member: string): EnumItem
	return __enum.KeyCode[member]
end

local function __lookup_enum_member(enum_class: string, member: string): EnumItem
	return __enum[enum_class][member]
end

local function __to_key_code(value: any): Enum.KeyCode?
	if __typeof(value) == "EnumItem" then
		return value :: Enum.KeyCode
	end
	if __type(value) ~= "string" then
		return nil
	end
	local raw: string = value :: string
	local enum_class, member = __string_match(raw, "^Enum%.(%w+)%.(%w+)$")
	if enum_class and member then
		local ok_full, item = __pcall(__lookup_enum_member, enum_class, member)
		if ok_full and item ~= nil then
			return item :: Enum.KeyCode
		end
	end
	local ok, keycode = __pcall(__lookup_keycode_member, raw)
	if ok and keycode ~= nil then
		return keycode :: Enum.KeyCode
	end
	return nil
end

__util.__pick = __pick
__util.__connect = __connect
__util.__disconnect = __disconnect
__util.__begin_drag = __begin_drag
__util.__end_drag = __end_drag
__util.__hook_registry = __hook_registry
__util.__hook_method = __hook_method
__util.__bind_theme = __bind_theme
__util.__bind_theme_dynamic = __bind_theme_dynamic
__util.__font = __font
__util.__create = __create
__util.__tween = __tween
__util.__corner = __corner
__util.__stroke = __stroke
__util.__gradient = __gradient
__util.__fade = __fade
__util.__padding = __padding
__util.__list = __list
__util.__flex_row = __flex_row
__util.__grow = __grow
__util.__label = __label
__util.__image = __image
__util.__hover = __hover
__util.__press = __press
__util.__round = __round
__util.__key_name = __key_name
__util.__to_key_code = __to_key_code

__util.pick = __pick
__util.connect = __connect
__util.disconnect = __disconnect
__util.begin_drag = __begin_drag
__util.end_drag = __end_drag
__util.hook_registry = __hook_registry
__util.hook_method = __hook_method
__util.bind_theme = __bind_theme
__util.bind_theme_dynamic = __bind_theme_dynamic
__util.font = __font
__util.new = __create
__util.create = __create
__util.tween = __tween :: any
__util.corner = __corner :: any
__util.stroke = __stroke
__util.gradient = __gradient :: any
__util.fade = __fade :: any
__util.padding = __padding
__util.list = __list :: any
__util.flex_row = __flex_row
__util.grow = __grow
__util.label = __label
__util.image = __image
__util.hover = __hover :: any
__util.press = __press :: any
__util.round = __round
__util.key_name = __key_name :: any
__util.to_key_code = __to_key_code :: any

return __util
end

__modules["core/theme"] = function(): any
local __state: __state_bundle = __require("core/state")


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
end

__modules["core/config"] = function(): any
local __state: __state_bundle = __require("core/state")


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
end

__modules["core/notify"] = function(): any
local __state: __state_bundle = __require("core/state")
local __env: __env_module = __require("core/env")
local __util: __util_module = __require("core/util")
local __theme: __theme_module = __require("core/theme")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __notify: __notify_module = __core.notify

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __layout = __rt.layout
local __enum = __stdlib.enum

local __v2 = __ctor.v2
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl

local __pcall = __stdlib.pcall
local __ipairs = __stdlib.ipairs
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __math_max = __stdlib.math.max
local __math_abs = __stdlib.math.abs
local __string_lower = __stdlib.string.lower
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __task_defer = __stdlib.task.defer
local __task_delay = __stdlib.task.delay

local __notify_gui: ScreenGui? = nil
local __notify_layer: Frame? = nil
local __notify_scale: UIScale? = nil

local function __read_gui_inset_y(): number
	local inset = __svc.gui:GetGuiInset()
	return inset.Y
end

local function __destroy_card(card: CanvasGroup): ()
	card:Destroy()
end

local function __ensure_layer(): (ScreenGui, Frame, UIScale)
	local existing_gui = __notify_gui
	local existing_layer = __notify_layer
	local existing_scale = __notify_scale

	if
		existing_gui ~= nil
		and existing_layer ~= nil
		and existing_scale ~= nil
		and existing_layer.Parent == existing_gui
		and existing_scale.Parent == existing_layer
	then
		return existing_gui, existing_layer, existing_scale
	end

	local screen = __env.__adopt(__util.__create("ScreenGui", {
		Name = __env.__random_name(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		AutoLocalize = false,
		DisplayOrder = __core.env.notify_display_order,
		ZIndexBehavior = __enum.ZIndexBehavior.Sibling,
	}) :: ScreenGui)
	__env.__promote_gui(screen, __core.env.notify_display_order)

	local layer = __util.__create("Frame", {
		Name = __env.__random_name(),
		AnchorPoint = __v2(0.5, 0.5),
		Position = __u2_scl(0.5, 0.5),
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		Parent = screen,
	}) :: Frame

	local scaler = __util.__create("UIScale", {
		Scale = 1,
		Parent = layer,
	}) :: UIScale

	__notify_gui = screen
	__notify_layer = layer
	__notify_scale = scaler

	__core.env.notify_gui = screen
	__notify.gui = screen
	__notify.layer = layer
	__notify.scale = scaler

	return screen, layer, scaler
end

local function __profile(): __notify_profile
	return __notify.profiles[__notify.position] or __notify.profiles["Right Bottom"]
end

local function __base_offset(profile: __notify_profile): number
	if profile.sign > 0 then
		local ok, inset_y = __pcall(__read_gui_inset_y)
		return __notify.edge + ((ok and __type(inset_y) == "number") and (inset_y :: number) or 0)
	end
	return __notify.edge
end

local function __restack(animate: boolean?): ()
	local profile: __notify_profile = __profile()
	local offset: number = __base_offset(profile)
	local anchor: Vector2 = __v2(profile.ax, profile.ay)

	for _, entry in __ipairs(__notify.active) do
		local card = entry.card
		if not entry.dismissing and card.Parent ~= nil then
			card.AnchorPoint = anchor
			local goal: UDim2 = __u2(profile.xs, profile.shown, profile.ys, profile.sign * offset)
			if animate == false then
				card.Position = goal
			else
				__util.__tween(card, { Position = goal }, 0.34)
			end
			offset = offset + (entry.height + __notify.gap)
		end
	end
end

local function __set_position(name: string): boolean
	if not __notify.profiles[name] then
		return false
	end
	__notify.position = name
	__restack(true)
	return true
end

local function __get_position(): string
	return __notify.position
end

local function __push(options: any, text: string?): __notify_entry
	__env.__ensure_plugin_cap(false)
	local screen, layer, scaler = __ensure_layer()
	if screen.Parent == nil then
		__env.__promote_gui(screen, __core.env.notify_display_order)
	end

	local opts: { [string]: any }
	if __type(options) == "string" then
		opts = { Title = options, Text = text }
	elseif __type(options) == "table" then
		opts = options
	else
		opts = {}
	end

	local raw_kind = __util.__pick(opts, "Type", "type", "Kind", "kind")
	local kind_key: string = __string_lower(__tostring(raw_kind or "info"))
	local kind: __notify_kind = __notify.kinds[kind_key] or __notify.kinds.info

	local raw_duration = __util.__pick(opts, "Duration", "duration")
	local duration: number = (__type(raw_duration) == "number") and (raw_duration :: number) or 4
	local profile: __notify_profile = __profile()

	local title_val = __util.__pick(opts, "Title", "title", "Header", "header")
	local title: string = (title_val ~= nil) and __tostring(title_val) or "Notification"

	local raw_body = __util.__pick(
		opts,
		"Text",
		"text",
		"Content",
		"content",
		"Description",
		"description",
		"Message",
		"message"
	)
	local body_text: string? = nil
	if raw_body ~= nil then
		local str_body: string = __tostring(raw_body)
		if str_body ~= "" then
			body_text = str_body
		end
	end

	local icon_name = __util.__pick(opts, "Icon", "icon")
	local rich_text: boolean = __util.__pick(opts, "RichText", "rich_text") == true

	local card = __util.__create("CanvasGroup", {
		Name = "Notification",
		AnchorPoint = __v2(profile.ax, profile.ay),
		Size = __u2_off(__notify.width, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		GroupTransparency = 1,
		BackgroundTransparency = 0.02,
		BorderSizePixel = 0,
		Parent = layer,
	}, {
		__util.__corner(10),
		__util.__stroke("border", 1, 0.3),
		__util.__padding(12, 12, 12, 12),
	}) :: CanvasGroup
	__theme.__bind(card, "BackgroundColor3", "surface")

	local badge = __util.__create("Frame", {
		Size = __u2_off(26, 26),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		Parent = card,
	}, {
		__util.__corner(8),
	}) :: Frame
	__theme.__bind(badge, "BackgroundColor3", kind.key)

	__util.__image({
		Image = icon_name or kind.glyph,
		Size = __u2_off(14, 14),
		Position = __u2_scl(0.5, 0.5),
		AnchorPoint = __v2(0.5, 0.5),
		ColorKey = kind.key,
		Parent = badge,
	})

	local body = __util.__create("Frame", {
		Position = __u2_off(36, 0),
		Size = __u2(1, -36, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = card,
	}, {
		__util.__list(3),
	}) :: Frame

	__util.__label({
		Text = title,
		TextSize = 13,
		Weight = __layout.weight.Bold,
		Size = __u2(1, 0, 0, 15),
		Parent = body,
	})

	if body_text ~= nil then
		__util.__label({
			Text = body_text,
			TextSize = 12,
			ColorKey = "sub_text",
			TextWrapped = true,
			RichText = rich_text,
			AutomaticSize = __enum.AutomaticSize.Y,
			Size = __u2(1, 0, 0, 0),
			Parent = body,
		})
	end

	local track_area = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 11),
		BackgroundTransparency = 1,
		LayoutOrder = 9,
		Parent = body,
	}) :: Frame

	local track = __util.__create("Frame", {
		AnchorPoint = __v2(0, 1),
		Position = __u2(0, 0, 1, 0),
		Size = __u2(1, 0, 0, 3),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		Parent = track_area,
	}, {
		__util.__corner(2),
	}) :: Frame
	__theme.__bind(track, "BackgroundColor3", "muted")

	local fill = __util.__create("Frame", {
		Size = __u2(1, 0, 1, 0),
		BorderSizePixel = 0,
		Parent = track,
	}, {
		__util.__corner(2),
	}) :: Frame
	__theme.__bind(fill, "BackgroundColor3", kind.key)

	local entry: any = {
		card = card,
		height = 64,
		dismissing = false,
		Card = card,
		Height = 64,
		Dismissing = false,
	}
	__table_insert(__notify.active, 1, entry)

	local function __measured_height(): number
		return card.AbsoluteSize.Y / __math_max(scaler.Scale, 0.01)
	end

	local resize_conn: RBXScriptConnection = card:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local height: number = __measured_height()
		if height > 1 and __math_abs(height - entry.height) > 0.5 then
			entry.height = height
			entry.Height = height
			if not entry.dismissing then
				__restack(true)
			end
		end
	end)
	entry.resize = resize_conn
	entry.Resize = resize_conn

	card.Position = __u2(profile.xs, profile.hidden, profile.ys, profile.sign * __base_offset(profile))
	__task_defer(function()
		if card.Parent == nil then
			return
		end
		local measured: number = __math_max(__measured_height(), 1)
		entry.height = measured
		entry.Height = measured
		__restack(true)
		__util.__tween(card, { GroupTransparency = 0 }, 0.3)
		__util.__tween(fill, { Size = __u2(0, 0, 1, 0) }, duration, __enum.EasingStyle.Linear)
	end)

	local function __dismiss(): ()
		if entry.dismissing or card.Parent == nil then
			return
		end
		entry.dismissing = true
		entry.Dismissing = true
		if entry.resize ~= nil then
			entry.resize:Disconnect()
			entry.resize = nil
			entry.Resize = nil
		end

		for index, active in __ipairs(__notify.active) do
			if active == entry then
				__table_remove(__notify.active, index)
				break
			end
		end
		__restack(true)

		local exit: __notify_profile = __profile()
		__util.__tween(card, {
			Position = __u2(exit.xs, exit.hidden, card.Position.Y.Scale, card.Position.Y.Offset),
		}, 0.28, __layout.ease :: any, __layout.ease_in :: any)
		__util.__tween(card, { GroupTransparency = 1 }, 0.24, __enum.EasingStyle.Quad, __layout.ease_in :: any)
		__task_delay(0.3, function()
			if __theme.__unbind ~= nil then
				__pcall(__theme.__unbind, card)
			end
			__pcall(__destroy_card, card)
		end)
	end

	entry.dismiss = __dismiss
	entry.Dismiss = __dismiss
	__task_delay(duration, __dismiss)
	return entry :: __notify_entry
end

__pcall(__ensure_layer)

__notify.__ensure_layer = __ensure_layer
__notify.__profile = __profile
__notify.__base_offset = __base_offset
__notify.__restack = __restack
__notify.__set_position = __set_position
__notify.__get_position = __get_position
__notify.__push = __push

__notify.profile = __profile
__notify.base_offset = __base_offset
__notify.restack = __restack
__notify.set_position = __set_position
__notify.get_position = __get_position
__notify.push = __push :: any

return __notify
end

__modules["core/binds"] = function(): any
local __state: __state_bundle = __require("core/state")
local __util: __util_module = __require("core/util")
local __theme: __theme_module = __require("core/theme")
local __config: __config_module = __require("core/config")
local __icons: __icons_module = __require("core/icons")
local __notify: __notify_module = __require("core/notify")


type __trigger_record = {
	key: EnumItem?,
	callback: () -> (),
	idx: number?,
}

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __binds: __binds_module = __core.binds

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __svc = __core.services
local __layout = __rt.layout
local __enum = __stdlib.enum

local __v2 = __ctor.v2
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl

local __pcall = __stdlib.pcall
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __math_clamp = __stdlib.math.clamp
local __table_insert = __stdlib.table.insert
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear
local __table_clone = __stdlib.table.clone
local __task_defer = __stdlib.task.defer
local __task_spawn = __stdlib.task.spawn

local __listeners: { () -> () } = __binds.listeners
local __by_keycode: { [EnumItem]: { __trigger_record } } = {}
local __active_key_count: number = 0
local __active_capture: ((input: InputObject) -> boolean)? = nil
local __dispatch_conn: RBXScriptConnection? = nil

local __changed_batch_depth: number = 0
local __changed_dirty: boolean = false
local __changed_deferred: boolean = false

local function __fire_changed(): ()
	for index = 1, #__listeners do
		local listener = __listeners[index]
		if listener ~= nil then
			__pcall(listener)
		end
	end
end

local function __changed(): ()
	if __changed_batch_depth > 0 then
		__changed_dirty = true
		return
	end
	__fire_changed()
end

local function __queue_changed(): ()
	if __changed_batch_depth > 0 then
		__changed_dirty = true
		return
	end
	if __changed_deferred then
		return
	end
	__changed_deferred = true
	__task_defer(function()
		__changed_deferred = false
		__fire_changed()
	end)
end

local function __set_batching(enabled: boolean): ()
	if enabled == true then
		__changed_batch_depth += 1
		return
	end
	if __changed_batch_depth > 0 then
		__changed_batch_depth -= 1
	end
	if __changed_batch_depth == 0 and __changed_dirty then
		__changed_dirty = false
		__fire_changed()
	end
end

local function __on_changed(listener: () -> ()): () -> ()
	__table_insert(__listeners, listener)
	local active: boolean = true
	return function()
		if not active then
			return
		end
		active = false
		for index = #__listeners, 1, -1 do
			if __listeners[index] == listener then
				__table_remove(__listeners, index)
				break
			end
		end
	end
end

local function __drop_dispatch_conn(): ()
	if __dispatch_conn ~= nil then
		local c = __dispatch_conn
		__dispatch_conn = nil
		if __util.__disconnect ~= nil then
			__util.__disconnect(c)
		else
			__pcall((c :: any).Disconnect, c)
		end
	end
end

local function __sync_dispatcher_alive(): ()
	if __dispatch_conn ~= nil and (__dispatch_conn :: any).Connected ~= true then
		__dispatch_conn = nil
		__table_clear(__by_keycode)
		__active_key_count = 0
		__active_capture = nil
	end
end

local function __maybe_disconnect_dispatcher(): ()
	if __active_key_count <= 0 and __active_capture == nil and __dispatch_conn ~= nil then
		__drop_dispatch_conn()
	end
end

local function __ensure_dispatcher(): ()
	__sync_dispatcher_alive()
	if __dispatch_conn ~= nil or __svc.user_input == nil then
		return
	end
	__dispatch_conn = __util.__connect(
		__svc.user_input.InputBegan,
		function(input: InputObject, processed: boolean)
			if __active_capture ~= nil then
				local cap = __active_capture
				if cap(input) == true then
					if __active_capture == cap then
						__active_capture = nil
					end
					__maybe_disconnect_dispatcher()
				end
				return
			end
			if processed or __binds.binding then
				return
			end
			local bucket = __by_keycode[input.KeyCode]
			if bucket == nil then
				return
			end
			local count: number = #bucket
			if count == 1 then
				local rec = bucket[1]
				if rec ~= nil then
					__task_spawn(rec.callback)
				end
				return
			end
			local snap = __table_clone(bucket)
			for idx = 1, #snap do
				local rec = snap[idx]
				if rec ~= nil then
					__task_spawn(rec.callback)
				end
			end
		end
	)
end

local function __detach_record(rec: __trigger_record): ()
	local old_key = rec.key
	local old_idx = rec.idx
	rec.key = nil
	rec.idx = nil
	if old_key == nil or old_idx == nil then
		return
	end
	local bucket = __by_keycode[old_key]
	if bucket == nil then
		return
	end
	local count: number = #bucket
	if old_idx >= 1 and old_idx <= count and bucket[old_idx] == rec then
		local last = bucket[count]
		bucket[count] = nil :: any
		if old_idx < count and last ~= nil then
			bucket[old_idx] = last
			last.idx = old_idx
		end
		if count == 1 then
			__by_keycode[old_key] = nil
		end
		if __active_key_count > 0 then
			__active_key_count -= 1
		end
	end
end

local function __attach_record(rec: __trigger_record, next_key: EnumItem?): ()
	if next_key == nil then
		return
	end
	local bucket = __by_keycode[next_key]
	if bucket == nil then
		bucket = {}
		__by_keycode[next_key] = bucket
	end
	local next_idx: number = #bucket + 1
	bucket[next_idx] = rec
	rec.key = next_key
	rec.idx = next_idx
	__active_key_count += 1
	__ensure_dispatcher()
end

local function __register_trigger(key: EnumItem?, callback: () -> ()): __trigger_record
	__sync_dispatcher_alive()
	local rec: __trigger_record = {
		key = nil,
		callback = callback,
		idx = nil,
	}
	if key ~= nil then
		__attach_record(rec, key)
	end
	return rec
end

local function __update_trigger(handle: any, next_key: EnumItem?): ()
	__sync_dispatcher_alive()
	if handle == nil then
		return
	end
	local rec: __trigger_record = handle :: __trigger_record
	if rec.key == next_key then
		if next_key ~= nil then
			__ensure_dispatcher()
		end
		return
	end
	__detach_record(rec)
	if next_key ~= nil then
		__attach_record(rec, next_key)
	else
		__maybe_disconnect_dispatcher()
	end
end

local function __unregister_trigger(handle: any): ()
	if handle == nil then
		return
	end
	__detach_record(handle :: __trigger_record)
	__maybe_disconnect_dispatcher()
end

local function __begin_capture(callback: (input: InputObject) -> boolean): ()
	__sync_dispatcher_alive()
	__active_capture = callback
	__ensure_dispatcher()
end

local function __cancel_capture(callback: ((input: InputObject) -> boolean)?): ()
	if callback == nil or __active_capture == callback then
		__active_capture = nil
		__maybe_disconnect_dispatcher()
	end
end

local function __reset(): ()
	__active_capture = nil
	__table_clear(__by_keycode)
	__active_key_count = 0
	__changed_batch_depth = 0
	__changed_dirty = false
	__changed_deferred = false
	__binds.binding = false
	__drop_dispatch_conn()
end

local function __attach_keybind(settings: { [string]: any }): __keybind_handle?
	local flag: string? = __util.__pick(settings, "Flag", "flag")
	if __core.env.mobile or not flag then
		return nil
	end

	local parent: Instance? = __util.__pick(settings, "Parent", "parent")
	local host: GuiObject? = __util.__pick(settings, "Host", "host")
	local anchor_opt: Vector2? = __util.__pick(settings, "AnchorPoint", "anchor_point")
	local position_opt: UDim2? = __util.__pick(settings, "Position", "position")
	local layout_order_opt: number? = __util.__pick(settings, "LayoutOrder", "layout_order")
	local label: string = __util.__pick(settings, "Label", "label") or "Bind"
	local max_width: number = __util.__pick(settings, "MaxWidth", "max_width") or 58
	local on_press: (() -> ())? = __util.__pick(settings, "OnPress", "on_press")

	local store: string = (flag :: string) .. "__key"
	local key: EnumItem? = __util.__to_key_code(__core.state.saved[store])
	local last_width: number = 0

	local function __chip_width_for(text_str: string): number
		return __math_clamp(#text_str * 6 + 14, 20, max_width)
	end

	local init_label: string = if key ~= nil then __util.__key_name(key :: any) else "-"
	last_width = __chip_width_for(init_label)

	local chip = __util.__create("TextButton", {
		Name = "Keybind",
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = (layout_order_opt ~= nil) and __v2(0, 0) or (anchor_opt or __v2(1, 0.5)),
		Position = position_opt or __u2(),
		LayoutOrder = layout_order_opt or 0,
		Size = __u2_off(last_width, __layout.chip_h),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = parent,
	}, {
		__util.__corner(5),
	}) :: TextButton
	__theme.__bind(chip, "BackgroundColor3", "surface_alt")

	local chip_stroke = __util.__create("UIStroke", {
		Thickness = 1,
		Transparency = 0.25,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
		Parent = chip,
	}) :: UIStroke

	local text: TextLabel = __util.__label({
		Text = init_label,
		TextSize = 10,
		Weight = __layout.weight.SemiBold,
		ColorKey = "muted",
		TextXAlignment = __enum.TextXAlignment.Center,
		TextTruncate = __enum.TextTruncate.AtEnd,
		Size = __u2_scl(1, 1),
		Parent = chip,
	})

	local entry: __bind_entry = {
		flag = flag :: string,
		label = label,
		key = key,
		Flag = flag :: string,
		Label = label,
		Key = key,
	}
	__table_insert(__zenthra.Binds, entry)

	local listening: boolean = false
	local disposed: boolean = false
	local trigger_handle: __trigger_record? = if on_press ~= nil then __register_trigger(key, on_press) else nil

	__theme.__bind_dynamic(text, "TextColor3", function(): Color3
		return (listening or key ~= nil) and __theme.__get("text") or __theme.__get("muted")
	end)
	__theme.__bind_dynamic(chip_stroke, "Color", function(): Color3
		return listening and __theme.__get("accent") or __theme.__get("border")
	end)

	local function __render(initial: boolean?): ()
		local next_text: string = listening and "?" or (key ~= nil and __util.__key_name(key :: any) or "-")
		if text.Text ~= next_text then
			text.Text = next_text
		end
		local next_w: number = __chip_width_for(next_text)
		if next_w ~= last_width then
			last_width = next_w
			chip.Size = __u2_off(next_w, __layout.chip_h)
		end
		local next_text_col: Color3 = (listening or key ~= nil) and __theme.__get("text") or __theme.__get("muted")
		if text.TextColor3 ~= next_text_col then
			text.TextColor3 = next_text_col
		end
		local next_stroke_col: Color3 = listening and __theme.__get("accent") or __theme.__get("border")
		local next_stroke_tr: number = listening and 0.3 or 0.25
		if initial == true then
			chip_stroke.Color = next_stroke_col
			chip_stroke.Transparency = next_stroke_tr
		else
			__util.__tween(chip_stroke, {
				Color = next_stroke_col,
				Transparency = next_stroke_tr,
			}, 0.18)
		end
		entry.key = key
		entry.Key = key
		if trigger_handle ~= nil then
			__update_trigger(trigger_handle, key)
		end
		if initial == true then
			if key ~= nil then
				__queue_changed()
			end
		else
			__changed()
		end
	end

	local function __sync_key(next_raw: any): ()
		key = if next_raw == nil then nil else __util.__to_key_code(next_raw)
		__render(false)
	end
	entry._sync = __sync_key
	__render(true)

	local active_cap_fn: ((input: InputObject) -> boolean)? = nil

	local function __begin_choose(): ()
		if disposed or __binds.binding then
			return
		end
		__binds.binding = true
		listening = true
		__render(false)

		local function __capture(input: InputObject): boolean
			if disposed then
				return true
			end
			if input.UserInputType ~= __enum.UserInputType.Keyboard then
				return false
			end
			if input.KeyCode == __enum.KeyCode.Unknown then
				return false
			end
			active_cap_fn = nil
			listening = false
			local clear: boolean = input.KeyCode == __enum.KeyCode.Backspace or input.KeyCode == __enum.KeyCode.Escape
			key = (not clear) and input.KeyCode or nil
			__config.__set_flag(store, key)
			__render(false)
			__task_defer(function()
				__binds.binding = false
			end)
			return true
		end
		active_cap_fn = __capture
		__begin_capture(__capture)
	end

	local chip_in_conn: RBXScriptConnection = __util.__connect(chip.InputBegan, function(input: InputObject)
		if
			input.UserInputType == __enum.UserInputType.MouseButton1
			or input.UserInputType == __enum.UserInputType.MouseButton2
		then
			__begin_choose()
		end
	end)

	local host_in_conn: RBXScriptConnection? = nil
	if host ~= nil then
		host_in_conn = __util.__connect(host.InputBegan, function(input: InputObject)
			if input.UserInputType == __enum.UserInputType.MouseButton2 then
				__begin_choose()
			end
		end)
	end

	local hover_enter, hover_leave = (__util.__hover :: any)(chip, function()
		__util.__tween(chip, { BackgroundTransparency = 0.1 }, 0.16)
	end, function()
		__util.__tween(chip, { BackgroundTransparency = 0.4 }, 0.2)
	end)

	local function __get_key(): EnumItem?
		return key
	end

	local function __disconnect_handle(): ()
		if disposed then
			return
		end
		disposed = true
		if listening then
			listening = false
			__cancel_capture(active_cap_fn)
			active_cap_fn = nil
			__binds.binding = false
		end
		if trigger_handle ~= nil then
			__unregister_trigger(trigger_handle)
			trigger_handle = nil
		end
		if __util.__disconnect ~= nil then
			__util.__disconnect(chip_in_conn)
			if host_in_conn ~= nil then
				__util.__disconnect(host_in_conn)
			end
			if hover_enter ~= nil then
				__util.__disconnect(hover_enter)
			end
			if hover_leave ~= nil then
				__util.__disconnect(hover_leave)
			end
		end
		if __theme.__unbind ~= nil then
			__theme.__unbind(chip)
		end
		local had_key: boolean = key ~= nil
		local list = __zenthra.Binds
		for idx = #list, 1, -1 do
			if list[idx] == entry then
				__table_remove(list, idx)
				break
			end
		end
		if had_key then
			__queue_changed()
		end
	end

	return {
		chip = chip,
		get = __get_key,
		disconnect = __disconnect_handle,
		Chip = chip,
		Get = __get_key,
		Disconnect = __disconnect_handle,
	}
end

local function __attach_bell(settings: { [string]: any }): any
	local flag: string = __util.__pick(settings, "Flag", "flag") or ""
	local parent: Instance? = __util.__pick(settings, "Parent", "parent")
	local anchor_opt: Vector2? = __util.__pick(settings, "AnchorPoint", "anchor_point")
	local position_opt: UDim2? = __util.__pick(settings, "Position", "position")
	local layout_order_opt: number? = __util.__pick(settings, "LayoutOrder", "layout_order")
	local size: number = __util.__pick(settings, "Size", "size") or 13

	local store: string = flag .. "__notify"
	local on: boolean = __core.state.saved[store] == true

	local bell = __util.__create("ImageButton", {
		Name = "Bell",
		Image = __icons.__resolve("bell"),
		ScaleType = __enum.ScaleType.Fit,
		AnchorPoint = (layout_order_opt ~= nil) and __v2(0, 0) or (anchor_opt or __v2(1, 0.5)),
		Position = position_opt or __u2(),
		LayoutOrder = layout_order_opt or 0,
		Size = __u2_off(size, size),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = parent,
	}) :: ImageButton

	if bell.Image == "" and __icons.pending ~= nil then
		__icons.pending[bell] = "bell"
	end

	__theme.__bind_dynamic(bell, "ImageColor3", function(): Color3
		return on and __theme.__get("accent") or __theme.__get("sub_text")
	end)
	bell.ImageTransparency = on and 0.05 or 0.5

	local function __sync_bell(next_on: boolean): ()
		on = next_on == true
		__util.__tween(bell, {
			ImageColor3 = on and __theme.__get("accent") or __theme.__get("sub_text"),
			ImageTransparency = on and 0.05 or 0.5,
		}, 0.26)
	end

	if flag ~= "" and __binds.bells ~= nil then
		__binds.bells[store] = __sync_bell
	end

	__util.__connect(bell.MouseButton1Click, function()
		on = not on
		if flag ~= "" then
			__config.__set_flag(store, on)
		end
		__sync_bell(on)
	end)

	local function __is_on(): boolean
		return on
	end

	local function __announce(title: string, state_value: any): ()
		if not on then
			return
		end
		local is_bool: boolean = __type(state_value) == "boolean"
		__notify.__push({
			Title = title,
			Text = is_bool and (state_value and "Enabled" or "Disabled") or __tostring(state_value),
			Type = (is_bool and state_value) and "success" or "info",
			Duration = 2.5,
		})
	end

	return {
		bell = bell,
		is_on = __is_on,
		is_enabled = __is_on,
		announce = __announce,
		Bell = bell,
		IsOn = __is_on,
		IsEnabled = __is_on,
		Announce = __announce,
	}
end

__binds.__changed = __changed
__binds.__queue_changed = __queue_changed
__binds.__set_batching = __set_batching
__binds.__on_changed = __on_changed
__binds.__attach_keybind = __attach_keybind
__binds.__attach_bell = __attach_bell
__binds.__register_trigger = __register_trigger
__binds.__update_trigger = __update_trigger
__binds.__unregister_trigger = __unregister_trigger
__binds.__begin_capture = __begin_capture
__binds.__cancel_capture = __cancel_capture
__binds.__reset = __reset

__binds.changed = __changed
__binds.set_batching = __set_batching
__binds.on_changed = __on_changed :: any
__binds.attach_keybind = __attach_keybind :: any
__binds.attach_bell = __attach_bell :: any
__binds.register_trigger = __register_trigger :: any
__binds.update_trigger = __update_trigger
__binds.unregister_trigger = __unregister_trigger
__binds.begin_capture = __begin_capture
__binds.cancel_capture = __cancel_capture
__binds.reset = __reset

return __binds
end

__modules["components/option_root"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __u2 = __rt.ctor.u2

local function __option_root(__parent: Instance, __height: number?, __order: number?): Frame
	local __util = __core.util
	local __row_height: number = __height or __core.layout.row
	local __frame: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __u2(1, 0, 0, __row_height),
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	})
	return __frame
end

__core.components.__option_root = __option_root
__core.components.option_root = __option_root

return __option_root
end

__modules["components/toggle"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("core/theme")
__require("core/config")
__require("core/binds")
__require("components/option_root")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __v2 = __ctor.v2

local __stdlib = __rt.stdlib
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __enum_truncate_end = __stdlib.enum.TextTruncate.AtEnd

local function __pill_corner(): UICorner
	return __core.util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	})
end

local function __toggle(__parent: Instance, __config: __toggle_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __binds = __core.binds
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Toggle"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __keybind_opt: any = __util.__pick(__cfg, "Keybind", "keybind")
	local __notify_opt: any = __util.__pick(__cfg, "Notify", "notify")
	local __callback: ((value: boolean) -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __state_val: boolean = __default_raw == true
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		__state_val = __core.state.saved[__flag :: string] == true
	end

	local __root: Frame = __core.components.__option_root(__parent, __core.layout.row, __order)

	local __button: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = __u2_scl(1, 1),
		Parent = __root,
	}, {
		__util.__flex_row(7),
	})

	local __title: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		TextTruncate = __enum_truncate_end,
		Size = __u2(0, 0, 1, 0),
		LayoutOrder = 1,
		Parent = __button,
	}, {
		__util.__grow(),
	})

	local __controller: __controller = {
		Type = "Toggle",
		type = "Toggle",
		Value = __state_val,
		value = __state_val,
		Root = __root,
		root = __root,
	}

	if __keybind_opt ~= false and __has_flag then
		__binds.__attach_keybind({
			parent = __button,
			host = __button,
			layout_order = 2,
			flag = __flag,
			label = __title_text,
			max_width = 54,
			on_press = function(): ()
				local __set_fn = __controller.Set
				if __set_fn ~= nil then
					__set_fn(__controller, not (__controller.Value == true))
				end
			end,
		})
	end

	local __bell: any = nil
	if __notify_opt == true and __has_flag then
		__bell = __binds.__attach_bell({
			parent = __button,
			layout_order = 3,
			flag = __flag,
		})
	end

	local __switch: Frame = __util.__create("Frame", {
		Size = __u2_off(30, 16),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		LayoutOrder = 4,
		Parent = __button,
	}, {
		__pill_corner(),
		__util.__stroke("border", 1, 0.2),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__switch, "BackgroundColor3", function(): Color3
			return if __controller.Value == true then __theme.__get("accent") else __theme.__get("surface_alt")
		end)
	else
		__util.__bind_theme(__switch, "BackgroundColor3", "surface_alt")
	end

	local __knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 0.5),
		Position = __u2(0, 3, 0.5, 0),
		Size = __u2_off(10, 10),
		BorderSizePixel = 0,
		Parent = __switch,
	}, {
		__pill_corner(),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__knob, "BackgroundColor3", function(): Color3
			return if __controller.Value == true then __theme.__get("background") else __theme.__get("muted")
		end)
	else
		__util.__bind_theme(__knob, "BackgroundColor3", "muted")
	end

	local function __set_value(
		__self: __controller,
		__raw_value: any,
		__skip_callback: boolean?,
		__instant: boolean?
	): ()
		local __val: boolean = __raw_value == true
		__self.Value = __val
		__self.value = __val
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __val)
		end

		local __switch_color: Color3 = if __val then __theme.__get("accent") else __theme.__get("surface_alt")
		local __switch_transp: number = if __val then 0.06 else 0.5
		local __knob_pos: UDim2 = if __val then __u2(1, -13, 0.5, 0) else __u2(0, 3, 0.5, 0)
		local __knob_color: Color3 = if __val then __theme.__get("background") else __theme.__get("muted")
		local __title_color: Color3 = if __val then __theme.__get("text") else __theme.__get("sub_text")

		if __instant == true then
			__switch.BackgroundColor3 = __switch_color
			__switch.BackgroundTransparency = __switch_transp
			__knob.Position = __knob_pos
			__knob.BackgroundColor3 = __knob_color
			__title.TextColor3 = __title_color
		else
			__util.__tween(__switch, {
				BackgroundColor3 = __switch_color,
				BackgroundTransparency = __switch_transp,
			}, 0.24)
			__util.__tween(__knob, {
				Position = __knob_pos,
				BackgroundColor3 = __knob_color,
			}, 0.3)
			__util.__tween(__title, {
				TextColor3 = __title_color,
			}, 0.24)
		end

		if not __skip_callback then
			if __callback ~= nil then
				__task_spawn(__callback, __val)
			end
			if __bell ~= nil then
				local __announce = __bell.announce or __bell.Announce
				if __announce ~= nil then
					__announce(__title_text, __val)
				end
			end
		end
	end

	local function __get_value(__self: __controller): boolean
		return __self.Value == true
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	__util.__connect(__button.MouseButton1Click, function(): ()
		__set_value(__controller, not (__controller.Value == true))
	end)

	__util.__hover(__button, function(): ()
		if not (__controller.Value == true) then
			__util.__tween(__title, { TextColor3 = __theme.__get("text") }, 0.16)
		end
	end, function(): ()
		if not (__controller.Value == true) then
			__util.__tween(__title, { TextColor3 = __theme.__get("sub_text") }, 0.2)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_value(__controller, __state_val, true, true)
	if __state_val and __callback ~= nil then
		__task_spawn(__callback, __state_val)
	end

	return __controller
end

__core.components.__toggle = __toggle
__core.components.toggle = __toggle

return __toggle
end

__modules["components/slider"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("core/theme")
__require("core/config")
__require("components/option_root")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __v2 = __ctor.v2
local __color_seq = __ctor.color_sequence
local __color_kp = __ctor.color_sequence_keypoint

local __stdlib = __rt.stdlib
local __math_clamp = __stdlib.math.clamp
local __math_floor = __stdlib.math.floor
local __math_huge = __stdlib.math.huge
local __math_min = __stdlib.math.min
local __string_match = __stdlib.string.match
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __tonumber = __stdlib.tonumber
local __enum_align_right = __stdlib.enum.TextXAlignment.Right
local __enum_input_mb1 = __stdlib.enum.UserInputType.MouseButton1
local __enum_input_move = __stdlib.enum.UserInputType.MouseMovement
local __enum_input_touch = __stdlib.enum.UserInputType.Touch

local function __infer_decimals(__step: number): number
	if __step % 1 == 0 then
		return 0
	end
	local __frac: string? = __string_match(__tostring(__step), "%.(%d+)")
	if __frac ~= nil then
		return __math_min(#__frac, 6)
	end
	return 2
end

local function __pill_corner(): UICorner
	return __core.util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	})
end

local function __slider(__parent: Instance, __config: __slider_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Slider"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __min_val: number = __util.__pick(__cfg, "Min", "min") or 0
	local __max_val: number = __util.__pick(__cfg, "Max", "max") or 100
	local __inc_num: number? = __tonumber(__util.__pick(__cfg, "Increment", "increment"))
	local __increment: number? = if __inc_num ~= nil and __inc_num > 0 and __inc_num < __math_huge and __inc_num == __inc_num
		then __inc_num
		else nil
	local __dec_raw: any = __util.__pick(__cfg, "Decimals", "decimals")
	local __decimals: number = if __dec_raw ~= nil
		then (__tonumber(__dec_raw) or 0)
		elseif __increment ~= nil then __infer_decimals(__increment)
		else 0
	local __suffix: string = __util.__pick(__cfg, "Suffix", "suffix") or ""
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __callback: ((value: number) -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local function __snap_value(__raw_num: number): number
		local __n: number = __raw_num
		if __increment ~= nil then
			local __steps: number = __math_floor((__n - __min_val) / __increment + 0.5)
			__n = __min_val + __steps * __increment
		end
		return __math_clamp(__util.__round(__n, __decimals), __min_val, __max_val)
	end

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __value: number = if __type(__default_raw) == "number" then (__default_raw :: number) else __min_val
	if __has_flag and __type(__core.state.saved[__flag :: string]) == "number" then
		__value = __core.state.saved[__flag :: string] :: number
	end
	__value = __snap_value(__value)

	local __root: Frame = __core.components.__option_root(__parent, __core.env.mobile and 38 or 32, __order)

	local __title: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		Size = __u2(1, -60, 0, 14),
		Parent = __root,
	})

	local __readout: TextLabel = __util.__label({
		Text = __tostring(__value) .. __suffix,
		TextSize = 11,
		ColorKey = "text",
		TextXAlignment = __enum_align_right,
		AnchorPoint = __v2(1, 0),
		Position = __u2(1, 0, 0, 0),
		Size = __u2_off(60, 14),
		Parent = __root,
	})

	local __track: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 1),
		Position = __u2(0, 0, 1, -2),
		Size = __u2(1, 0, 0, 5),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__pill_corner(),
		__util.__stroke("border_soft", 1, 0.3),
	})
	__util.__bind_theme(__track, "BackgroundColor3", "surface_alt")

	local __fill: Frame = __util.__create("Frame", {
		Size = __u2_scl(0, 1),
		BorderSizePixel = 0,
		Parent = __track,
	}, {
		__pill_corner(),
		__util.__gradient(function(): ColorSequence
			return __color_seq.new({
				__color_kp.new(0, __theme.__get("accent_dim")),
				__color_kp.new(0.55, __theme.__get("accent_soft")),
				__color_kp.new(1, __theme.__get("accent")),
			})
		end),
	})
	__util.__bind_theme(__fill, "BackgroundColor3", "accent")

	local __knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0.5, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(9, 9),
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = __fill,
	}, {
		__pill_corner(),
	})
	__util.__bind_theme(__knob, "BackgroundColor3", "accent_soft")

	local __hit: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		AnchorPoint = __v2(0, 1),
		Position = __u2(0, 0, 1, 0),
		Size = __u2(1, 0, 0, __core.env.mobile and 26 or 16),
		Parent = __root,
	})

	local __controller: __controller = {
		Type = "Slider",
		type = "Slider",
		Value = __value,
		value = __value,
		Root = __root,
		root = __root,
	}

	local function __set_value(
		__self: __controller,
		__new_raw: any,
		__skip_callback: boolean?,
		__instant: boolean?
	): ()
		local __parsed: number = __tonumber(__new_raw) or __min_val
		local __clamped: number = __snap_value(__parsed)
		__self.Value = __clamped
		__self.value = __clamped
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __clamped)
		end

		local __alpha: number = if __max_val > __min_val then (__clamped - __min_val) / (__max_val - __min_val) else 0
		__readout.Text = __tostring(__clamped) .. __suffix
		if __instant == true then
			__fill.Size = __u2_scl(__alpha, 1)
		else
			__util.__tween(__fill, { Size = __u2_scl(__alpha, 1) }, 0.16)
		end

		if not __skip_callback and __callback ~= nil then
			__task_spawn(__callback, __clamped)
		end
	end

	local function __get_value(__self: __controller): number
		return __self.Value :: number
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	local __dragging: boolean = false

	local function __apply_pos(__pos: Vector3): ()
		local __width: number = __track.AbsoluteSize.X
		if __width < 1 then
			return
		end
		local __alpha: number = __math_clamp((__pos.X - __track.AbsolutePosition.X) / __width, 0, 1)
		local __next_val: number = __snap_value(__min_val + (__max_val - __min_val) * __alpha)
		if __next_val == __controller.Value then
			return
		end
		__set_value(__controller, __next_val, false, true)
	end

	local function __finish_drag(): ()
		__dragging = false
		__util.__tween(__knob, { Size = __u2_off(9, 9) }, 0.24)
		__cfg_mod.__queue()
	end

	__util.__connect(__hit.InputBegan, function(__input: InputObject): ()
		local __kind = __input.UserInputType
		if __kind ~= __enum_input_mb1 and __kind ~= __enum_input_touch then
			return
		end
		__dragging = true
		__util.__tween(__knob, { Size = __u2_off(12, 12) }, 0.18)
		if __util.__begin_drag ~= nil then
			__util.__begin_drag(__apply_pos, __finish_drag)
		else
			__core.window.block_drag = true
			local __move_c: RBXScriptConnection? = nil
			local __end_c: RBXScriptConnection? = nil
			__move_c = __util.__connect(__core.services.user_input.InputChanged, function(__ev: InputObject): ()
				if not __dragging then
					return
				end
				local __k = __ev.UserInputType
				if __k == __enum_input_move or __k == __enum_input_touch then
					__apply_pos(__ev.Position)
				end
			end)
			__end_c = __util.__connect(__core.services.user_input.InputEnded, function(__ev: InputObject): ()
				if not __dragging then
					return
				end
				local __k = __ev.UserInputType
				if __k ~= __enum_input_mb1 and __k ~= __enum_input_touch then
					return
				end
				if __move_c ~= nil then
					__move_c:Disconnect()
					__move_c = nil
				end
				if __end_c ~= nil then
					__end_c:Disconnect()
					__end_c = nil
				end
				__core.window.block_drag = false
				__finish_drag()
			end)
		end
		__apply_pos(__input.Position)
	end)

	__util.__hover(__hit, function(): ()
		__util.__tween(__title, { TextColor3 = __theme.__get("text") }, 0.16)
	end, function(): ()
		if not __dragging then
			__util.__tween(__title, { TextColor3 = __theme.__get("sub_text") }, 0.2)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_value(__controller, __value, true, true)
	if __callback ~= nil then
		__task_spawn(__callback, __value)
	end

	return __controller
end

__core.components.__slider = __slider
__core.components.slider = __slider

return __slider
end

__modules["components/dropdown"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/env")
__require("core/util")
__require("core/theme")
__require("core/config")
__require("core/binds")


type __dropdown_row = {
	frame: TextButton,
	text: TextLabel,
	tick: ImageLabel,
	picked: boolean,
}

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __enum = __stdlib.enum

local function __normalize_multi(
	__raw: any,
	__prev_order: { string }?,
	__options: { string }?
): ({ [string]: boolean }, { string })
	local __set: { [string]: boolean } = {}
	local __order: { string } = {}
	local __raw_type: string = __stdlib.type(__raw)
	if __raw_type == "string" then
		if __raw ~= "" then
			__set[__raw] = true
			__order[1] = __raw
		end
	elseif __raw_type == "table" then
		local __tbl: { [any]: any } = __raw
		if #__tbl > 0 then
			for _, __item in __stdlib.ipairs(__tbl) do
				if __item ~= nil and not __set[__item] then
					__set[__item] = true
					__stdlib.table.insert(__order, __item)
				end
			end
		else
			if __prev_order ~= nil then
				for _, __existing in __stdlib.ipairs(__prev_order) do
					if __tbl[__existing] and not __set[__existing] then
						__set[__existing] = true
						__stdlib.table.insert(__order, __existing)
					end
				end
			end
			if __options ~= nil then
				for _, __opt in __stdlib.ipairs(__options) do
					if __tbl[__opt] and not __set[__opt] then
						__set[__opt] = true
						__stdlib.table.insert(__order, __opt)
					end
				end
			end
			for __item, __on in __stdlib.pairs(__tbl) do
				if __on and not __set[__item] then
					__set[__item] = true
					__stdlib.table.insert(__order, __item)
				end
			end
		end
	end
	return __set, __order
end

local function __ensure_cap(): ()
	local __fn = __core.env.__ensure_plugin_cap
	if __fn ~= nil then
		__fn(false)
	end
end

local function __disconnect_list(__conns: { RBXScriptConnection }): ()
	if #__conns == 0 then
		return
	end
	local __disc = __core.util.__disconnect
	if __disc ~= nil then
		for __idx = 1, #__conns do
			__disc(__conns[__idx])
		end
		__stdlib.table.clear(__conns)
		return
	end
	local __drop: { [RBXScriptConnection]: boolean } = {}
	for _, __conn in __stdlib.ipairs(__conns) do
		__drop[__conn] = true
		__stdlib.pcall(__conn.Disconnect, __conn)
	end
	__stdlib.table.clear(__conns)
	local __all_conns: { RBXScriptConnection } = __core.state.connections
	for __idx = #__all_conns, 1, -1 do
		if __drop[__all_conns[__idx]] then
			__stdlib.table.remove(__all_conns, __idx)
		end
	end
end

local function __dropdown(__parent: Instance, __config: __dropdown_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __binds = __core.binds
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Dropdown"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __multi: boolean = __util.__pick(__cfg, "Multi", "multi") == true
	local __options: { string } = __util.__pick(__cfg, "Options", "options", "Values", "values") or {}
	local __max_visible_raw: any = __util.__pick(
		__cfg,
		"MaxVisible",
		"max_visible",
		"Maximum_options",
		"maximum_options",
		"MaximumOptions"
	)
	local __max_visible: number = __stdlib.tonumber(__max_visible_raw) or 6
	local __has_search: boolean = __util.__pick(__cfg, "Search", "search") == true
	local __search_ph_raw: any = __util.__pick(__cfg, "SearchPlaceholder", "search_placeholder")
	local __search_placeholder: string = if __stdlib.type(__search_ph_raw) == "string" and __search_ph_raw ~= ""
		then __search_ph_raw
		else "Search..."
	local __lazy: boolean = __util.__pick(__cfg, "Lazy", "lazy") == true
	local __max_render_num: number? = __stdlib.tonumber(__util.__pick(__cfg, "MaxRender", "max_render"))
	local __max_render: number? = if __max_render_num ~= nil and __max_render_num > 0
		then __max_render_num
		else nil
	local __on_open_raw: any = __util.__pick(__cfg, "OnOpen", "on_open")
	local __on_open: (() -> ())? = if __stdlib.type(__on_open_raw) == "function" then __on_open_raw else nil
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __keybind_opt: any = __util.__pick(__cfg, "Keybind", "keybind")
	local __notify_opt: any = __util.__pick(__cfg, "Notify", "notify")
	local __callback: ((value: any) -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __on_resize: (() -> ())? = __util.__pick(__cfg, "OnResize", "on_resize")

	local __has_flag: boolean = __stdlib.type(__flag) == "string" and __flag ~= ""
	local __selection: any
	local __selection_order: { string } = {}
	if __multi then
		__selection, __selection_order = __normalize_multi(__default_raw, nil, __options)
	else
		__selection = __default_raw
	end
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		local __saved_val: any = __core.state.saved[__flag :: string]
		if __multi then
			__selection, __selection_order = __normalize_multi(__saved_val, nil, __options)
		else
			__selection = __saved_val
		end
	end

	local __root: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __ctor.u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	}, {
		__util.__list(5),
	})

	local __title_row: Frame = __util.__create("Frame", {
		Size = __ctor.u2(1, 0, 0, 14),
		BackgroundTransparency = 1,
		Parent = __root,
	}, {
		__util.__flex_row(6),
	})

	__util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		TextTruncate = __enum.TextTruncate.AtEnd,
		Size = __ctor.u2(0, 0, 1, 0),
		LayoutOrder = 1,
		Parent = __title_row,
	}, {
		__util.__grow(),
	})

	local __bell: any = nil
	if __notify_opt == true and __has_flag then
		__bell = __binds.__attach_bell({
			parent = __title_row,
			layout_order = 2,
			flag = __flag,
		})
	end

	local __box: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __ctor.u2(1, 0, 0, __core.layout.field_h),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(0, 0, 10, 10),
	})
	__util.__bind_theme(__box, "BackgroundColor3", "surface_alt")
	local __box_stroke: UIStroke? = __box:FindFirstChildOfClass("UIStroke")

	local __display: TextLabel = __util.__label({
		Text = "None",
		TextSize = 12,
		ColorKey = "text",
		TextTruncate = __enum.TextTruncate.AtEnd,
		Size = __ctor.u2(1, -18, 1, 0),
		Parent = __box,
	})

	local __arrow: ImageLabel = __util.__image({
		Image = "chevronDown",
		Size = __ctor.u2_off(12, 12),
		AnchorPoint = __ctor.v2(1, 0.5),
		Position = __ctor.u2(1, 0, 0.5, 0),
		ColorKey = "muted",
		Parent = __box,
	})

	local __drawer: Frame = __util.__create("Frame", {
		Size = __ctor.u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		Parent = __root,
	})

	local __search_box: TextBox? = nil
	if __has_search then
		local __search_wrap: Frame = __util.__create("Frame", {
			Size = __ctor.u2(1, 0, 0, 24),
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			Parent = __drawer,
		}, {
			__util.__corner(6),
			__util.__stroke("border", 1, 0.3),
		})
		__util.__bind_theme(__search_wrap, "BackgroundColor3", "surface_alt")

		__util.__image({
			Image = "search",
			Size = __ctor.u2_off(11, 11),
			AnchorPoint = __ctor.v2(0, 0.5),
			Position = __ctor.u2(0, 8, 0.5, 0),
			ImageTransparency = 0.2,
			ColorKey = "muted",
			Parent = __search_wrap,
		})

		local __sb: TextBox = __util.__create("TextBox", {
			Text = "",
			PlaceholderText = __search_placeholder,
			ClearTextOnFocus = false,
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			TextWrapped = false,
			TextTruncate = __enum.TextTruncate.AtEnd,
			FontFace = __util.__font(__core.layout.weight.Medium),
			TextSize = 11,
			TextXAlignment = __enum.TextXAlignment.Left,
			Position = __ctor.u2(0, 24, 0, 0),
			Size = __ctor.u2(1, -30, 1, 0),
			Parent = __search_wrap,
		})
		__util.__bind_theme(__sb, "TextColor3", "text")
		__util.__bind_theme(__sb, "PlaceholderColor3", "muted")
		__search_box = __sb
	end

	local __scroller: ScrollingFrame = __util.__create("ScrollingFrame", {
		Position = __ctor.u2_off(0, if __has_search then 28 else 0),
		Size = __ctor.u2(1, 0, 1, if __has_search then -28 else 0),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0.4,
		AutomaticCanvasSize = __enum.AutomaticSize.Y,
		CanvasSize = __ctor.u2(),
		ScrollingDirection = __enum.ScrollingDirection.Y,
		Parent = __drawer,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(4, 4, 4, 4),
		__util.__list(2),
	})
	__util.__bind_theme(__scroller, "BackgroundColor3", "surface_alt")
	__util.__bind_theme(__scroller, "ScrollBarImageColor3", "muted")

	local __rows: { [any]: __dropdown_row } = {}
	local __row_conns: { RBXScriptConnection } = {}
	local __row_keybinds: { any } = {}
	local __option_set: { [any]: boolean } = {}
	local __search_query: string = ""
	local __open: boolean = false
	local __open_token: number = 0
	local __rows_dirty: boolean = true
	local __rendered_count: number = 0

	local __controller: __controller = {
		Type = "Dropdown",
		type = "Dropdown",
		Value = __selection,
		value = __selection,
		Options = __options,
		options = __options,
		Root = __root,
		root = __root,
	}

	local function __is_picked(__item: any): boolean
		if __multi then
			local __map: any = __controller.Value
			return __stdlib.type(__map) == "table" and __map[__item] == true
		end
		return __controller.Value == __item
	end

	local function __visible_count(): number
		if __max_render ~= nil then
			return __rendered_count
		end
		if not __has_search or __search_query == "" then
			return #(__controller.Options or {})
		end
		local __count: number = 0
		for _, __row in __stdlib.pairs(__rows) do
			if __row.frame.Visible then
				__count += 1
			end
		end
		return __count
	end

	local function __update_display_text(): ()
		local __opts: { string } = __controller.Options or {}
		if __multi then
			local __picked: { string } = {}
			local __map: any = __controller.Value
			if #__selection_order > 0 then
				for _, __item in __stdlib.ipairs(__selection_order) do
					if __stdlib.type(__map) == "table" and __map[__item] then
						__stdlib.table.insert(__picked, __stdlib.tostring(__item))
					end
				end
			else
				for _, __item in __stdlib.ipairs(__opts) do
					if __stdlib.type(__map) == "table" and __map[__item] then
						__stdlib.table.insert(__picked, __stdlib.tostring(__item))
					end
				end
			end
			__display.Text = if #__picked > 0 then __stdlib.table.concat(__picked, ", ") else "None"
			__display.TextColor3 = if #__picked > 0 then __theme.__get("text") else __theme.__get("muted")
		else
			__display.Text = if __controller.Value ~= nil then __stdlib.tostring(__controller.Value) else "None"
			__display.TextColor3 = if __controller.Value ~= nil then __theme.__get("text") else __theme.__get("muted")
		end
	end

	local function __refresh_display(__animate: boolean?): ()
		__ensure_cap()
		__update_display_text()

		local __text_col: Color3 = __theme.__get("text")
		local __sub_col: Color3 = __theme.__get("sub_text")
		local __accent_col: Color3 = __theme.__get("accent")
		local __use_tween: boolean = (__animate ~= false) and __open
		local __bind_each: boolean = __max_render == nil
		for __item, __row in __stdlib.pairs(__rows) do
			local __picked: boolean = __is_picked(__item)
			if not __bind_each then
				if __row.frame.BackgroundColor3 ~= __accent_col then
					__row.frame.BackgroundColor3 = __accent_col
				end
				if __row.tick.ImageColor3 ~= __accent_col then
					__row.tick.ImageColor3 = __accent_col
				end
			end
			if __row.picked ~= __picked then
				__row.picked = __picked
				local __t_col: Color3 = if __picked then __text_col else __sub_col
				local __bg_tr: number = if __picked then 0.86 else 1
				local __tk_tr: number = if __picked then 0 else 1
				if __use_tween and __row.frame.Visible then
					__util.__tween(__row.text, { TextColor3 = __t_col }, 0.16)
					__util.__tween(__row.frame, { BackgroundTransparency = __bg_tr }, 0.16)
					__util.__tween(__row.tick, { ImageTransparency = __tk_tr }, 0.16)
				else
					__row.text.TextColor3 = __t_col
					__row.frame.BackgroundTransparency = __bg_tr
					__row.tick.ImageTransparency = __tk_tr
				end
			end
		end
	end

	local function __drawer_height(): number
		local __count: number = __stdlib.math.min(__visible_count(), __max_visible)
		local __list_h: number = if __count == 0
			then 30
			else (__count * __core.layout.option_h + (__count - 1) * 2 + 8)
		return __list_h + (if __has_search then 28 else 0)
	end

	local function __clear_rows(): ()
		__disconnect_list(__row_conns)
		for __idx = 1, #__row_keybinds do
			local __kb = __row_keybinds[__idx]
			if __kb ~= nil then
				local __disc_kb = __kb.disconnect or __kb.Disconnect
				if __stdlib.type(__disc_kb) == "function" then
					__stdlib.pcall(__disc_kb)
				end
			end
		end
		__stdlib.table.clear(__row_keybinds)
		local __unbind = __theme.__unbind
		for _, __row in __stdlib.pairs(__rows) do
			if __row ~= nil and __row.frame ~= nil then
				if __unbind ~= nil then
					__stdlib.pcall(__unbind, __row.frame)
				end
				__stdlib.pcall(__row.frame.Destroy, __row.frame)
			end
		end
		__stdlib.table.clear(__rows)
		__rendered_count = 0
	end

	local __choose: (__item: any) -> ()

	local function __build_rows(): ()
		__ensure_cap()
		__clear_rows()
		local __opts: { string } = __controller.Options or {}
		local __q: string = if __has_search then __stdlib.string.lower(__search_query) else ""
		local __limit: number = __max_render or __stdlib.math.huge
		local __built: number = 0
		local __text_col: Color3 = __theme.__get("text")
		local __sub_col: Color3 = __theme.__get("sub_text")
		local __accent_col: Color3 = __theme.__get("accent")
		local __bind_each: boolean = __max_render == nil

		for _, __item in __stdlib.ipairs(__opts) do
			local __item_str: string = __stdlib.tostring(__item)
			local __matched: boolean = __q == ""
				or __stdlib.string.find(__stdlib.string.lower(__item_str), __q, 1, true) ~= nil
			if __matched or __max_render == nil then
				if __built >= __limit then
					break
				end
				__built += 1
				local __picked: boolean = __is_picked(__item)
				local __row_btn: TextButton = __util.__create("TextButton", {
					Text = "",
					AutoButtonColor = false,
					Size = __ctor.u2(1, 0, 0, __core.layout.option_h),
					BackgroundColor3 = __accent_col,
					BackgroundTransparency = if __picked then 0.86 else 1,
					BorderSizePixel = 0,
					Visible = __matched,
					LayoutOrder = __built,
					Parent = __scroller,
				}, {
					__util.__corner(5),
					__util.__padding(0, 0, 8, 8),
					__util.__flex_row(6),
				})
				if __bind_each then
					__util.__bind_theme(__row_btn, "BackgroundColor3", "accent")
				end

				local __text: TextLabel
				if __bind_each then
					__text = __util.__label({
						Text = __item_str,
						TextSize = 11.5,
						ColorKey = "sub_text",
						TextTruncate = __enum.TextTruncate.AtEnd,
						Size = __ctor.u2(0, 0, 1, 0),
						LayoutOrder = 1,
						Parent = __row_btn,
					}, {
						__util.__grow(),
					})
					if __picked then
						__text.TextColor3 = __text_col
					end
				else
					__text = __util.__create("TextLabel", {
						Text = __item_str,
						TextSize = 11.5,
						FontFace = __util.__font(__core.layout.weight.Medium),
						TextXAlignment = __enum.TextXAlignment.Left,
						AutoLocalize = false,
						BackgroundTransparency = 1,
						TextColor3 = if __picked then __text_col else __sub_col,
						TextTruncate = __enum.TextTruncate.AtEnd,
						Size = __ctor.u2(0, 0, 1, 0),
						LayoutOrder = 1,
						Parent = __row_btn,
					}, {
						__util.__grow(),
					})
				end

				if __keybind_opt == true and __has_flag then
					local __kb_handle = __binds.__attach_keybind({
						parent = __row_btn,
						host = __row_btn,
						layout_order = 2,
						flag = (__flag :: string) .. "__" .. __item_str,
						label = __title_text .. ": " .. __item_str,
						max_width = 50,
						on_press = function(): ()
							__choose(__item)
						end,
					})
					if __kb_handle ~= nil then
						__row_keybinds[#__row_keybinds + 1] = __kb_handle
					end
				end

				local __check_icon: ImageLabel = __util.__image({
					Image = "check",
					Size = __ctor.u2_off(11, 11),
					ImageTransparency = if __picked then 0 else 1,
					ColorKey = if __bind_each then "accent" else nil,
					LayoutOrder = 3,
					Parent = __row_btn,
				})
				if not __bind_each then
					__check_icon.ImageColor3 = __accent_col
				end

				__rows[__item] = {
					frame = __row_btn,
					text = __text,
					tick = __check_icon,
					picked = __picked,
				}

				__stdlib.table.insert(__row_conns, __util.__connect(__row_btn.MouseButton1Click, function(): ()
					__choose(__item)
				end))
				__stdlib.table.insert(__row_conns, __util.__connect(__row_btn.MouseEnter, function(): ()
					if __core.window.dragging or __core.window.block_drag then
						return
					end
					if not __is_picked(__item) then
						__util.__tween(__row_btn, { BackgroundTransparency = 0.93 }, 0.14)
					end
				end))
				__stdlib.table.insert(__row_conns, __util.__connect(__row_btn.MouseLeave, function(): ()
					if __core.window.dragging then
						return
					end
					if not __is_picked(__item) then
						__util.__tween(__row_btn, { BackgroundTransparency = 1 }, 0.18)
					end
				end))
			end
		end

		__rendered_count = __built
		__rows_dirty = false
	end

	local function __apply_search_filter(): ()
		if not __has_search then
			return
		end
		if __max_render ~= nil then
			if __open then
				__build_rows()
				__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.18)
				if __on_resize ~= nil then
					__stdlib.pcall(__on_resize)
				end
			else
				__rows_dirty = true
			end
			return
		end

		local __q: string = __stdlib.string.lower(__search_query)
		for __item, __row in __stdlib.pairs(__rows) do
			local __item_l: string = __stdlib.string.lower(__stdlib.tostring(__item))
			__row.frame.Visible = (__q == "" or __stdlib.string.find(__item_l, __q, 1, true) ~= nil)
		end
		if __open then
			__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.16)
			if __on_resize ~= nil then
				__stdlib.pcall(__on_resize)
			end
		end
	end

	if __search_box ~= nil then
		local __sb_ref: TextBox = __search_box
		__util.__connect(__sb_ref:GetPropertyChangedSignal("Text"), function(): ()
			__search_query = __sb_ref.Text or ""
			__apply_search_filter()
		end)
	end

	local function __set_open(__next_open: boolean): ()
		__ensure_cap()
		__open = __next_open == true
		__open_token += 1
		local __tok: number = __open_token
		local __resized_sync: boolean = false
		if __open then
			if __on_open ~= nil then
				__stdlib.pcall(__on_open)
			end
			if __rows_dirty or (__lazy and __rendered_count == 0 and #(__controller.Options or {}) > 0) then
				__build_rows()
			end
			__drawer.Visible = true
			__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.28)
		else
			if __has_search and __search_box ~= nil and __search_box.Text ~= "" then
				__search_query = ""
				__search_box.Text = ""
				if __max_render ~= nil then
					__rows_dirty = true
				else
					for _, __row in __stdlib.pairs(__rows) do
						__row.frame.Visible = true
					end
				end
			end
			local __tw: any = __util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, 0) }, 0.28)
			local __closed_done: boolean = false
			local function __finalize_close(): ()
				if __closed_done or __open_token ~= __tok or __open then
					return
				end
				__closed_done = true
				__drawer.Visible = false
				if __on_resize ~= nil then
					__stdlib.pcall(__on_resize)
				end
			end
			if __tw == nil then
				__resized_sync = true
				__finalize_close()
			elseif __tw.Completed ~= nil then
				local __ps: any = __tw.PlaybackState
				if __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				else
					local __once_fn: any = __tw.Completed.Once
					if __stdlib.type(__once_fn) == "function" then
						__once_fn(__tw.Completed, __finalize_close)
					else
						local __conn_fn: any = __tw.Completed.Connect
						if __stdlib.type(__conn_fn) == "function" then
							local __c: any = nil
							__c = __conn_fn(__tw.Completed, function()
								if __c ~= nil then
									__stdlib.pcall(__c.Disconnect, __c)
									__c = nil
								end
								__finalize_close()
							end)
						end
					end
					local __task_delay = __stdlib.task.delay
					if __task_delay ~= nil then
						__task_delay(0.32, __finalize_close)
					end
				end
			else
				local __ps: any = __tw.PlaybackState
				if __ps == nil or __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				else
					local __task_delay = __stdlib.task.delay
					if __task_delay ~= nil then
						__task_delay(0.32, __finalize_close)
					else
						__resized_sync = true
						__finalize_close()
					end
				end
			end
		end
		__util.__tween(__arrow, { Rotation = if __open then 180 else 0 }, 0.28)
		if __box_stroke ~= nil then
			__util.__tween(__box_stroke, {
				Color = if __open then __theme.__get("accent") else __theme.__get("border"),
				Transparency = if __open then 0.4 else 0.25,
			}, 0.22)
		end
		if not __resized_sync and __on_resize ~= nil then
			__stdlib.pcall(__on_resize)
		end
	end

	local __set_value: (__self: __controller, __value: any, __skip_callback: boolean?, __instant: boolean?) -> ()

	__choose = function(__item: any): ()
		if __multi then
			local __current = __controller.Value
			local __next_set: { [string]: boolean } = if __stdlib.type(__current) == "table"
				then __stdlib.table.clone(__current)
				else {}
			if __next_set[__item] then
				__next_set[__item] = nil
				for __idx, __existing in __stdlib.ipairs(__selection_order) do
					if __existing == __item then
						__stdlib.table.remove(__selection_order, __idx)
						break
					end
				end
				__set_value(__controller, __next_set)
			else
				local __ordered: { string } = {}
				local __seen: { [string]: boolean } = {}
				for _, __existing in __stdlib.ipairs(__selection_order) do
					if __next_set[__existing] and not __seen[__existing] then
						__seen[__existing] = true
						__stdlib.table.insert(__ordered, __existing)
					end
				end
				for __existing, __on in __stdlib.pairs(__next_set) do
					if __on and not __seen[__existing] then
						__seen[__existing] = true
						__stdlib.table.insert(__ordered, __existing)
					end
				end
				if not __seen[__item] then
					__stdlib.table.insert(__ordered, __item)
				end
				__set_value(__controller, __ordered)
			end
		else
			__set_value(__controller, __item)
			__set_open(false)
		end
	end

	__set_value = function(
		__self: __controller,
		__value: any,
		__skip_callback: boolean?,
		__instant: boolean?
	): ()
		__ensure_cap()
		local __resolved: any
		if __multi then
			local __next_map, __next_order = __normalize_multi(__value, __selection_order, __self.Options)
			__selection_order = __next_order
			__resolved = __next_map
		else
			__resolved = __value
		end
		__self.Value = __resolved
		__self.value = __resolved
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __resolved)
		end
		__refresh_display((not __skip_callback) and (__instant ~= true))
		if not __skip_callback then
			if __callback ~= nil then
				__stdlib.task.spawn(__callback, __resolved)
			end
			if __bell ~= nil then
				local __announce = __bell.announce or __bell.Announce
				if __announce ~= nil then
					__announce(__title_text, __display.Text)
				end
			end
		end
	end

	local function __get_value(__self: __controller): any
		return __self.Value
	end

	local function __is_open(_self: __controller): boolean
		return __open
	end

	local function __get_order(__self: __controller): { any }
		if not __multi then
			if __self.Value ~= nil then
				return { __self.Value }
			end
			return {}
		end
		local __ordered: { any } = {}
		local __map: any = __self.Value
		if __stdlib.type(__map) == "table" then
			for _, __item in __stdlib.ipairs(__selection_order) do
				if __map[__item] then
					__stdlib.table.insert(__ordered, __item)
				end
			end
		end
		return __ordered
	end

	local function __set_options(__self: __controller, __new_options: { string }): ()
		__ensure_cap()
		local __opts: { string } = __new_options or {}
		__self.Options = __opts
		__self.options = __opts

		__stdlib.table.clear(__option_set)
		for _, __item in __stdlib.ipairs(__opts) do
			__option_set[__item] = true
		end

		if __multi then
			local __filtered: { [string]: boolean } = {}
			local __next_order: { string } = {}
			local __map: any = __self.Value
			if __stdlib.type(__map) == "table" then
				for _, __existing in __stdlib.ipairs(__selection_order) do
					if __map[__existing] and __option_set[__existing] and not __filtered[__existing] then
						__filtered[__existing] = true
						__stdlib.table.insert(__next_order, __existing)
					end
				end
				for __item, __on in __stdlib.pairs(__map) do
					if __on and __option_set[__item] and not __filtered[__item] then
						__filtered[__item] = true
						__stdlib.table.insert(__next_order, __item)
					end
				end
			end
			__selection_order = __next_order
			__self.Value = __filtered
			__self.value = __filtered
		elseif __self.Value ~= nil and not __option_set[__self.Value] then
			__self.Value = nil
			__self.value = nil
		end

		if __lazy and not __open then
			__rows_dirty = true
			__update_display_text()
			return
		end

		__build_rows()
		__update_display_text()
		if __open then
			__util.__tween(__drawer, { Size = __ctor.u2(1, 0, 0, __drawer_height()) }, 0.18)
			if __on_resize ~= nil then
				__stdlib.pcall(__on_resize)
			end
		end
	end

	local __ctrl_any: any = __controller
	__ctrl_any.Set = __set_value
	__ctrl_any.set = __set_value
	__ctrl_any.Get = __get_value
	__ctrl_any.get = __get_value
	__ctrl_any.SetOptions = __set_options
	__ctrl_any.set_options = __set_options
	__ctrl_any.IsOpen = __is_open
	__ctrl_any.is_open = __is_open
	__ctrl_any.GetOrder = __get_order
	__ctrl_any.get_order = __get_order

	__util.__connect(__scroller.InputBegan, function(__input: InputObject): ()
		local __kind = __input.UserInputType
		if __kind ~= __enum.UserInputType.MouseButton1 and __kind ~= __enum.UserInputType.Touch then
			return
		end
		if __util.__begin_drag ~= nil then
			__util.__begin_drag(nil, nil)
		else
			local __scroll_dragging: boolean = true
			__core.window.block_drag = true
			local __end_c: RBXScriptConnection? = nil
			__end_c = __util.__connect(__core.services.user_input.InputEnded, function(__ev: InputObject): ()
				if not __scroll_dragging then
					return
				end
				local __k = __ev.UserInputType
				if __k ~= __enum.UserInputType.MouseButton1 and __k ~= __enum.UserInputType.Touch then
					return
				end
				__scroll_dragging = false
				if __end_c ~= nil then
					__end_c:Disconnect()
					__end_c = nil
				end
				__core.window.block_drag = false
			end)
		end
	end)

	__util.__connect(__box.MouseButton1Click, function(): ()
		__set_open(not __open)
	end)

	__util.__hover(__box, function(): ()
		if not __open and __box_stroke ~= nil then
			__util.__tween(__box_stroke, { Transparency = 0.05 }, 0.16)
		end
	end, function(): ()
		if not __open and __box_stroke ~= nil then
			__util.__tween(__box_stroke, { Transparency = 0.25 }, 0.2)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	if not (__lazy and #__options == 0) then
		__set_options(__controller, __options)
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __controller.Value)
		end
	else
		__rows_dirty = true
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __controller.Value)
		end
		__update_display_text()
	end
	if __callback ~= nil then
		__stdlib.task.spawn(__callback, __controller.Value)
	end

	return __controller
end

__core.components.__dropdown = __dropdown
__core.components.dropdown = __dropdown

return __dropdown
end

__modules["components/keybind"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("core/theme")
__require("core/config")
__require("core/binds")
__require("components/option_root")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __v2 = __ctor.v2

local __stdlib = __rt.stdlib
local __table_insert = __stdlib.table.insert
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type

local __enum = __stdlib.enum
local __enum_align_center = __enum.TextXAlignment.Center
local __enum_input_keyboard = __enum.UserInputType.Keyboard
local __enum_key_escape = __enum.KeyCode.Escape
local __enum_key_backspace = __enum.KeyCode.Backspace
local __enum_key_unknown = __enum.KeyCode.Unknown

local function __keybind(__parent: Instance, __config: __keybind_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __binds = __core.binds
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Keybind"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default", "Key", "key")
	local __callback: (() -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __changed_cb: ((keycode: EnumItem?) -> ())? = __util.__pick(__cfg, "Changed", "changed")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __raw_key: any = __default_raw
	if __has_flag and __core.state.saved[__flag :: string] ~= nil then
		__raw_key = __core.state.saved[__flag :: string]
	end
	local __current: EnumItem? = __util.__to_key_code(__raw_key)

	local __root: Frame = __core.components.__option_root(__parent, __core.layout.row, __order)

	__util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		Size = __u2(1, -70, 1, 0),
		Parent = __root,
	})

	local __chip: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(64, 20),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__util.__corner(6),
		__util.__stroke("border", 1, 0.25),
	})
	__util.__bind_theme(__chip, "BackgroundColor3", "surface_alt")

	local __chip_text: TextLabel = __util.__label({
		Text = __util.__key_name(__current),
		TextSize = 11,
		ColorKey = if __current ~= nil then "text" else "muted",
		TextXAlignment = __enum_align_center,
		Size = __u2_scl(1, 1),
		Parent = __chip,
	})

	local __listening: boolean = false
	local __controller: __controller = {
		Type = "Keybind",
		type = "Keybind",
		Value = __current,
		value = __current,
		Root = __root,
		root = __root,
	}

	local __entry: __bind_entry = {
		flag = __flag or "",
		label = __title_text,
		key = __current,
		Flag = __flag,
		Label = __title_text,
		Key = __current,
	}
	__table_insert(__zenthra.Binds, __entry)

	local __use_central: boolean = __binds.__register_trigger ~= nil
		and __binds.__update_trigger ~= nil
		and __binds.__begin_capture ~= nil
	local __trigger_handle: any = nil
	if __use_central and __callback ~= nil then
		__trigger_handle = (__binds.__register_trigger :: any)(__current, __callback)
	end

	local function __apply_value(
		__self: __controller,
		__raw_keycode: any,
		__skip_callback: boolean?,
		__initial: boolean?
	): ()
		local __keycode: EnumItem? = if __raw_keycode == nil then nil else __util.__to_key_code(__raw_keycode)
		__self.Value = __keycode
		__self.value = __keycode
		__chip_text.Text = __util.__key_name(__keycode)
		__chip_text.TextColor3 = if __keycode ~= nil then __theme.__get("text") else __theme.__get("muted")
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __keycode)
		end
		__entry.key = __keycode
		__entry.Key = __keycode
		if __trigger_handle ~= nil and __binds.__update_trigger ~= nil then
			__binds.__update_trigger(__trigger_handle, __keycode)
		end
		if __initial == true then
			if __keycode ~= nil then
				if __binds.__queue_changed ~= nil then
					__binds.__queue_changed()
				else
					__binds.__changed()
				end
			end
		else
			__binds.__changed()
		end
		if not __skip_callback and __changed_cb ~= nil then
			__task_spawn(__changed_cb, __keycode)
		end
	end

	local function __set_value(__self: __controller, __raw_keycode: any, __skip_callback: boolean?): ()
		__apply_value(__self, __raw_keycode, __skip_callback, false)
	end

	local function __get_value(__self: __controller): EnumItem?
		return __self.Value :: EnumItem?
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	local function __handle_capture(__input: InputObject): boolean
		if __input.UserInputType ~= __enum_input_keyboard then
			return false
		end
		local __kc = __input.KeyCode
		if __kc == __enum_key_unknown then
			return false
		end
		__listening = false
		__core.binds.binding = false
		if __kc == __enum_key_escape or __kc == __enum_key_backspace then
			__set_value(__controller, nil)
		else
			__set_value(__controller, __kc)
		end
		return true
	end

	__util.__connect(__chip.MouseButton1Click, function(): ()
		if __listening or __core.binds.binding then
			return
		end
		__listening = true
		__core.binds.binding = true
		__chip_text.Text = "..."
		__chip_text.TextColor3 = __theme.__get("accent")
		if __use_central and __binds.__begin_capture ~= nil then
			__binds.__begin_capture(__handle_capture)
		end
	end)

	if not __use_central then
		__util.__connect(__core.services.user_input.InputBegan, function(__input: InputObject, __processed: boolean): ()
			if __listening then
				__handle_capture(__input)
				return
			end
			if __processed or __core.binds.binding or __controller.Value == nil then
				return
			end
			if __input.KeyCode == __controller.Value and __callback ~= nil then
				__task_spawn(__callback)
			end
		end)
	end

	__util.__hover(__chip, function(): ()
		if not __listening then
			__util.__tween(__chip, { BackgroundTransparency = 0.15 }, 0.16)
		end
	end, function(): ()
		__util.__tween(__chip, { BackgroundTransparency = 0.4 }, 0.2)
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__apply_value(__controller, __current, true, true)

	return __controller
end

__core.components.__keybind = __keybind
__core.components.keybind = __keybind

return __keybind
end

__modules["components/input"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("core/theme")
__require("core/config")
__require("components/option_root")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __u2 = __rt.ctor.u2
local __stdlib = __rt.stdlib
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __enum_truncate_end = __stdlib.enum.TextTruncate.AtEnd
local __enum_align_left = __stdlib.enum.TextXAlignment.Left

local function __input(__parent: Instance, __config: __input_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string? = __util.__pick(__cfg, "Title", "title", "Name", "name")
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default")
	local __placeholder: string = __util.__pick(__cfg, "Placeholder", "placeholder") or ""
	local __clear_on_enter: boolean = __util.__pick(__cfg, "ClearOnEnter", "clear_on_enter") == true
	local __callback: ((text: string) -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __value: string = if __default_raw ~= nil then __tostring(__default_raw) else ""
	if __has_flag and __type(__core.state.saved[__flag :: string]) == "string" then
		__value = __core.state.saved[__flag :: string] :: string
	end

	local __has_title: boolean = __title_text ~= nil and __title_text ~= ""
	local __field_h: number = __core.layout.field_h - 2
	local __total_h: number = if __has_title then (19 + __field_h) else __field_h

	local __root: Frame = __core.components.__option_root(__parent, __total_h, __order)

	if __has_title then
		__util.__label({
			Text = __title_text,
			TextSize = 12,
			ColorKey = "sub_text",
			Position = __u2(0, 0, 0, 0),
			Size = __u2(1, 0, 0, 14),
			Parent = __root,
		})
	end

	local __field: Frame = __util.__create("Frame", {
		Position = __u2(0, 0, 0, if __has_title then 19 else 0),
		Size = __u2(1, 0, 0, __field_h),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = __root,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(0, 0, 10, 10),
	})
	__util.__bind_theme(__field, "BackgroundColor3", "surface_alt")
	local __field_stroke: UIStroke? = __field:FindFirstChildOfClass("UIStroke")

	local __box: TextBox = __util.__create("TextBox", {
		Text = __value,
		PlaceholderText = __placeholder,
		ClearTextOnFocus = false,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		TextWrapped = false,
		TextTruncate = __enum_truncate_end,
		FontFace = __util.__font(__core.layout.weight.Medium),
		TextSize = 12,
		TextXAlignment = __enum_align_left,
		Size = __u2(1, 0, 1, 0),
		Parent = __field,
	})
	__util.__bind_theme(__box, "TextColor3", "text")
	__util.__bind_theme(__box, "PlaceholderColor3", "muted")

	local __controller: __controller = {
		Type = "Input",
		type = "Input",
		Value = __value,
		value = __value,
		Root = __root,
		root = __root,
	}

	local function __set_value(__self: __controller, __text: any, __skip_callback: boolean?): ()
		local __next_text: string = __tostring(__text or "")
		__self.Value = __next_text
		__self.value = __next_text
		__box.Text = __next_text
		if __has_flag then
			__cfg_mod.__set_flag(__flag, __next_text)
		end
		if not __skip_callback and __callback ~= nil then
			__task_spawn(__callback, __next_text)
		end
	end

	local function __get_value(__self: __controller): string
		return __self.Value :: string
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	__util.__connect(__box.Focused, function(): ()
		if __field_stroke ~= nil then
			__util.__tween(__field_stroke, {
				Color = __theme.__get("accent"),
				Transparency = 0.35,
			}, 0.18)
		end
	end)

	__util.__connect(__box.FocusLost, function(__enter: boolean): ()
		if __field_stroke ~= nil then
			__util.__tween(__field_stroke, {
				Color = __theme.__get("border"),
				Transparency = 0.25,
			}, 0.2)
		end
		if __clear_on_enter and __enter then
			local __submitted: string = __box.Text
			__set_value(__controller, "", true)
			if __callback ~= nil then
				__task_spawn(__callback, __submitted)
			end
		else
			__set_value(__controller, __box.Text)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__set_value(__controller, __value, true)

	return __controller
end

__core.components.__input = __input
__core.components.input = __input

return __input
end

__modules["components/button"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("core/theme")
__require("components/option_root")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __u2_scl = __rt.ctor.u2_scl
local __stdlib = __rt.stdlib
local __task_spawn = __stdlib.task.spawn
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __enum_align_center = __stdlib.enum.TextXAlignment.Center

local function __button(__parent: Instance, __config: __button_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Button"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __callback: (() -> ())? = __util.__pick(__cfg, "Callback", "callback")

	local __root: Frame = __core.components.__option_root(__parent, __core.layout.field_h, __order)

	local __btn: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __root,
	}, {
		__util.__corner(7),
		__util.__stroke("border", 1, 0.25),
		__util.__create("UIScale", { Scale = 1 }),
	})
	__util.__bind_theme(__btn, "BackgroundColor3", "surface_alt")

	local __text: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		Weight = __core.layout.weight.SemiBold,
		ColorKey = "sub_text",
		TextXAlignment = __enum_align_center,
		Size = __u2_scl(1, 1),
		Parent = __btn,
	})

	__util.__hover(__btn, function(): ()
		__util.__tween(__btn, { BackgroundTransparency = 0.1 }, 0.16)
		__util.__tween(__text, { TextColor3 = __theme.__get("text") }, 0.16)
	end, function(): ()
		__util.__tween(__btn, { BackgroundTransparency = 0.35 }, 0.2)
		__util.__tween(__text, { TextColor3 = __theme.__get("sub_text") }, 0.2)
	end)

	__util.__press(__btn, __btn:FindFirstChildOfClass("UIScale"))

	__util.__connect(__btn.MouseButton1Click, function(): ()
		if __callback ~= nil then
			__task_spawn(__callback)
		end
	end)

	local __controller: __controller = {
		Type = "Button",
		type = "Button",
		Value = __title_text,
		value = __title_text,
		Root = __root,
		root = __root,
	}

	local function __set_title(__self: __controller, __new_title: string): ()
		local __resolved: string = __tostring(__new_title or "")
		__text.Text = __resolved
		__self.Value = __resolved
		__self.value = __resolved
	end

	local function __set_value(__self: __controller, __new_title: any): ()
		__set_title(__self, __tostring(__new_title or ""))
	end

	local function __get_value(__self: __controller): string
		return __text.Text
	end

	__controller.SetTitle = __set_title
	__controller.set_title = __set_title
	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value

	if __type(__flag) == "string" and __flag ~= "" then
		__zenthra.Options[__flag :: string] = __controller
	end

	return __controller
end

__core.components.__button = __button
__core.components.button = __button

return __button
end

__modules["components/colorpicker"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("core/theme")
__require("core/config")


type __rainbow_job = {
	active: boolean,
	tick: (step: number, gui_open: boolean) -> (),
}

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __v2 = __ctor.v2
local __c3 = __ctor.c3
local __c3_rgb = __ctor.c3_rgb
local __c3_hsv = __ctor.c3_hsv
local __color_seq = __ctor.color_sequence
local __color_kp = __ctor.color_sequence_keypoint
local __num_seq = __ctor.number_sequence

local __stdlib = __rt.stdlib
local __math_clamp = __stdlib.math.clamp
local __math_floor = __stdlib.math.floor
local __math_max = __stdlib.math.max
local __string_format = __stdlib.string.format
local __string_gsub = __stdlib.string.gsub
local __string_sub = __stdlib.string.sub
local __table_remove = __stdlib.table.remove
local __table_clear = __stdlib.table.clear
local __table_clone = __stdlib.table.clone
local __task_spawn = __stdlib.task.spawn
local __task_delay = __stdlib.task.delay
local __type = __stdlib.type
local __typeof = __stdlib.typeof
local __tonumber = __stdlib.tonumber
local __pcall = __stdlib.pcall

local __enum = __stdlib.enum
local __enum_auto_y = __enum.AutomaticSize.Y
local __enum_align_center = __enum.TextXAlignment.Center
local __enum_input_mb1 = __enum.UserInputType.MouseButton1
local __enum_input_move = __enum.UserInputType.MouseMovement
local __enum_input_touch = __enum.UserInputType.Touch

local __panel_height: number = 167

local __rainbow_jobs: { __rainbow_job } = {}
local __rainbow_job_idx: { [__rainbow_job]: number } = {}
local __rainbow_shared_conn: RBXScriptConnection? = nil
local __rainbow_acc: number = 0

local function __any_window_open(): boolean
	local __wins: any = __zenthra.Windows
	if __wins == nil or #__wins == 0 then
		return true
	end
	for __idx = 1, #__wins do
		local __win: any = __wins[__idx]
		if __win.Open == true then
			local __holder = __win.Holder
			if __holder == nil or __holder.Visible == true then
				return true
			end
		end
	end
	return false
end

local function __disconnect_shared_rainbow(): ()
	if __rainbow_shared_conn == nil then
		return
	end
	local __dead: RBXScriptConnection = __rainbow_shared_conn
	__rainbow_shared_conn = nil
	__rainbow_acc = 0
	if __core.util.__disconnect ~= nil then
		__core.util.__disconnect(__dead)
		return
	end
	__pcall(__dead.Disconnect, __dead)
	local __conns = __core.state.connections
	for __idx = #__conns, 1, -1 do
		if __conns[__idx] == __dead then
			__table_remove(__conns, __idx)
			break
		end
	end
end

local function __step_rainbows(__delta: number): ()
	local __count: number = #__rainbow_jobs
	if __count == 0 then
		__disconnect_shared_rainbow()
		return
	end
	__rainbow_acc = __rainbow_acc + __delta
	if __rainbow_acc < 0.066 then
		return
	end
	local __step: number = __rainbow_acc
	__rainbow_acc = 0
	local __gui_open: boolean = __any_window_open()
	if __count == 1 then
		local __single = __rainbow_jobs[1]
		if __single ~= nil and __single.active then
			__single.tick(__step, __gui_open)
		end
		return
	end
	local __snap: { __rainbow_job } = __table_clone(__rainbow_jobs)
	for __idx = 1, #__snap do
		local __job = __snap[__idx]
		if __job ~= nil and __job.active then
			__job.tick(__step, __gui_open)
		end
	end
end

local function __add_rainbow_job(__job: __rainbow_job): ()
	if __rainbow_shared_conn ~= nil and (__rainbow_shared_conn :: any).Connected ~= true then
		__rainbow_shared_conn = nil
		__rainbow_acc = 0
		for __i = 1, #__rainbow_jobs do
			__rainbow_jobs[__i].active = false
		end
		__table_clear(__rainbow_jobs)
		__table_clear(__rainbow_job_idx)
	end
	if __rainbow_job_idx[__job] ~= nil then
		__job.active = true
		return
	end
	__job.active = true
	local __next_idx: number = #__rainbow_jobs + 1
	__rainbow_jobs[__next_idx] = __job
	__rainbow_job_idx[__job] = __next_idx
	if __next_idx == 1 then
		__rainbow_acc = 0
		__rainbow_shared_conn = __core.util.__connect(__core.services.run.RenderStepped, __step_rainbows)
	end
end

local function __remove_rainbow_job(__job: __rainbow_job): ()
	__job.active = false
	local __idx: number? = __rainbow_job_idx[__job]
	if __idx == nil then
		return
	end
	__rainbow_job_idx[__job] = nil
	local __count: number = #__rainbow_jobs
	if __idx >= 1 and __idx <= __count and __rainbow_jobs[__idx] == __job then
		local __last = __rainbow_jobs[__count]
		__rainbow_jobs[__count] = nil :: any
		if __idx < __count and __last ~= nil then
			__rainbow_jobs[__idx] = __last
			__rainbow_job_idx[__last] = __idx
		end
	end
	if #__rainbow_jobs == 0 then
		__disconnect_shared_rainbow()
	end
end

local function __pill_corner(): UICorner
	return __core.util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	})
end

local function __format_hex(__color: Color3): string
	return __string_format(
		"#%02X%02X%02X",
		__math_floor(__color.R * 255 + 0.5),
		__math_floor(__color.G * 255 + 0.5),
		__math_floor(__color.B * 255 + 0.5)
	)
end

local function __colorpicker(__parent: Instance, __config: __colorpicker_config?, __order: number?): __controller
	local __util = __core.util
	local __theme = __core.theme
	local __cfg_mod = __core.config
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string = __util.__pick(__cfg, "Title", "title", "Name", "name") or "Color"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __default_raw: any = __util.__pick(__cfg, "Default", "default", "Color", "color")
	local __rainbow_default: boolean = __util.__pick(__cfg, "Rainbow", "rainbow") == true
	local __rainbow_speed: number = __util.__pick(__cfg, "RainbowSpeed", "rainbow_speed") or 0.15
	local __callback: ((color: Color3) -> ())? = __util.__pick(__cfg, "Callback", "callback")
	local __on_resize: (() -> ())? = __util.__pick(__cfg, "OnResize", "on_resize")

	local __has_flag: boolean = __type(__flag) == "string" and __flag ~= ""
	local __value: Color3 = if __typeof(__default_raw) == "Color3"
		then (__default_raw :: Color3)
		else __c3_rgb(255, 255, 255)
	if __has_flag and __typeof(__core.state.saved[__flag :: string]) == "Color3" then
		__value = __core.state.saved[__flag :: string] :: Color3
	end

	local __hue: number, __saturation: number, __brightness: number = __value:ToHSV()

	local __root: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum_auto_y,
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	}, {
		__util.__list(6),
	})

	local __head: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __core.layout.row),
		BackgroundTransparency = 1,
		Parent = __root,
	})

	local __title: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 12,
		ColorKey = "sub_text",
		Size = __u2(1, -50, 1, 0),
		Parent = __head,
	})

	local __swatch: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(34, 18),
		BackgroundColor3 = __value,
		BorderSizePixel = 0,
		Parent = __head,
	}, {
		__util.__corner(6),
		__util.__stroke("border", 1, 0.15),
	})

	local __drawer: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		Parent = __root,
	})

	local __panel: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, __panel_height),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Parent = __drawer,
	}, {
		__util.__corner(8),
		__util.__stroke("border", 1, 0.25),
		__util.__padding(8, 8, 8, 8),
		__util.__list(7),
	})
	__util.__bind_theme(__panel, "BackgroundColor3", "surface_alt")

	local __field: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 78),
		BackgroundColor3 = __c3_hsv(__hue, 1, 1),
		BorderSizePixel = 0,
		Parent = __panel,
	}, {
		__util.__corner(6),
		__util.__create("Frame", {
			Size = __u2_scl(1, 1),
			BackgroundColor3 = __c3(1, 1, 1),
			BorderSizePixel = 0,
		}, {
			__util.__corner(6),
			__util.__create("UIGradient", {
				Color = __color_seq.new(__c3(1, 1, 1)),
				Transparency = __num_seq.new(0, 1),
			}),
		}),
		__util.__create("Frame", {
			Size = __u2_scl(1, 1),
			BackgroundColor3 = __c3(0, 0, 0),
			BorderSizePixel = 0,
			ZIndex = 2,
		}, {
			__util.__corner(6),
			__util.__create("UIGradient", {
				Rotation = 90,
				Transparency = __num_seq.new(1, 0),
			}),
		}),
	})

	local __cursor: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0.5, 0.5),
		Size = __u2_off(9, 9),
		BackgroundTransparency = 1,
		ZIndex = 4,
		Parent = __field,
	}, {
		__pill_corner(),
		__util.__create("UIStroke", {
			Color = __c3(1, 1, 1),
			Thickness = 2,
		}),
	})

	local __hue_bar: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 10),
		BorderSizePixel = 0,
		Parent = __panel,
	}, {
		__pill_corner(),
		__util.__create("UIGradient", {
			Color = __color_seq.new({
				__color_kp.new(0.00, __c3_rgb(255, 0, 0)),
				__color_kp.new(0.17, __c3_rgb(255, 255, 0)),
				__color_kp.new(0.33, __c3_rgb(0, 255, 0)),
				__color_kp.new(0.50, __c3_rgb(0, 255, 255)),
				__color_kp.new(0.67, __c3_rgb(0, 0, 255)),
				__color_kp.new(0.83, __c3_rgb(255, 0, 255)),
				__color_kp.new(1.00, __c3_rgb(255, 0, 0)),
			}),
		}),
	})

	local __hue_knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0.5, 0.5),
		Position = __u2(__hue, 0, 0.5, 0),
		Size = __u2_off(6, 14),
		BackgroundColor3 = __c3(1, 1, 1),
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = __hue_bar,
	}, {
		__util.__corner(3),
	})

	local __hex_box: TextBox = __util.__create("TextBox", {
		Text = "#FFFFFF",
		ClearTextOnFocus = false,
		BackgroundTransparency = 0.5,
		FontFace = __util.__font(__core.layout.weight.Medium),
		TextSize = 11,
		TextXAlignment = __enum_align_center,
		Size = __u2(1, 0, 0, 22),
		BorderSizePixel = 0,
		Parent = __panel,
	}, {
		__util.__corner(6),
		__util.__stroke("border_soft", 1, 0.3),
	})
	__util.__bind_theme(__hex_box, "BackgroundColor3", "surface")
	__util.__bind_theme(__hex_box, "TextColor3", "sub_text")

	local __rainbow_row: TextButton = __util.__create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, 20),
		BackgroundTransparency = 1,
		Parent = __panel,
	})

	local __rainbow_label: TextLabel = __util.__label({
		Text = "Rainbow",
		TextSize = 11,
		ColorKey = "sub_text",
		Size = __u2(1, -34, 1, 0),
		Parent = __rainbow_row,
	})

	local __open: boolean = false
	local __open_token: number = 0
	local __rainbow: boolean = false

	local __rainbow_switch: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(1, 0.5),
		Position = __u2(1, 0, 0.5, 0),
		Size = __u2_off(28, 15),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		Parent = __rainbow_row,
	}, {
		__pill_corner(),
		__util.__stroke("border", 1, 0.2),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__rainbow_switch, "BackgroundColor3", function(): Color3
			return if __rainbow then __theme.__get("accent") else __theme.__get("surface")
		end)
	else
		__util.__bind_theme(__rainbow_switch, "BackgroundColor3", "surface")
	end

	local __rainbow_knob: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 0.5),
		Position = __u2(0, 3, 0.5, 0),
		Size = __u2_off(9, 9),
		BorderSizePixel = 0,
		Parent = __rainbow_switch,
	}, {
		__pill_corner(),
	})
	if __theme.__bind_dynamic ~= nil then
		__theme.__bind_dynamic(__rainbow_knob, "BackgroundColor3", function(): Color3
			return if __rainbow then __theme.__get("background") else __theme.__get("muted")
		end)
	else
		__util.__bind_theme(__rainbow_knob, "BackgroundColor3", "muted")
	end

	local __controller: __controller = {
		Type = "Colorpicker",
		type = "Colorpicker",
		Value = __value,
		value = __value,
		Root = __root,
		root = __root,
	}
	local __ctrl_any: any = __controller
	__ctrl_any.Rainbow = false
	__ctrl_any.rainbow = false

	local function __sync_drawer_visuals(__color: Color3): ()
		__field.BackgroundColor3 = __c3_hsv(__hue, 1, 1)
		__cursor.Position = __u2_scl(__saturation, 1 - __brightness)
		__hue_knob.Position = __u2(__hue, 0, 0.5, 0)
		__hex_box.Text = __format_hex(__color)
	end

	local function __refresh(__skip_callback: boolean?, __skip_save: boolean?): ()
		local __color: Color3 = __c3_hsv(__hue, __saturation, __brightness)
		__controller.Value = __color
		__controller.value = __color
		__swatch.BackgroundColor3 = __color
		__sync_drawer_visuals(__color)

		if __has_flag then
			__zenthra.Flags[__flag :: string] = __color
			if not __skip_save then
				__cfg_mod.__queue()
			end
		end
		if not __skip_callback and __callback ~= nil then
			__task_spawn(__callback, __color)
		end
	end

	local __rainbow_job: __rainbow_job = {
		active = false,
		tick = function(__step: number, __gui_open: boolean): ()
			__hue = (__hue + __step * __rainbow_speed) % 1
			local __color: Color3 = __c3_hsv(__hue, __saturation, __brightness)
			__controller.Value = __color
			__controller.value = __color
			if __gui_open then
				__swatch.BackgroundColor3 = __color
				if __open then
					__sync_drawer_visuals(__color)
				end
			end
			if __has_flag then
				__zenthra.Flags[__flag :: string] = __color
			end
			if __callback ~= nil then
				__pcall(__callback, __color)
			end
		end,
	}

	local function __apply_rainbow(__self: __controller, __next_state: boolean, __instant: boolean?): ()
		local __on: boolean = __next_state == true
		if __on == __rainbow then
			return
		end
		__rainbow = __on
		local __self_any: any = __self
		__self_any.Rainbow = __on
		__self_any.rainbow = __on

		if __has_flag then
			__cfg_mod.__set_flag((__flag :: string) .. "__rainbow", __on)
		end

		local __sw_col: Color3 = if __on then __theme.__get("accent") else __theme.__get("surface")
		local __sw_tr: number = if __on then 0.06 else 0.5
		local __kn_pos: UDim2 = if __on then __u2(1, -12, 0.5, 0) else __u2(0, 3, 0.5, 0)
		local __kn_col: Color3 = if __on then __theme.__get("background") else __theme.__get("muted")
		local __lb_col: Color3 = if __on then __theme.__get("text") else __theme.__get("sub_text")

		if __instant == true then
			__rainbow_switch.BackgroundColor3 = __sw_col
			__rainbow_switch.BackgroundTransparency = __sw_tr
			__rainbow_knob.Position = __kn_pos
			__rainbow_knob.BackgroundColor3 = __kn_col
			__rainbow_label.TextColor3 = __lb_col
		else
			__util.__tween(__rainbow_switch, {
				BackgroundColor3 = __sw_col,
				BackgroundTransparency = __sw_tr,
			}, 0.24)
			__util.__tween(__rainbow_knob, {
				Position = __kn_pos,
				BackgroundColor3 = __kn_col,
			}, 0.3)
			__util.__tween(__rainbow_label, {
				TextColor3 = __lb_col,
			}, 0.24)
		end

		if __on then
			__saturation = 1
			__brightness = 1
			__add_rainbow_job(__rainbow_job)
		else
			__remove_rainbow_job(__rainbow_job)
			__cfg_mod.__queue()
		end
	end

	local function __set_rainbow(__self: __controller, __next_state: boolean): ()
		__apply_rainbow(__self, __next_state, false)
	end

	local function __set_value(__self: __controller, __color: any, __skip_callback: boolean?): ()
		if __typeof(__color) ~= "Color3" then
			return
		end
		__apply_rainbow(__self, false, false)
		__hue, __saturation, __brightness = (__color :: Color3):ToHSV()
		__refresh(__skip_callback)
	end

	local function __get_value(__self: __controller): Color3
		return __self.Value :: Color3
	end

	__controller.Set = __set_value
	__controller.set = __set_value
	__controller.Get = __get_value
	__controller.get = __get_value
	__controller.SetRainbow = __set_rainbow
	__controller.set_rainbow = __set_rainbow

	__util.__connect(__rainbow_row.MouseButton1Click, function(): ()
		__apply_rainbow(__controller, not __rainbow, false)
	end)

	local function __set_open(__next_open: boolean): ()
		__open = __next_open == true
		__open_token += 1
		local __tok: number = __open_token
		local __resized_sync: boolean = false
		if __open then
			local __cur_color: Color3 = __controller.Value :: Color3
			__swatch.BackgroundColor3 = __cur_color
			__sync_drawer_visuals(__cur_color)
			__drawer.Visible = true
			__util.__tween(__drawer, { Size = __u2(1, 0, 0, __panel_height) }, 0.3)
		else
			local __tw: any = __util.__tween(__drawer, { Size = __u2(1, 0, 0, 0) }, 0.3)
			local __closed_done: boolean = false
			local function __finalize_close(): ()
				if __closed_done or __open_token ~= __tok or __open then
					return
				end
				__closed_done = true
				__drawer.Visible = false
				if __on_resize ~= nil then
					__pcall(__on_resize)
				end
			end
			if __tw == nil then
				__resized_sync = true
				__finalize_close()
			elseif __tw.Completed ~= nil then
				local __ps: any = __tw.PlaybackState
				if __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				else
					local __once_fn: any = __tw.Completed.Once
					if __type(__once_fn) == "function" then
						__once_fn(__tw.Completed, __finalize_close)
					else
						local __conn_fn: any = __tw.Completed.Connect
						if __type(__conn_fn) == "function" then
							local __c: any = nil
							__c = __conn_fn(__tw.Completed, function()
								if __c ~= nil then
									__pcall(__c.Disconnect, __c)
									__c = nil
								end
								__finalize_close()
							end)
						end
					end
					if __task_delay ~= nil then
						__task_delay(0.34, __finalize_close)
					end
				end
			else
				local __ps: any = __tw.PlaybackState
				if __ps == nil or __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__resized_sync = true
					__finalize_close()
				elseif __task_delay ~= nil then
					__task_delay(0.34, __finalize_close)
				else
					__resized_sync = true
					__finalize_close()
				end
			end
		end
		if not __resized_sync and __on_resize ~= nil then
			__pcall(__on_resize)
		end
	end

	__util.__connect(__head.MouseButton1Click, function(): ()
		__set_open(not __open)
	end)

	__util.__hover(__head, function(): ()
		__util.__tween(__title, { TextColor3 = __theme.__get("text") }, 0.16)
	end, function(): ()
		__util.__tween(__title, { TextColor3 = __theme.__get("sub_text") }, 0.2)
	end)

	local function __queue_after_drag(): ()
		__cfg_mod.__queue()
	end

	local function __bind_drag(__surface: GuiObject, __on_move: (position: Vector3) -> ()): ()
		__util.__connect(__surface.InputBegan, function(__input: InputObject): ()
			local __kind = __input.UserInputType
			if __kind ~= __enum_input_mb1 and __kind ~= __enum_input_touch then
				return
			end
			if __util.__begin_drag ~= nil then
				__util.__begin_drag(__on_move, __queue_after_drag)
			else
				local __active: boolean = true
				__core.window.block_drag = true
				local __move_c: RBXScriptConnection? = nil
				local __end_c: RBXScriptConnection? = nil
				__move_c = __util.__connect(__core.services.user_input.InputChanged, function(__ev: InputObject): ()
					if not __active then
						return
					end
					local __k = __ev.UserInputType
					if __k == __enum_input_move or __k == __enum_input_touch then
						__on_move(__ev.Position)
					end
				end)
				__end_c = __util.__connect(__core.services.user_input.InputEnded, function(__ev: InputObject): ()
					if not __active then
						return
					end
					local __k = __ev.UserInputType
					if __k ~= __enum_input_mb1 and __k ~= __enum_input_touch then
						return
					end
					__active = false
					if __move_c ~= nil then
						__move_c:Disconnect()
						__move_c = nil
					end
					if __end_c ~= nil then
						__end_c:Disconnect()
						__end_c = nil
					end
					__core.window.block_drag = false
					__cfg_mod.__queue()
				end)
			end
			__on_move(__input.Position)
		end)
	end

	__bind_drag(__field, function(__pos: Vector3): ()
		__apply_rainbow(__controller, false, false)
		local __size: Vector2 = __field.AbsoluteSize
		local __origin: Vector2 = __field.AbsolutePosition
		__saturation = __math_clamp((__pos.X - __origin.X) / __math_max(__size.X, 1), 0, 1)
		__brightness = 1 - __math_clamp((__pos.Y - __origin.Y) / __math_max(__size.Y, 1), 0, 1)
		__refresh()
	end)

	__bind_drag(__hue_bar, function(__pos: Vector3): ()
		__apply_rainbow(__controller, false, false)
		local __width: number = __math_max(__hue_bar.AbsoluteSize.X, 1)
		__hue = __math_clamp((__pos.X - __hue_bar.AbsolutePosition.X) / __width, 0, 1)
		__refresh()
	end)

	__util.__connect(__hex_box.FocusLost, function(): ()
		local __trimmed: string = __string_gsub(__string_gsub(__hex_box.Text, "^%s+", ""), "%s+$", "")
		local __hex: string = __string_gsub(__trimmed, "#", "")
		if #__hex == 6 and __tonumber(__hex, 16) ~= nil then
			local __r: number = __tonumber(__string_sub(__hex, 1, 2), 16) or 255
			local __g: number = __tonumber(__string_sub(__hex, 3, 4), 16) or 255
			local __b: number = __tonumber(__string_sub(__hex, 5, 6), 16) or 255
			__set_value(__controller, __c3_rgb(__r, __g, __b))
		else
			__refresh(true)
		end
	end)

	if __has_flag then
		__zenthra.Options[__flag :: string] = __controller
	end

	__refresh(true)
	local __initial_rainbow: boolean = __rainbow_default
	if __has_flag then
		local __saved_rb: any = __core.state.saved[(__flag :: string) .. "__rainbow"]
		if __saved_rb ~= nil then
			__initial_rainbow = (__saved_rb == true)
		end
	end
	if __initial_rainbow then
		__apply_rainbow(__controller, true, true)
	elseif __has_flag then
		__zenthra.Flags[(__flag :: string) .. "__rainbow"] = false
	end
	if __callback ~= nil then
		__task_spawn(__callback, __controller.Value :: Color3)
	end

	return __controller
end

__core.components.__colorpicker = __colorpicker
__core.components.colorpicker = __colorpicker

return __colorpicker
end

__modules["components/display"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/util")
__require("components/option_root")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __ctor = __rt.ctor
local __u2 = __ctor.u2
local __v2 = __ctor.v2

local __stdlib = __rt.stdlib
local __type = __stdlib.type
local __tostring = __stdlib.tostring
local __pcall = __stdlib.pcall
local __enum_auto_y = __stdlib.enum.AutomaticSize.Y

local function __paragraph(__parent: Instance, __config: __paragraph_config?, __order: number?): __controller
	local __util = __core.util
	local __cfg: { [string]: any } = (__config :: any) or {}

	local __title_text: string? = __util.__pick(__cfg, "Title", "title", "Name", "name")
	local __body_raw: any = __util.__pick(__cfg, "Text", "text", "Content", "content", "Description", "description")
	local __body_text: string = if __body_raw ~= nil then __tostring(__body_raw) else ""
	local __rich_text: boolean = __util.__pick(__cfg, "RichText", "rich_text") == true
	local __color_key_raw: any = __util.__pick(__cfg, "ColorKey", "color_key")
	local __color_key: string = if __type(__color_key_raw) == "string" and __color_key_raw ~= ""
		then __color_key_raw
		else "sub_text"
	local __flag: string? = __util.__pick(__cfg, "Flag", "flag")
	local __on_resize: (() -> ())? = __util.__pick(__cfg, "OnResize", "on_resize")

	local __root: Frame = __util.__create("Frame", {
		Name = "Option",
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum_auto_y,
		BackgroundTransparency = 1,
		LayoutOrder = __order or 0,
		Parent = __parent,
	}, {
		__util.__list(3),
	})

	local __title_label: TextLabel? = nil
	if __title_text ~= nil and __title_text ~= "" then
		__title_label = __util.__label({
			Text = __title_text,
			TextSize = 12,
			Weight = __core.layout.weight.SemiBold,
			Size = __u2(1, 0, 0, 14),
			Parent = __root,
		})
	end

	local __body_label: TextLabel = __util.__label({
		Text = __body_text,
		TextSize = 11.5,
		ColorKey = __color_key,
		TextWrapped = true,
		RichText = __rich_text,
		AutomaticSize = __enum_auto_y,
		Size = __u2(1, 0, 0, 0),
		Parent = __root,
	})

	local __controller: __controller = {
		Type = "Paragraph",
		type = "Paragraph",
		Value = __body_text,
		value = __body_text,
		Root = __root,
		root = __root,
	}

	local function __set_text(__self: __controller, __text: any): ()
		local __next_text: string = __tostring(__text or "")
		__body_label.Text = __next_text
		__self.Value = __next_text
		__self.value = __next_text
		if __on_resize ~= nil then
			__pcall(__on_resize)
		end
	end

	local function __get_text(__self: __controller): string
		return __body_label.Text
	end

	local function __set_title(__self: __controller, __text: string): ()
		if __title_label ~= nil then
			__title_label.Text = __tostring(__text or "")
		end
	end

	__controller.Set = __set_text
	__controller.set = __set_text
	__controller.Get = __get_text
	__controller.get = __get_text
	__controller.SetTitle = __set_title
	__controller.set_title = __set_title

	if __type(__flag) == "string" and __flag ~= "" then
		__zenthra.Options[__flag :: string] = __controller
	end

	return __controller
end

local function __divider(__parent: Instance, __config: __divider_config?, __order: number?): __controller
	local __util = __core.util
	local __cfg: { [string]: any } = (__config :: any) or {}
	local __height: number = __util.__pick(__cfg, "Height", "height") or 9

	local __root: Frame = __core.components.__option_root(__parent, __height, __order)
	local __line: Frame = __util.__create("Frame", {
		AnchorPoint = __v2(0, 0.5),
		Position = __u2(0, 0, 0.5, 0),
		Size = __u2(1, 0, 0, 1),
		BackgroundTransparency = 0.4,
		BorderSizePixel = 0,
		Parent = __root,
	})
	__util.__bind_theme(__line, "BackgroundColor3", "border")

	local __controller: __controller = {
		Type = "Divider",
		type = "Divider",
		Root = __root,
		root = __root,
	}

	return __controller
end

__core.components.__paragraph = __paragraph
__core.components.paragraph = __paragraph
__core.components.__divider = __divider
__core.components.divider = __divider

return {
	__paragraph = __paragraph,
	__divider = __divider,
}
end

__modules["layout/module_card"] = function(): any
local __state: __state_bundle = __require("core/state")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __layout: __layout_metrics = __core.layout

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __v2 = __ctor.v2
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __enum = __stdlib.enum
local __ipairs = __stdlib.ipairs
local __math_abs = __stdlib.math.abs
local __math_ceil = __stdlib.math.ceil
local __math_clamp = __stdlib.math.clamp
local __math_max = __stdlib.math.max
local __pcall = __stdlib.pcall
local __setmetatable = __stdlib.setmetatable
local __string_gsub = __stdlib.string.gsub
local __string_lower = __stdlib.string.lower
local __table_insert = __stdlib.table.insert
local __table_isfrozen = __stdlib.table.isfrozen
local __task_defer = __stdlib.task.defer
local __task_delay = __stdlib.task.delay
local __task_spawn = __stdlib.task.spawn
local __tonumber = __stdlib.tonumber
local __tostring = __stdlib.tostring
local __type = __stdlib.type
local __typeof = __stdlib.typeof

local __module_base_transparency: number = 0.15

local function __theme_get(key: string): Color3
	local __theme: any = __core.theme
	if __theme.__get ~= nil then
		return __theme.__get(key)
	end
	return __theme.palette[key]
end

local function __bind_theme(inst: Instance, prop: string, key: string): ()
	local __util: any = __core.util
	if __util.__bind_theme ~= nil then
		__util.__bind_theme(inst, prop, key)
		return
	end
	local __theme: any = __core.theme
	if __theme.__bind ~= nil then
		__theme.__bind(inst, prop, key)
	elseif __theme.bind ~= nil then
		__theme.bind(inst, prop, key)
	end
end

local function __bind_theme_dynamic(
	inst: Instance,
	prop: string,
	resolve: () -> Color3,
	fallback_key: string
): ()
	local __theme: any = __core.theme
	local __dyn: any = __theme.__bind_dynamic or __theme.bind_dynamic
	if __dyn == nil then
		local __util: any = __core.util
		__dyn = __util.__bind_theme_dynamic or __util.bind_theme_dynamic
	end
	if __type(__dyn) == "function" then
		__dyn(inst, prop, resolve)
		return
	end
	__bind_theme(inst, prop, fallback_key)
end

local function __pick_field(cfg: { [string]: any }?, ...: string): any
	local __util: any = __core.util
	if __util.__pick ~= nil then
		return __util.__pick(cfg, ...)
	end
	if __type(cfg) ~= "table" then
		return nil
	end
	local __keys: { string } = { ... }
	for _, __k in __ipairs(__keys) do
		local __v: any = (cfg :: { [string]: any })[__k]
		if __v ~= nil then
			return __v
		end
	end
	return nil
end

local function __ensure_cap(): ()
	local __env: any = __core.env
	local __fn: any = __env.__ensure_plugin_cap or __env.ensure_plugin_cap
	if __type(__fn) == "function" then
		__fn(false)
	end
end

local function __set_flag(flag: string?, value: any): ()
	local __cfg_mod: any = __core.config
	local __fn: any = __cfg_mod.__set_flag or __cfg_mod.set_flag
	if __type(__fn) == "function" then
		__fn(flag, value)
	end
end

local function __pill_corner(): UICorner
	local __util: any = __core.util
	return __util.__create("UICorner", {
		CornerRadius = __u(1, 0),
	}) :: UICorner
end

local function __make_component_method(primary_key: string, fallback_key: string): (self: __module_api, config: any?) -> __controller
	return function(self: __module_api, config: any?): __controller
		__ensure_cap()
		local __cfg: { [string]: any } = if __type(config) == "table" then (config :: { [string]: any }) else {}
		if __cfg.Title == nil then
			local __compat_title: any = __pick_field(__cfg, "title", "Name", "name")
			if __compat_title ~= nil and (__table_isfrozen == nil or not __table_isfrozen(__cfg)) then
				__cfg.Title = __compat_title
			end
		end

		local __self_any: any = self
		local __next_order: number = (__self_any.Order or 0) + 1
		__self_any.Order = __next_order
		__self_any.order = __next_order

		local __components: any = __core.components
		local __builder: any = __components[primary_key] or __components[fallback_key]
		local __control: __controller = __builder(__self_any.Content, __cfg, __next_order)

		local __ctrl_flag: any = __pick_field(__cfg, "Flag", "flag")
		if __type(__ctrl_flag) == "string" and __ctrl_flag ~= "" then
			__zenthra.Options[__ctrl_flag] = __control
		end

		local __options_list: { __controller } = __self_any.Options
		if __type(__options_list) == "table" then
			__table_insert(__options_list, __control)
		end

		local __ctrl_title: any = __pick_field(__cfg, "Title", "title", "Name", "name")
		local __title_str: string = if __ctrl_title ~= nil then __tostring(__ctrl_title) else ""
		local __next_kw: string = (__self_any.Keyword or "") .. " " .. __string_lower(__title_str)
		__self_any.Keyword = __next_kw
		__self_any.keyword = __next_kw

		if not __self_any.Expanded then
			__self_any:SetExpanded(true, false)
		end
		return __control
	end
end

local __module_proto: { [string]: any } = {}
__module_proto.__index = __module_proto

local __component_bindings: { { string } } = {
	{ "Toggle", "toggle", "__toggle" },
	{ "Slider", "slider", "__slider" },
	{ "Dropdown", "dropdown", "__dropdown" },
	{ "Keybind", "keybind", "__keybind" },
	{ "Input", "input", "__input" },
	{ "Button", "button", "__button" },
	{ "Colorpicker", "colorpicker", "__colorpicker" },
	{ "Paragraph", "paragraph", "__paragraph" },
	{ "Divider", "divider", "__divider" },
}

for _, __spec in __ipairs(__component_bindings) do
	local __pascal: string = __spec[1]
	local __snake: string = __spec[2]
	local __comp_key: string = __spec[3]
	local __method = __make_component_method(__comp_key, __snake)
	__module_proto[__pascal] = __method
	__module_proto[__snake] = __method
	__module_proto["Create" .. __pascal] = __method
	__module_proto["create_" .. __snake] = __method
end

__module_proto.ColorPicker = __module_proto.Colorpicker
__module_proto.color_picker = __module_proto.colorpicker
__module_proto.CreateColorPicker = __module_proto.Colorpicker
__module_proto.create_color_picker = __module_proto.colorpicker
__module_proto.Textbox = __module_proto.Input
__module_proto.TextBox = __module_proto.Input
__module_proto.textbox = __module_proto.input
__module_proto.text_box = __module_proto.input
__module_proto.CreateTextbox = __module_proto.Input
__module_proto.CreateTextBox = __module_proto.Input
__module_proto.create_textbox = __module_proto.input
__module_proto.create_text_box = __module_proto.input

local function __label_method(self: __module_api, text: any): __controller
	if __type(text) == "table" then
		local __tbl: { [string]: any } = text :: { [string]: any }
		local __text_val: any = __pick_field(__tbl, "Text", "text", "Content", "content", "Description", "description")
		local __title_val: any = __pick_field(__tbl, "Title", "title", "Name", "name")
		local __rich: any = __pick_field(__tbl, "RichText", "rich_text")
		local __color_key: any = __pick_field(__tbl, "ColorKey", "color_key")
		local __flag_val: any = __pick_field(__tbl, "Flag", "flag")
		local __para_cfg: { [string]: any } = {
			Title = if __text_val ~= nil then __title_val else nil,
			Text = if __text_val ~= nil
				then __tostring(__text_val)
				elseif __title_val ~= nil then __tostring(__title_val)
				else "",
			RichText = __rich == true,
			ColorKey = __color_key,
			Flag = __flag_val,
		}
		return self:Paragraph(__para_cfg :: any)
	end
	return self:Paragraph({
		Text = if text ~= nil then __tostring(text) else "",
		RichText = false,
	})
end

__module_proto.Label = __label_method
__module_proto.label = __label_method
__module_proto.CreateLabel = __label_method
__module_proto.create_label = __label_method

local function __resolve_column(tab: any, cfg: { [string]: any }): (string, Frame)
	local __left_col: Frame = tab.Left or tab.left
	local __right_col: Frame = tab.Right or tab.right
	local __col_opt: any = __pick_field(cfg, "Column", "column")

	if __typeof(__col_opt) == "Instance" then
		local __inst_col: Frame = __col_opt :: Frame
		local __side_label: string = if __inst_col == __right_col then "right" else "left"
		return __side_label, __inst_col
	end

	local __side_raw: any = nil
	if __type(__col_opt) == "number" then
		__side_raw = if __col_opt == 2 then "right" else "left"
	elseif __type(__col_opt) == "string" then
		__side_raw = __col_opt
	else
		__side_raw = __pick_field(cfg, "Side", "side") or "Left"
	end

	local __side: string = __string_lower(__tostring(__side_raw))
	if __side == "right" then
		return "right", __right_col
	elseif __side == "auto" then
		local __page_mod: any = __core.page
		local __picker: any = __page_mod.__next_column or __page_mod.next_column
		if __type(__picker) == "function" then
			local __picked: Frame = __picker(__left_col, __right_col)
			return if __picked == __right_col then "right" else "left", __picked
		end
	end
	return "left", __left_col
end

local function __create_module(tab: __tab_api, config: __module_config?): __module_api
	local __util: any = __core.util
	local __binds: any = __core.binds
	local __cfg: { [string]: any } = (config or {}) :: { [string]: any }
	local __tab_any: any = tab
	local __win: any = __tab_any.Window or __tab_any.window

	local __self: any = __setmetatable({}, __module_proto)

	local __title_raw: any = __pick_field(__cfg, "Title", "title", "Name", "name")
	local __title_str: string = if __title_raw ~= nil then __tostring(__title_raw) else "Module"
	local __desc_raw: any = __pick_field(__cfg, "Description", "description")
	local __desc_str: string = if __desc_raw ~= nil then __tostring(__desc_raw) else ""
	local __has_description: boolean = __desc_str ~= ""

	local __flag_raw: any = __pick_field(__cfg, "Flag", "flag")
	local __flag: string? = if __type(__flag_raw) == "string" and __flag_raw ~= "" then (__flag_raw :: string) else nil

	local __toggleable_opt: any = __pick_field(__cfg, "Toggleable", "toggleable")
	local __toggleable: boolean = (__toggleable_opt ~= false) and (__flag ~= nil)

	local __always_open_opt: any = __pick_field(__cfg, "AlwaysOpen", "always_open")
	local __always_open: boolean = (__always_open_opt == true) or (not __toggleable)

	local __expanded_opt: any = __pick_field(__cfg, "Expanded", "expanded")
	local __initial_expanded: boolean = __always_open or (__expanded_opt == true)

	local __keybind_opt: any = __pick_field(__cfg, "Keybind", "keybind")
	local __key_opt: any = __pick_field(__cfg, "Key", "key")
	if __key_opt == nil and (__typeof(__keybind_opt) == "EnumItem" or __type(__keybind_opt) == "string") then
		__key_opt = __keybind_opt
	end
	local __has_control_row: boolean = __toggleable
		and (__keybind_opt ~= false)
		and (__flag ~= nil)
		and (not __core.env.mobile)

	local __bell_opt: any = __pick_field(__cfg, "Notify", "notify", "Bell", "bell")
	local __has_bell: boolean = __toggleable and (__bell_opt == true) and (__flag ~= nil)

	local __rich_text: boolean = __pick_field(__cfg, "RichText", "rich_text") == true
	local __callback: ((state: boolean) -> ())? = __pick_field(__cfg, "Callback", "callback")

	local __header_top: number = __layout.header_top
	local __control_h: number = __layout.control_h
	local __header_height: number = if __has_control_row then (__header_top + __control_h) else __header_top
	local __control_y: number = if __has_control_row then (__header_top + __control_h / 2) else (__header_top / 2)

	local __text_inset: number = 26
	if __toggleable and not __has_control_row then
		__text_inset = 34 + (__has_bell and 23 or 0) + 25
	end

	local __side: string, __column: Frame = __resolve_column(__tab_any, __cfg)
	local __order_opt: any = __pick_field(__cfg, "Order", "order")
	local __card_layout_order: number = if __type(__order_opt) == "number"
		then (__order_opt :: number)
		else #__column:GetChildren()

	local __stripped_title: string = __string_gsub(__title_str, "<[^>]+>", "")
	local __keyword: string = __string_lower(__stripped_title .. " " .. __desc_str)
	local __options_list: { __controller } = {}

	__self.Tab = tab
	__self.tab = tab
	__self.Config = __cfg
	__self.config = __cfg
	__self.Title = __title_str
	__self.title = __title_str
	__self.Flag = __flag
	__self.flag = __flag
	__self.Side = __side
	__self.side = __side
	__self.Column = __column
	__self.column = __column
	__self.Toggleable = __toggleable
	__self.toggleable = __toggleable
	__self.AlwaysOpen = __always_open
	__self.always_open = __always_open
	__self.Enabled = false
	__self.enabled = false
	__self.Expanded = __initial_expanded
	__self.expanded = __initial_expanded
	__self.Order = 0
	__self.order = 0
	__self.LayoutOrder = __card_layout_order
	__self.layout_order = __card_layout_order
	__self.Keyword = __keyword
	__self.keyword = __keyword
	__self.Options = __options_list
	__self.options = __options_list

	local __mod_trans_raw: any = (__zenthra.Flags and __zenthra.Flags.gui_module_transparency)
		or (__win and (__win.ModuleTransparency or __win.module_transparency))
		or 0
	local __mod_trans: number = __math_clamp(__tonumber(__mod_trans_raw) or 0, 0, 1)
	local __card_transparency: number = __module_base_transparency + (1 - __module_base_transparency) * __mod_trans

	local __stroke: UIStroke = __util.__create("UIStroke", {
		Thickness = 1,
		Transparency = 0.3,
		ApplyStrokeMode = __enum.ApplyStrokeMode.Border,
	}) :: UIStroke

	local __card: Frame = __util.__create("Frame", {
		Name = "Module",
		Size = __u2(1, 0, 0, __header_height),
		AutomaticSize = __enum.AutomaticSize.None,
		BackgroundTransparency = __card_transparency,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		LayoutOrder = __card_layout_order,
		Parent = __column,
	}, {
		__util.__corner(10),
		__stroke,
		__util.__list(0),
	}) :: Frame
	__bind_theme(__card, "BackgroundColor3", "surface")
	__bind_theme_dynamic(__stroke, "Color", function(): Color3
		return if __self.Enabled == true then __theme_get("accent") else __theme_get("border")
	end, "border")

	__self.Frame = __card
	__self.frame = __card
	__self.Card = __card
	__self.card = __card
	__self.Stroke = __stroke
	__self.stroke = __stroke

	local __header: TextButton = __util.__create("TextButton", {
		Name = "Header",
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __header_height),
		BackgroundTransparency = 1,
		Parent = __card,
	}) :: TextButton
	__self.Header = __header
	__self.header = __header

	local __title_props: { [string]: any } = {
		Text = __title_str,
		TextSize = 13,
		TextXAlignment = __enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		AutoLocalize = false,
		RichText = __rich_text,
		TextTruncate = __enum.TextTruncate.AtEnd,
		Position = __u2(0, 13, 0, __has_description and 10 or 0),
		Size = __u2(1, -__text_inset, 0, __has_description and 15 or __header_top),
		Parent = __header,
	}
	if __util.__font ~= nil then
		__title_props.FontFace = __util.__font(__layout.weight.SemiBold)
	end
	local __title_label: TextLabel = __util.__create("TextLabel", __title_props) :: TextLabel
	__bind_theme_dynamic(__title_label, "TextColor3", function(): Color3
		return if (__self.Enabled == true or not __toggleable) then __theme_get("text") else __theme_get("sub_text")
	end, "text")

	if __has_description then
		__util.__label({
			Text = __desc_str,
			TextSize = 11,
			ColorKey = "muted",
			TextTruncate = __enum.TextTruncate.AtEnd,
			Position = __u2(0, 13, 0, 26),
			Size = __u2(1, -__text_inset, 0, 13),
			Parent = __header,
		})
	end

	local __body: Frame = __util.__create("Frame", {
		Name = "Body",
		Size = __u2(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Visible = false,
		LayoutOrder = 2,
		Parent = __card,
	}) :: Frame
	__self.Body = __body
	__self.body = __body

	local __content: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = __body,
	}, {
		__util.__padding(10, 13, 13, 13),
		__util.__list(9),
	}) :: Frame
	__self.Content = __content
	__self.content = __content

	local __list_layout: UIListLayout = __content:FindFirstChildOfClass("UIListLayout") :: UIListLayout

	local __divider: Frame = __util.__create("Frame", {
		Size = __u2(1, -26, 0, 1),
		Position = __u2(0, 13, 0, 0),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
		Parent = __body,
	}) :: Frame
	__bind_theme(__divider, "BackgroundColor3", "border")

	local function __content_height(): number
		local __scale_inst: any = __win and (__win.Scale or __win.scale) or nil
		local __scale: number = (__scale_inst ~= nil and __scale_inst.Scale) or 1
		local __root_scale: any = __win and (__win.RootScale or __win.root_scale) or nil
		if __root_scale ~= nil then
			__scale = __scale * __root_scale.Scale
		end
		local __inv_scale: number = __math_max(__scale, 0.01)
		local __raw_h: number = (__list_layout ~= nil and __list_layout.AbsoluteContentSize.Y or 0) / __inv_scale
		if __raw_h <= 0 then
			local __fallback_h: number = 0
			local __child_count: number = 0
			for _, __child in __ipairs(__content:GetChildren()) do
				if __child:IsA("GuiObject") and (__child :: GuiObject).Visible then
					__child_count += 1
					local __gui_child: GuiObject = __child :: GuiObject
					__fallback_h += __math_max(
						__gui_child.Size.Y.Offset,
						__gui_child.AbsoluteSize.Y / __inv_scale,
						__layout.row
					)
				end
			end
			if __child_count > 0 then
				__raw_h = __fallback_h + __math_max(0, __child_count - 1) * 9
			end
		end
		if __raw_h <= 0 then
			return 0
		end
		return __math_ceil(__raw_h + 23)
	end

	local __size_state: {
		last_h: number,
		queued: boolean,
		token: number,
		body_tw: Tween?,
		card_tw: Tween?,
	} = {
		last_h = 0,
		queued = false,
		token = 0,
		body_tw = nil,
		card_tw = nil,
	}

	local function __cancel_size_tweens(): ()
		if __size_state.body_tw ~= nil then
			__pcall(__size_state.body_tw.Cancel, __size_state.body_tw)
			__size_state.body_tw = nil
		end
		if __size_state.card_tw ~= nil then
			__pcall(__size_state.card_tw.Cancel, __size_state.card_tw)
			__size_state.card_tw = nil
		end
	end

	local function __apply_size(
		__height: number,
		__animate: boolean?,
		__hide_on_done: boolean,
		__tok: number,
		__dur: number
	): ()
		__size_state.last_h = __height
		local __target_body: UDim2 = __u2(1, 0, 0, __height)
		local __target_card: UDim2 = __u2(1, 0, 0, __header_height + __height)
		__cancel_size_tweens()

		if __animate == false then
			__body.Size = __target_body
			__body.Visible = not __hide_on_done
			__card.Size = __target_card
			return
		end

		if __hide_on_done then
			if __body.Size.Y.Offset <= 0 and __card.Size.Y.Offset <= __header_height then
				__body.Size = __target_body
				__body.Visible = false
				__card.Size = __target_card
				return
			end
		else
			__body.Visible = true
		end

		local __tw_b: Tween? = __util.__tween(__body, { Size = __target_body }, __dur)
		local __tw_c: Tween? = __util.__tween(__card, { Size = __target_card }, __dur)
		__size_state.body_tw = __tw_b
		__size_state.card_tw = __tw_c

		if __hide_on_done then
			local function __finalize_collapse(): ()
				if __size_state.token ~= __tok or __self.Expanded == true then
					return
				end
				__body.Visible = false
				__body.Size = __u2(1, 0, 0, 0)
				__card.Size = __u2(1, 0, 0, __header_height)
			end

			local __finish_tw: any = __tw_b or __tw_c
			if __finish_tw == nil then
				__finalize_collapse()
			elseif __finish_tw.Completed ~= nil then
				local __ps: any = __finish_tw.PlaybackState
				if __ps == __enum.PlaybackState.Completed or __ps == __enum.PlaybackState.Cancelled then
					__finalize_collapse()
				else
					local __once_fn: any = __finish_tw.Completed.Once
					if __type(__once_fn) == "function" then
						__once_fn(__finish_tw.Completed, __finalize_collapse)
					end
					__task_delay(__dur + 0.06, __finalize_collapse)
				end
			else
				__task_delay(__dur + 0.06, __finalize_collapse)
			end
		end
	end

	local function __resize(self: __module_api, animate: boolean?): ()
		local __s: any = self
		if __s.AlwaysOpen == true or __s.always_open == true then
			__s.Expanded = true
			__s.expanded = true
		end
		if not __s.Expanded then
			return
		end
		local __height: number = __content_height()
		if
			__body.Visible
			and __math_abs(__height - __size_state.last_h) < 1
			and __math_abs(__body.Size.Y.Offset - __height) < 1
			and __math_abs(__card.Size.Y.Offset - (__header_height + __height)) < 1
		then
			return
		end
		__size_state.token += 1
		__apply_size(__height, animate, false, __size_state.token, 0.3)
	end

	__self.Resize = __resize
	__self.resize = __resize

	__util.__connect(__list_layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
		if __size_state.queued then
			return
		end
		__size_state.queued = true
		__task_defer(function()
			__size_state.queued = false
			if __card.Parent ~= nil then
				__resize(__self, true)
			end
		end)
	end)

	local function __set_expanded_core(self: __module_api, state: boolean, animate: boolean?): ()
		local __s: any = self
		local __target_state: boolean = state == true
		if __s.AlwaysOpen == true or __s.always_open == true then
			__target_state = true
		end
		if #__content:GetChildren() <= 2 then
			__target_state = false
		end
		__s.Expanded = __target_state
		__s.expanded = __target_state

		local __height: number = if __target_state then __content_height() else 0
		local __hide_on_done: boolean = not __target_state
		if
			__body.Visible == (not __hide_on_done)
			and __math_abs(__height - __size_state.last_h) < 1
			and __math_abs(__body.Size.Y.Offset - __height) < 1
			and __math_abs(__card.Size.Y.Offset - (__header_height + __height)) < 1
		then
			return
		end
		__size_state.token += 1
		__apply_size(__height, animate, __hide_on_done, __size_state.token, 0.34)
	end

	local function __set_expanded(self: __module_api, state: boolean, animate: boolean?): ()
		local __s: any = self
		if __s.AlwaysOpen == true or __s.always_open == true then
			__set_expanded_core(self, true, animate)
			return
		end
		__set_expanded_core(self, state, animate)
	end

	__self.SetExpanded = __set_expanded
	__self.set_expanded = __set_expanded

	local __switch: Frame? = nil
	local __knob: Frame? = nil
	local __bell: any = nil

	if __toggleable then
		if __has_control_row then
			local __header_divider: Frame = __util.__create("Frame", {
				Position = __u2(0, 13, 0, __header_top),
				Size = __u2(1, -26, 0, 1),
				BackgroundTransparency = 0.6,
				BorderSizePixel = 0,
				Parent = __header,
			}) :: Frame
			__bind_theme(__header_divider, "BackgroundColor3", "border")
		end

		local __controls: Frame = __util.__create("Frame", {
			AnchorPoint = __v2(1, 0.5),
			Position = __u2(1, -13, 0, __control_y),
			Size = __u2_off(0, 20),
			AutomaticSize = __enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Parent = __header,
		}, { __util.__flex_row(9) }) :: Frame

		if __has_bell and __flag ~= nil then
			local __attach_bell: any = __binds.__attach_bell or __binds.attach_bell
			if __type(__attach_bell) == "function" then
				__bell = __attach_bell({
					Parent = __controls,
					LayoutOrder = 1,
					Flag = __flag,
					Size = 14,
				})
			end
		end

		local __switch_inst: Frame = __util.__create("Frame", {
			Size = __u2_off(34, 18),
			BackgroundTransparency = 0.45,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			Parent = __controls,
		}, {
			__pill_corner(),
			__util.__stroke("border", 1, 0.2),
		}) :: Frame
		__bind_theme_dynamic(__switch_inst, "BackgroundColor3", function(): Color3
			return if __self.Enabled == true then __theme_get("accent") else __theme_get("surface_alt")
		end, "surface_alt")
		__switch = __switch_inst

		local __knob_inst: Frame = __util.__create("Frame", {
			AnchorPoint = __v2(0, 0.5),
			Position = __u2(0, 3, 0.5, 0),
			Size = __u2_off(12, 12),
			BorderSizePixel = 0,
			Parent = __switch_inst,
		}, { __pill_corner() }) :: Frame
		__bind_theme_dynamic(__knob_inst, "BackgroundColor3", function(): Color3
			return if __self.Enabled == true then __theme_get("background") else __theme_get("muted")
		end, "muted")
		__knob = __knob_inst

		local __switch_hit: TextButton = __util.__create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			AnchorPoint = __v2(0.5, 0.5),
			Position = __u2_scl(0.5, 0.5),
			Size = __u2(1, __core.env.mobile and 24 or 12, 1, __core.env.mobile and 18 or 8),
			Parent = __switch_inst,
		}) :: TextButton

		__util.__connect(__switch_hit.MouseButton1Click, function()
			__self:SetEnabled(not __self.Enabled)
		end)
	end

	local function __set_enabled(
		self: __module_api,
		state: boolean,
		skip_callback: boolean?,
		instant: boolean?
	): ()
		local __next_state: boolean = state == true
		local __s: any = self
		__s.Enabled = __next_state
		__s.enabled = __next_state
		__set_flag(__flag, __next_state)

		local __is_instant: boolean = instant == true
		local __sw_bg: Color3 = __next_state and __theme_get("accent") or __theme_get("surface_alt")
		local __sw_tr: number = __next_state and 0.05 or 0.45
		local __knob_pos: UDim2 = __next_state and __u2(1, -15, 0.5, 0) or __u2(0, 3, 0.5, 0)
		local __knob_bg: Color3 = __next_state and __theme_get("background") or __theme_get("muted")
		local __stroke_col: Color3 = __next_state and __theme_get("accent") or __theme_get("border")
		local __stroke_tr: number = __next_state and 0.55 or 0.3
		local __title_col: Color3 = (__next_state or not __toggleable) and __theme_get("text") or __theme_get("sub_text")

		if __is_instant then
			if __switch ~= nil and __knob ~= nil then
				__switch.BackgroundColor3 = __sw_bg
				__switch.BackgroundTransparency = __sw_tr
				__knob.Position = __knob_pos
				__knob.BackgroundColor3 = __knob_bg
			end
			if __stroke ~= nil then
				__stroke.Color = __stroke_col
				__stroke.Transparency = __stroke_tr
			end
			__title_label.TextColor3 = __title_col
		else
			if __switch ~= nil and __knob ~= nil then
				__util.__tween(__switch, {
					BackgroundColor3 = __sw_bg,
					BackgroundTransparency = __sw_tr,
				}, 0.26)
				__util.__tween(__knob, {
					Position = __knob_pos,
					BackgroundColor3 = __knob_bg,
				}, 0.32)
			end
			if __stroke ~= nil then
				__util.__tween(__stroke, {
					Color = __stroke_col,
					Transparency = __stroke_tr,
				}, 0.3)
			end
			__util.__tween(__title_label, {
				TextColor3 = __title_col,
			}, 0.26)
		end

		if __toggleable then
			__set_expanded(self, true, not instant)
		end

		if not skip_callback then
			if __callback ~= nil then
				__task_spawn(__callback, __next_state)
			end
			if __bell ~= nil then
				local __announce_fn: any = __bell.announce or __bell.Announce
				if __type(__announce_fn) == "function" then
					__announce_fn(__title_str, __next_state)
				else
					local __is_on_fn: any = __bell.is_enabled or __bell.IsEnabled or __bell.is_on or __bell.IsOn
					if __type(__is_on_fn) == "function" and __is_on_fn() == true then
						local __notify: any = __core.notify
						local __push_fn: any = __notify.__push or __notify.push
						if __type(__push_fn) == "function" then
							__push_fn({
								Title = __title_str,
								Text = __next_state and "Enabled" or "Disabled",
								Type = __next_state and "success" or "info",
								Duration = 2.5,
							})
						end
					end
				end
			end
		end
	end

	local function __get_enabled(self: __module_api): boolean
		return (self :: any).Enabled == true
	end

	__self.SetEnabled = __set_enabled
	__self.set_enabled = __set_enabled
	__self.Get = __get_enabled
	__self.get = __get_enabled

	if __has_control_row and __flag ~= nil then
		if __key_opt ~= nil then
			local __key_store: string = __flag .. "__key"
			if __core.state.saved[__key_store] == nil then
				local __to_kc: any = __util.__to_key_code or __util.to_key_code
				local __resolved_key: any = if __type(__to_kc) == "function" then __to_kc(__key_opt) else __key_opt
				if __resolved_key ~= nil then
					__core.state.saved[__key_store] = __resolved_key
				end
			end
		end

		local __attach_kb: any = __binds.__attach_keybind or __binds.attach_keybind
		if __type(__attach_kb) == "function" then
			__attach_kb({
				Parent = __header,
				Host = __header,
				AnchorPoint = __v2(0, 0.5),
				Position = __u2(0, 13, 0, __control_y),
				Flag = __flag,
				Label = __title_str,
				MaxWidth = 84,
				OnPress = function()
					__set_enabled(__self, not __self.Enabled)
				end,
			})
		end
	end

	__util.__connect(__header.MouseButton1Click, function()
		if not __toggleable then
			return
		end
		__set_enabled(__self, not __self.Enabled)
	end)

	__util.__hover(__header, function()
		if __core.window.dragging == true then
			return
		end
		if not __self.Enabled and __stroke ~= nil then
			__util.__tween(__stroke, { Color = __theme_get("muted"), Transparency = 0.55 }, 0.18)
		end
		__util.__tween(__title_label, { TextColor3 = __theme_get("text") }, 0.18)
	end, function()
		if __core.window.dragging == true then
			return
		end
		if not __self.Enabled then
			if __stroke ~= nil then
				__util.__tween(__stroke, { Color = __theme_get("border"), Transparency = 0.3 }, 0.22)
			end
			if __toggleable then
				__util.__tween(__title_label, { TextColor3 = __theme_get("sub_text") }, 0.22)
			end
		end
	end)

	local __initial_state: boolean = __pick_field(__cfg, "Default", "default") == true
	if __flag ~= nil and __core.state.saved[__flag] ~= nil then
		__initial_state = __core.state.saved[__flag] == true
	end
	__set_enabled(__self, __initial_state, true, true)
	if __expanded_opt == true and not __self.Expanded then
		__set_expanded(__self, true, false)
	end
	if __self.Enabled and __callback ~= nil then
		__task_spawn(__callback, true)
	end

	local __tab_modules: { __module_api }? = __tab_any.Modules or __tab_any.modules
	if __type(__tab_modules) == "table" then
		__table_insert(__tab_modules :: { __module_api }, __self)
	end

	return __self :: __module_api
end

local __mod_factory: __module_factory = __core.module
local __mod_any: any = __mod_factory
__mod_any.__create = __create_module
__mod_any.create = __create_module
__mod_any.Create = __create_module

return __mod_factory
end

__modules["layout/page"] = function(): any
local __state: __state_bundle = __require("core/state")


type __page_handle = {
	root: Frame,
	Root: Frame,
	page: Frame,
	Page: Frame,
	scroller: ScrollingFrame,
	Scroller: ScrollingFrame,
	columns: { Frame },
	Columns: { Frame },
	left: Frame,
	Left: Frame,
	right: Frame,
	Right: Frame,
	next_column: (self: __page_handle?) -> Frame,
	NextColumn: (self: __page_handle?) -> Frame,
	add: (self_or_child: any, child_or_side: any?, side: string?) -> Frame,
	Add: (self_or_child: any, child_or_side: any?, side: string?) -> Frame,
}

local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __u2 = __ctor.u2
local __u2_scl = __ctor.u2_scl
local __u = __ctor.u
local __enum = __stdlib.enum
local __ipairs = __stdlib.ipairs
local __string_lower = __stdlib.string.lower
local __type = __stdlib.type
local __typeof = __stdlib.typeof

local function __bind_theme(inst: Instance, prop: string, key: string): ()
	local __util: any = __core.util
	if __util.__bind_theme ~= nil then
		__util.__bind_theme(inst, prop, key)
		return
	end
	local __theme: any = __core.theme
	if __theme.__bind ~= nil then
		__theme.__bind(inst, prop, key)
	elseif __theme.bind ~= nil then
		__theme.bind(inst, prop, key)
	end
end

local function __column_weight(column: Frame): number
	local __abs_y: number = column.AbsoluteSize.Y
	if __abs_y > 0 then
		return __abs_y
	end
	local __count: number = 0
	for _, __child in __ipairs(column:GetChildren()) do
		if __child:IsA("GuiObject") and (__child :: GuiObject).Visible then
			__count += 1
		end
	end
	return __count
end

local function __next_column(left: Frame, right: Frame): Frame
	if __column_weight(right) < __column_weight(left) then
		return right
	end
	return left
end

local function __add_to_columns(left: Frame, right: Frame, child: GuiObject, side: string?): Frame
	local __target: Frame
	if __type(side) == "string" then
		local __norm: string = __string_lower(side :: string)
		if __norm == "right" then
			__target = right
		elseif __norm == "left" then
			__target = left
		else
			__target = __next_column(left, right)
		end
	else
		__target = __next_column(left, right)
	end
	if __typeof(child) == "Instance" then
		child.Parent = __target
	end
	return __target
end

local function __create_page(parent: Instance?): (Frame, ScrollingFrame, Frame, Frame)
	local __util: any = __core.util

	local __page: Frame = __util.__create("Frame", {
		Name = "Page",
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = false,
		Parent = parent,
	}) :: Frame

	local __scroller: ScrollingFrame = __util.__create("ScrollingFrame", {
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = 0.45,
		AutomaticCanvasSize = __enum.AutomaticSize.Y,
		CanvasSize = __u2(),
		ScrollingDirection = __enum.ScrollingDirection.Y,
		TopImage = __core.assets.textures.scroll_bar,
		BottomImage = __core.assets.textures.scroll_bar,
		Parent = __page,
	}) :: ScrollingFrame
	__bind_theme(__scroller, "ScrollBarImageColor3", "muted")

	local __columns: Frame = __util.__create("Frame", {
		Size = __u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = __scroller,
	}, {
		__util.__padding(14, 16, 15, 10),
		__util.__create("UIListLayout", {
			Padding = __u(0, 12),
			FillDirection = __enum.FillDirection.Horizontal,
			SortOrder = __enum.SortOrder.LayoutOrder,
		}),
	}) :: Frame

	local function __make_column(order: number): Frame
		return __util.__create("Frame", {
			Name = "Column",
			Size = __u2(0.5, -6, 0, 0),
			AutomaticSize = __enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = order,
			Parent = __columns,
		}, { __util.__list(10) }) :: Frame
	end

	local __left: Frame = __make_column(1)
	local __right: Frame = __make_column(2)
	return __page, __scroller, __left, __right
end

local function __create_handle(parent: Instance?): __page_handle
	local __page, __scroller, __left, __right = __create_page(parent)
	local __columns_list: { Frame } = { __left, __right }
	local __handle: __page_handle

	local function __pick_next(_self: __page_handle?): Frame
		return __next_column(__left, __right)
	end

	local function __add_child(self_or_child: any, child_or_side: any?, side: string?): Frame
		if self_or_child == __handle then
			return __add_to_columns(__left, __right, child_or_side :: GuiObject, side)
		end
		return __add_to_columns(__left, __right, self_or_child :: GuiObject, child_or_side :: string?)
	end

	__handle = {
		root = __page,
		Root = __page,
		page = __page,
		Page = __page,
		scroller = __scroller,
		Scroller = __scroller,
		columns = __columns_list,
		Columns = __columns_list,
		left = __left,
		Left = __left,
		right = __right,
		Right = __right,
		next_column = __pick_next,
		NextColumn = __pick_next,
		add = __add_child,
		Add = __add_child,
	}

	return __handle
end

local __page_mod: __page_factory = __core.page
local __page_any: any = __page_mod
__page_any.__create = __create_page
__page_any.create = __create_page
__page_any.Create = __create_page
__page_any.__create_handle = __create_handle
__page_any.create_handle = __create_handle
__page_any.CreateHandle = __create_handle
__page_any.__next_column = __next_column
__page_any.next_column = __next_column
__page_any.NextColumn = __next_column
__page_any.__add = __add_to_columns
__page_any.add = __add_to_columns
__page_any.Add = __add_to_columns

return __page_mod
end

__modules["layout/tab"] = function(): any
local __state: __state_bundle = __require("core/state")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __layout: __layout_metrics = __core.layout

local __ctor = __rt.ctor
local __stdlib = __rt.stdlib
local __u2 = __ctor.u2
local __u2_off = __ctor.u2_off
local __u2_scl = __ctor.u2_scl
local __enum = __stdlib.enum
local __ipairs = __stdlib.ipairs
local __pcall = __stdlib.pcall
local __string_format = __stdlib.string.format
local __string_gsub = __stdlib.string.gsub
local __string_lower = __stdlib.string.lower
local __table_clone = __stdlib.table.clone
local __table_insert = __stdlib.table.insert
local __table_sort = __stdlib.table.sort
local __task_defer = __stdlib.task.defer
local __tostring = __stdlib.tostring
local __type = __stdlib.type

local __section_methods: { { string } } = {
	{ "Toggle", "toggle" },
	{ "Slider", "slider" },
	{ "Dropdown", "dropdown" },
	{ "Keybind", "keybind" },
	{ "Input", "input" },
	{ "Textbox", "textbox" },
	{ "TextBox", "text_box" },
	{ "Button", "button" },
	{ "Colorpicker", "colorpicker" },
	{ "ColorPicker", "color_picker" },
	{ "Paragraph", "paragraph" },
	{ "Divider", "divider" },
}

local function __slug(__raw: string): string
	local __out: string = __string_gsub(__string_lower(__raw), "[^%w_]", "_")
	return __out
end

local function __theme_get(key: string): Color3
	local __theme: any = __core.theme
	if __theme.__get ~= nil then
		return __theme.__get(key)
	end
	return __theme.palette[key]
end

local function __bind_theme_dynamic(
	inst: Instance,
	prop: string,
	resolve: () -> Color3,
	fallback_key: string
): ()
	local __theme: any = __core.theme
	local __dyn: any = __theme.__bind_dynamic or __theme.bind_dynamic
	if __dyn == nil then
		local __util: any = __core.util
		__dyn = __util.__bind_theme_dynamic or __util.bind_theme_dynamic
	end
	if __type(__dyn) == "function" then
		__dyn(inst, prop, resolve)
		return
	end
	local __util: any = __core.util
	if __util.__bind_theme ~= nil then
		__util.__bind_theme(inst, prop, fallback_key)
	elseif __theme.__bind ~= nil then
		__theme.__bind(inst, prop, fallback_key)
	elseif __theme.bind ~= nil then
		__theme.bind(inst, prop, fallback_key)
	end
end

local function __pick_field(cfg: { [string]: any }?, ...: string): any
	local __util: any = __core.util
	if __util.__pick ~= nil then
		return __util.__pick(cfg, ...)
	end
	if __type(cfg) ~= "table" then
		return nil
	end
	local __keys: { string } = { ... }
	for _, __k in __ipairs(__keys) do
		local __v: any = (cfg :: { [string]: any })[__k]
		if __v ~= nil then
			return __v
		end
	end
	return nil
end

local function __indicator_position(window: __window_api, tab: __tab_api): UDim2
	local __win: any = window
	local __tabs: { __tab_api }? = __win.Tabs or __win.tabs
	local __pad: number = __layout.tab_pad
	if __type(__tabs) ~= "table" then
		return __u2_off(__pad, __pad)
	end

	local __sorted: { __tab_api } = {}
	for _, __entry in __ipairs(__tabs :: { __tab_api }) do
		__table_insert(__sorted, __entry)
	end
	__table_sort(__sorted, function(a: __tab_api, b: __tab_api): boolean
		local __btn_a: any = (a :: any).Button or (a :: any).button
		local __btn_b: any = (b :: any).Button or (b :: any).button
		local __ord_a: number = (__btn_a ~= nil and __btn_a.LayoutOrder) or 0
		local __ord_b: number = (__btn_b ~= nil and __btn_b.LayoutOrder) or 0
		return __ord_a < __ord_b
	end)

	local __offset_y: number = __pad
	local __step: number = __layout.tab_h + __layout.tab_gap
	for _, __entry in __ipairs(__sorted) do
		if __entry == tab then
			return __u2_off(__pad, __offset_y)
		end
		__offset_y += __step
	end

	return __u2_off(__pad, __pad)
end

local function __slide_indicator(window: __window_api, tab: __tab_api, animate: boolean?): ()
	local __win: any = window
	local __indicator: Frame? = __win.Indicator or __win.indicator
	if __indicator == nil or tab == nil then
		return
	end

	local __util: any = __core.util
	local __target: UDim2 = __indicator_position(window, tab)
	__indicator.Visible = true
	__indicator.Size = __u2(1, -(__layout.tab_pad * 2), 0, __layout.tab_h)

	local __prev_tween: Tween? = __win.TabIndicatorTween or __win.tab_indicator_tween
	if __prev_tween ~= nil then
		__pcall(__prev_tween.Cancel, __prev_tween)
		__win.TabIndicatorTween = nil
		__win.tab_indicator_tween = nil
	end

	if not animate then
		__indicator.Position = __target
		return
	end

	local __tween: Tween? = __util.__tween(
		__indicator,
		{ Position = __target },
		__layout.tab_indicator_slide
	)
	__win.TabIndicatorTween = __tween
	__win.tab_indicator_tween = __tween
end

local function __create_tab(window: __window_api, config: __tab_config?): __tab_api
	local __util: any = __core.util
	local __page_factory: any = __core.page
	local __win: any = window
	local __cfg: { [string]: any } = (config or {}) :: { [string]: any }

	local __tabs: { __tab_api } = __win.Tabs or __win.tabs
	if __type(__tabs) ~= "table" then
		__tabs = {}
		__win.Tabs = __tabs
		__win.tabs = __tabs
	end

	local __title_raw: any = __pick_field(__cfg, "Title", "title", "Name", "name")
	local __title: string = if __title_raw ~= nil then __tostring(__title_raw) else "Tab"
	local __icon: any = __pick_field(__cfg, "Icon", "icon")
	local __internal: boolean = __pick_field(__cfg, "Internal", "internal") == true
	local __order_opt: any = __pick_field(__cfg, "LayoutOrder", "layout_order")
	local __on_select_raw: any = __pick_field(__cfg, "OnSelect", "on_select")
	local __on_select: ((tab: __tab_api) -> ())? = if __type(__on_select_raw) == "function"
		then __on_select_raw
		else nil
	local __index: number = #__tabs + 1
	local __layout_order: number = if __type(__order_opt) == "number"
		then (__order_opt :: number)
		else (__internal and 9999 or __index)
	local __modules: { __module_api } = {}

	local __tab_holder: Instance = __win.TabHolder or __win.tab_holder
	local __content_host: Instance = __win.Content or __win.content

	local __button: TextButton = __util.__create("TextButton", {
		Name = "Tab",
		Text = "",
		AutoButtonColor = false,
		Size = __u2(1, 0, 0, __layout.tab_h),
		BackgroundTransparency = 1,
		ZIndex = 2,
		LayoutOrder = __layout_order,
		Parent = __tab_holder,
	}) :: TextButton

	local __row: Frame = __util.__create("Frame", {
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		Parent = __button,
	}, {
		__util.__flex_row(9),
		__util.__padding(0, 0, 12, 12),
	}) :: Frame

	local __glyph: ImageLabel? = nil
	if __icon ~= nil and __icon ~= "" then
		__glyph = __util.__image({
			Image = __icon,
			Size = __u2_off(15, 15),
			ImageTransparency = 0.35,
			LayoutOrder = 1,
			Parent = __row,
		}) :: ImageLabel
	end

	local __text_props: { [string]: any } = {
		Text = __title,
		TextSize = 12.5,
		TextXAlignment = __enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		AutoLocalize = false,
		AutomaticSize = __enum.AutomaticSize.X,
		Size = __u2(0, 0, 1, 0),
		LayoutOrder = 2,
		Parent = __row,
	}
	if __util.__font ~= nil then
		__text_props.FontFace = __util.__font(__layout.weight.Medium)
	end
	local __text: TextLabel = __util.__create("TextLabel", __text_props) :: TextLabel

	local __page_ctor: any = __page_factory.__create or __page_factory.create
	local __page: Frame, __scroller: ScrollingFrame, __left: Frame, __right: Frame =
		__page_ctor(nil)

	local __self: any = {
		Window = window,
		window = window,
		Title = __title,
		title = __title,
		Modules = __modules,
		modules = __modules,
		Index = __index,
		index = __index,
		Internal = __internal,
		internal = __internal,
		OnSelect = __on_select,
		on_select = __on_select,
		Button = __button,
		button = __button,
		Glyph = __glyph,
		glyph = __glyph,
		Text = __text,
		text = __text,
		Page = __page,
		page = __page,
		Scroller = __scroller,
		scroller = __scroller,
		Left = __left,
		left = __left,
		Right = __right,
		right = __right,
	}

	if __glyph ~= nil then
		__bind_theme_dynamic(__glyph, "ImageColor3", function(): Color3
			local __active: any = __win.ActiveTab or __win.active_tab
			return if __active == __self then __theme_get("accent") else __theme_get("sub_text")
		end, "sub_text")
	end

	__bind_theme_dynamic(__text, "TextColor3", function(): Color3
		local __active: any = __win.ActiveTab or __win.active_tab
		return if __active == __self then __theme_get("text") else __theme_get("sub_text")
	end, "sub_text")

	local function __sync_indicator(self: __tab_api, animate: boolean?): ()
		local __active: any = __win.ActiveTab or __win.active_tab
		if __active ~= self then
			return
		end
		__slide_indicator(window, self, animate == true)
	end

	local function __select_tab(self: __tab_api, instant: boolean?): ()
		local __env_mod: any = __core.env
		if __env_mod ~= nil then
			local __cap_fn: any = __env_mod.__ensure_plugin_cap or __env_mod.ensure_plugin_cap
			if __type(__cap_fn) == "function" then
				__cap_fn(false)
			end
		end
		local __search_box: TextBox? = __win.SearchBox or __win.search_box
		if __search_box ~= nil and __search_box.Text ~= "" then
			__search_box.Text = ""
		end

		local __previous: any = __win.ActiveTab or __win.active_tab
		if __previous == self then
			if __page.Parent ~= __content_host then
				__page.Parent = __content_host
			end
			__page.Visible = true
			return
		end
		__win.ActiveTab = self
		__win.active_tab = self

		local __animate: boolean = instant ~= true

		if __previous ~= nil then
			local __prev_page: Frame? = __previous.Page or __previous.page
			local __prev_text: TextLabel? = __previous.Text or __previous.text
			local __prev_glyph: ImageLabel? = __previous.Glyph or __previous.glyph

			if __prev_page ~= nil then
				__prev_page.Visible = false
				__prev_page.Parent = nil
			end
			if __animate then
				if __prev_text ~= nil then
					__util.__tween(__prev_text, { TextColor3 = __theme_get("sub_text") }, 0.2)
				end
				if __prev_glyph ~= nil then
					__util.__tween(__prev_glyph, {
						ImageColor3 = __theme_get("sub_text"),
						ImageTransparency = 0.35,
					}, 0.2)
				end
			else
				if __prev_text ~= nil then
					__prev_text.TextColor3 = __theme_get("sub_text")
				end
				if __prev_glyph ~= nil then
					__prev_glyph.ImageColor3 = __theme_get("sub_text")
					__prev_glyph.ImageTransparency = 0.35
				end
			end
		end

		if __page.Parent ~= __content_host then
			__page.Parent = __content_host
		end
		__page.Visible = true
		if __animate then
			__page.Position = __u2_off(0, 8)
			__util.__tween(__page, { Position = __u2_off(0, 0) }, 0.22)
			__util.__tween(__text, { TextColor3 = __theme_get("text") }, 0.22)
			if __glyph ~= nil then
				__util.__tween(__glyph, {
					ImageColor3 = __theme_get("accent"),
					ImageTransparency = 0,
				}, 0.22)
			end
		else
			__page.Position = __u2_off(0, 0)
			__text.TextColor3 = __theme_get("text")
			if __glyph ~= nil then
				__glyph.ImageColor3 = __theme_get("accent")
				__glyph.ImageTransparency = 0
			end
		end

		__sync_indicator(self, __animate and __previous ~= nil)
		for _, __mod in __ipairs(__modules) do
			local __mod_any: any = __mod
			local __is_exp: boolean = __mod_any.Expanded == true or __mod_any.expanded == true
			local __is_ao: boolean = __mod_any.AlwaysOpen == true or __mod_any.always_open == true
			if __is_exp then
				local __res_fn: any = __mod_any.Resize or __mod_any.resize
				if __type(__res_fn) == "function" then
					__res_fn(__mod, false)
				end
			elseif __is_ao then
				local __set_exp: any = __mod_any.SetExpanded or __mod_any.set_expanded
				if __type(__set_exp) == "function" then
					__set_exp(__mod, true, false)
				end
			end
		end
		local __select_cb: any = __self.OnSelect or __self.on_select or __on_select
		if __type(__select_cb) == "function" then
			__pcall(__select_cb, self)
		end
	end

	local function __create_module(self: __tab_api, mod_config: __module_config?): __module_api
		local __mod_factory: any = __core.module
		local __ctor_fn: any = __mod_factory.__create or __mod_factory.create
		return __ctor_fn(self, mod_config or {})
	end

	local function __create_section(self: __tab_api, section_options: { [string]: any }?): { [string]: any }
		local __opts: { [string]: any } = if __type(section_options) == "table"
			then (section_options :: { [string]: any })
			else {}
		local __sec_title_raw: any = __pick_field(__opts, "Title", "title", "Name", "name")
		local __sec_title: string = if __sec_title_raw ~= nil then __tostring(__sec_title_raw) else "Section"
		local __sec_side: any = __pick_field(__opts, "Side", "side") or "Left"
		local __sec_col: any = __pick_field(__opts, "Column", "column")
		local __sec_toggleable: boolean = __pick_field(__opts, "Toggleable", "toggleable") == true
		local __sec_always_open: boolean = __pick_field(__opts, "AlwaysOpen", "always_open") ~= false
		local __auto_flag: boolean = __pick_field(__opts, "AutoFlag", "auto_flag") ~= false
		local __prefix_raw: any = __pick_field(__opts, "FlagPrefix", "flag_prefix")
			or __win.SectionFlagPrefix
			or __win.section_flag_prefix
		local __flag_prefix: string = if __type(__prefix_raw) == "string" and __prefix_raw ~= ""
			then __prefix_raw
			else "sec"
		local __sec_slug: string = __slug(__sec_title)

		local __mod_cfg: { [string]: any } = {
			Title = __sec_title,
			Side = __sec_side,
			Column = __sec_col,
			Toggleable = __sec_toggleable,
			AlwaysOpen = __sec_always_open,
		}
		local __mod: __module_api = __create_module(self, __mod_cfg :: any)
		local __mod_any: any = __mod

		local function __map_cfg(__raw_cfg: any): { [string]: any }
			local __mapped: { [string]: any } = if __type(__raw_cfg) == "table"
				then __table_clone(__raw_cfg)
				else {}
			if __mapped.Title == nil then
				local __n: any = __pick_field(__mapped, "title", "Name", "name")
				if __n ~= nil then
					__mapped.Title = __n
				end
			end
			if __mapped.MaxVisible == nil then
				local __mv: any = __pick_field(
					__mapped,
					"max_visible",
					"Maximum_options",
					"maximum_options",
					"MaximumOptions"
				)
				if __mv ~= nil then
					__mapped.MaxVisible = __mv
				end
			end
			if __auto_flag and __mapped.Flag == nil and __mapped.flag == nil and __mapped.Title ~= nil then
				__mapped.Flag = __string_format("%s_%s_%s", __flag_prefix, __sec_slug, __slug(__tostring(__mapped.Title)))
			end
			return __mapped
		end

		local __section: { [string]: any } = {
			Module = __mod,
			module = __mod,
		}

		for _, __pair in __ipairs(__section_methods) do
			local __pascal_name: string = __pair[1]
			local __snake_name: string = __pair[2]
			local __target_fn: any = __mod_any[__pascal_name] or __mod_any[__snake_name]
			if __type(__target_fn) == "function" then
				local function __wrapper(_sec: any, __cfg_arg: any): any
					return __target_fn(__mod, __map_cfg(__cfg_arg))
				end
				__section[__pascal_name] = __wrapper
				__section[__snake_name] = __wrapper
			end
		end

		local function __sec_label(_sec: any, __text_arg: any): any
			return __mod:Label(__text_arg)
		end
		__section.Label = __sec_label
		__section.label = __sec_label

		return __section
	end

	__self.Select = __select_tab
	__self.select = __select_tab
	__self.SyncIndicator = __sync_indicator
	__self.sync_indicator = __sync_indicator
	__self.Module = __create_module
	__self.module = __create_module
	__self.CreateModule = __create_module
	__self.create_module = __create_module
	__self.Section = __create_section
	__self.section = __create_section

	__util.__connect(__button.MouseButton1Click, function()
		__select_tab(__self)
	end)

	__util.__hover(__button, function()
		if __core.window.dragging == true then
			return
		end
		if (__win.ActiveTab or __win.active_tab) ~= __self then
			__util.__tween(__text, { TextColor3 = __theme_get("text") }, 0.16)
			if __glyph ~= nil then
				__util.__tween(__glyph, { ImageTransparency = 0.1 }, 0.16)
			end
		end
	end, function()
		if __core.window.dragging == true then
			return
		end
		if (__win.ActiveTab or __win.active_tab) ~= __self then
			__util.__tween(__text, { TextColor3 = __theme_get("sub_text") }, 0.2)
			if __glyph ~= nil then
				__util.__tween(__glyph, { ImageTransparency = 0.35 }, 0.2)
			end
		end
	end)

	__table_insert(__tabs, __self)

	local __current_active: any = __win.ActiveTab or __win.active_tab
	if not __internal
		and (__current_active == nil or __current_active.Internal == true or __current_active.internal == true)
	then
		__select_tab(__self, true)
	end

	__task_defer(function()
		if not __win._destroying and (__win.ActiveTab or __win.active_tab) == __self then
			__sync_indicator(__self, false)
		end
	end)

	return __self :: __tab_api
end

local __tab_mod: __tab_factory = __core.tab
local __tab_any: any = __tab_mod
__tab_any.__indicator_position = __indicator_position
__tab_any.indicator_position = __indicator_position
__tab_any.IndicatorPosition = __indicator_position
__tab_any.__slide_indicator = __slide_indicator
__tab_any.slide_indicator = __slide_indicator
__tab_any.SlideIndicator = __slide_indicator
__tab_any.__create = __create_tab
__tab_any.create = __create_tab
__tab_any.Create = __create_tab

return __tab_mod
end

__modules["media/media_manager"] = function(): any
local __state: __state_bundle = __require("core/state")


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
end

__modules["window/config_tab"] = function(): any
local __state: __state_bundle = __require("core/state")
__require("core/config")
__require("core/notify")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra
local __st = __rt.stdlib

local function __notify_user(__title: string, __text: string, __kind: string): ()
	local __notify_mod: any = __core.notify
	local __push: any = __notify_mod and (__notify_mod.__push or __notify_mod.push)
	if __st.type(__push) == "function" then
		__st.pcall(__push, {
			Title = __title,
			Text = __text,
			Type = __kind,
		})
	end
end

local function __selected_profile_name(): string
	local __cfg_mod: any = __core.config
	local __raw: any = __zenthra.Flags.cfg_selected_profile
	if __cfg_mod and __st.type(__cfg_mod.__sanitize_name) == "function" then
		return __cfg_mod.__sanitize_name(__raw)
	end
	if __st.type(__raw) == "table" then
		__raw = (__raw :: { any })[1]
	end
	return if __st.type(__raw) == "string" then (__raw :: string) else ""
end

local function __lists_equal(__a: { string }, __b: { string }): boolean
	local __na: number = #__a
	if __na ~= #__b then
		return false
	end
	for __i = 1, __na do
		if __a[__i] ~= __b[__i] then
			return false
		end
	end
	return true
end

local function __mount_config_tab(__win: __window_api, __preloaded_autoload: string?): __tab_api?
	local __tab_mod: any = __core.tab
	local __tab_create: any = __tab_mod and (__tab_mod.__create or __tab_mod.create)
	if __st.type(__tab_create) ~= "function" then
		return nil
	end

	local __cfg_mod: any = __core.config
	local __win_any: any = __win
	local __cfg_tab: __tab_api = __tab_create(__win, {
		Title = "Configs",
		Icon = "folder",
		Internal = true,
		LayoutOrder = 9998,
	})
	__win_any.ConfigTab = __cfg_tab
	__win_any.config_tab = __cfg_tab
	__win_any.ConfigsTab = __cfg_tab
	__win_any.configs_tab = __cfg_tab

	local __profiles_mod: __module_api = __cfg_tab:Module({
		Title = "Config Profiles",
		Description = "Save, load and manage local configs",
		Side = "Left",
		Toggleable = false,
	})

	local __share_mod: __module_api = __cfg_tab:Module({
		Title = "Share & Clipboard",
		Description = "Export or import configs to share with friends",
		Side = "Right",
		Toggleable = false,
	})

	__profiles_mod:Input({
		Title = "Config Name",
		Flag = "cfg_new_name",
		Default = "",
		Placeholder = "e.g. legit, tournament, main",
	})

	local __initial_profiles: { string } = if __cfg_mod and __st.type(__cfg_mod.__list_profiles) == "function"
		then __cfg_mod.__list_profiles()
		else { "None" }
	local __initial_selected: string = if __st.type(__preloaded_autoload) == "string" and __preloaded_autoload ~= ""
		then (__preloaded_autoload :: string)
		else "None"

	local __profile_dropdown: __controller = __profiles_mod:Dropdown({
		Title = "Saved Configs",
		Flag = "cfg_selected_profile",
		Options = __initial_profiles,
		Default = __initial_selected,
		MaxVisible = 8,
		Multi = false,
	})

	local function __current_autoload(): string
		if __cfg_mod and __st.type(__cfg_mod.__get_autoload) == "function" then
			return __cfg_mod.__get_autoload()
		end
		return "None"
	end

	local __initial_autoload_text: string = "Current: " .. __current_autoload()
	local __autoload_info: __controller = __profiles_mod:Paragraph({
		Title = "Auto-Load Profile",
		Text = __initial_autoload_text,
	})

	local __last_profiles: { string } = __initial_profiles
	local __last_autoload_text: string = __initial_autoload_text

	local function __refresh_ui(__select_name: string?): ()
		local __list: { string } = if __cfg_mod and __st.type(__cfg_mod.__list_profiles) == "function"
			then __cfg_mod.__list_profiles()
			else { "None" }
		local __opt_dd: any = __zenthra.Options.cfg_selected_profile
		if not __lists_equal(__list, __last_profiles) then
			__last_profiles = __list
			local __set_opts = __profile_dropdown.SetOptions or __profile_dropdown.set_options
			if __st.type(__set_opts) == "function" then
				__st.pcall(__set_opts, __profile_dropdown, __list)
			end
			if __opt_dd ~= nil and __opt_dd ~= __profile_dropdown then
				local __opt_set_opts = __opt_dd.SetOptions or __opt_dd.set_options
				if __st.type(__opt_set_opts) == "function" then
					__st.pcall(__opt_set_opts, __opt_dd, __list)
				end
			end
		end
		if __st.type(__select_name) == "string" and __select_name ~= "" then
			__zenthra.Flags.cfg_selected_profile = __select_name
			local __set_val = __profile_dropdown.Set or __profile_dropdown.set
			if __st.type(__set_val) == "function" then
				__st.pcall(__set_val, __profile_dropdown, __select_name, true)
			end
			if __opt_dd ~= nil and __opt_dd ~= __profile_dropdown then
				local __opt_set_val = __opt_dd.Set or __opt_dd.set
				if __st.type(__opt_set_val) == "function" then
					__st.pcall(__opt_set_val, __opt_dd, __select_name, true)
				end
			end
		end
		local __next_autoload_text: string = "Current: " .. __current_autoload()
		if __next_autoload_text ~= __last_autoload_text then
			__last_autoload_text = __next_autoload_text
			local __set_para = __autoload_info.Set or __autoload_info.set
			if __st.type(__set_para) == "function" then
				__st.pcall(__set_para, __autoload_info, __next_autoload_text)
			end
		end
	end

	local function __win_refresh(__first: any, __second: any?): ()
		local __target: any = if __first == __win then __second else __first
		__refresh_ui(if __st.type(__target) == "string" then (__target :: string) else nil)
	end
	__win_any.RefreshConfigs = __win_refresh
	__win_any.refresh_configs = __win_refresh

	local __tab_any: any = __cfg_tab
	__tab_any.OnSelect = function()
		__refresh_ui(nil)
	end
	__tab_any.on_select = __tab_any.OnSelect

	__profiles_mod:Button({
		Title = "Create / Save Config",
		Callback = function()
			local __ok: boolean, __res: any = __cfg_mod.__save_profile(__zenthra.Flags.cfg_new_name or "")
			if not __ok then
				__notify_user("Configs", __st.tostring(__res), "error")
				return
			end
			local __saved_name: string = __st.tostring(__res)
			__refresh_ui(__saved_name)
			__notify_user("Configs", "Saved config '" .. __saved_name .. "'.", "success")
		end,
	})

	__profiles_mod:Button({
		Title = "Load Selected Config",
		Callback = function()
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				__notify_user("Configs", "Select a saved config first.", "error")
				return
			end
			local __ok: boolean, __res: any = __cfg_mod.__load_profile(__selected)
			if not __ok then
				local __msg: string = __st.tostring(__res)
				__notify_user("Configs", __msg, "error")
				if __st.string.find(__msg, "not found", 1, true) ~= nil then
					__refresh_ui("None")
				end
				return
			end
			__notify_user("Configs", "Loaded '" .. __selected .. "' (" .. __st.tostring(__res) .. " settings).", "success")
		end,
	})

	__profiles_mod:Button({
		Title = "Overwrite Selected Config",
		Callback = function()
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				__notify_user("Configs", "Select a saved config to overwrite.", "error")
				return
			end
			local __ok: boolean, __res: any = __cfg_mod.__save_profile(__selected)
			if not __ok then
				__notify_user("Configs", "Failed to overwrite: " .. __st.tostring(__res), "error")
				return
			end
			__refresh_ui(__selected)
			__notify_user("Configs", "Updated config '" .. __selected .. "'.", "success")
		end,
	})

	local __pending_delete: string? = nil
	__profiles_mod:Button({
		Title = "Delete Selected Config",
		Callback = function()
			if __rt.exec.delfile == nil then
				__notify_user("Configs", "Executor does not support delfile.", "error")
				return
			end
			if not __core.config.enabled then
				__notify_user("Configs", "Config saving is disabled.", "error")
				return
			end
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				__pending_delete = nil
				__notify_user("Configs", "Select a saved config first.", "error")
				return
			end
			if __pending_delete ~= __selected then
				__pending_delete = __selected
				__notify_user("Configs", "Click again to delete '" .. __selected .. "'.", "warning")
				__st.task.delay(5, function()
					if __pending_delete == __selected then
						__pending_delete = nil
					end
				end)
				return
			end
			__pending_delete = nil
			local __ok: boolean, __res: any = __cfg_mod.__delete_profile(__selected)
			if not __ok then
				__notify_user("Configs", __st.tostring(__res), "error")
				return
			end
			__refresh_ui("None")
			__notify_user("Configs", "Deleted config '" .. __selected .. "'.", "info")
		end,
	})

	__profiles_mod:Button({
		Title = "Set Selected as Auto-Load",
		Callback = function()
			local __selected: string = __selected_profile_name()
			if __selected == "" or __st.string.lower(__selected) == "none" then
				local __ok: boolean, __res: any = __cfg_mod.__clear_autoload()
				if not __ok then
					__notify_user("Configs", __st.tostring(__res), "error")
					return
				end
				__refresh_ui(nil)
				__notify_user("Configs", "Cleared Auto-Load config.", "info")
				return
			end
			local __ok: boolean, __res: any = __cfg_mod.__set_autoload(__selected)
			if not __ok then
				__notify_user("Configs", __st.tostring(__res), "error")
				return
			end
			__refresh_ui(__selected)
			__notify_user("Configs", "Set '" .. __selected .. "' as Auto-Load.", "success")
		end,
	})

	__profiles_mod:Button({
		Title = "Refresh Config List",
		Callback = function()
			__refresh_ui(nil)
			__notify_user("Configs", "Config list refreshed.", "info")
		end,
	})

	__share_mod:Dropdown({
		Title = "Export Format",
		Flag = "cfg_export_format",
		Options = { "Share Code (ZENTHRA_CFG)", "Raw JSON" },
		Default = "Share Code (ZENTHRA_CFG)",
		MaxVisible = 2,
		Multi = false,
	})

	__share_mod:Button({
		Title = "Export Config to Clipboard",
		Callback = function()
			local __fmt: any = __zenthra.Flags.cfg_export_format
			local __ok: boolean, __res: any = __cfg_mod.__export_clipboard(
				if __st.type(__fmt) == "string" then (__fmt :: string) else "Share Code (ZENTHRA_CFG)"
			)
			if not __ok then
				__notify_user("Share Config", __st.tostring(__res), "error")
				return
			end
			__notify_user("Share Config", "Config copied to clipboard! Share it anywhere.", "success")
		end,
	})

	__share_mod:Paragraph({
		Title = "Import Shared Config",
		Text = "",
	})
	__share_mod:Divider()

	__share_mod:Input({
		Title = "Config Code / JSON",
		Flag = "cfg_import_code",
		Default = "",
		Placeholder = "Paste ZENTHRA_CFG:... or JSON here",
	})

	__share_mod:Button({
		Title = "Import from Code Box",
		Callback = function()
			local __ok: boolean, __res: any = __cfg_mod.__import_string(__zenthra.Flags.cfg_import_code or "")
			if not __ok then
				__notify_user("Import Config", __st.tostring(__res), "error")
				return
			end
			__notify_user("Import Config", "Imported and applied " .. __st.tostring(__res) .. " settings!", "success")
		end,
	})

	__share_mod:Button({
		Title = "Import from Clipboard",
		Callback = function()
			local __ok: boolean, __res: any = __cfg_mod.__import_clipboard(__zenthra.Flags.cfg_import_code)
			if not __ok then
				__notify_user("Import Config", __st.tostring(__res), "error")
				return
			end
			__notify_user(
				"Import Config",
				"Imported from clipboard (" .. __st.tostring(__res) .. " settings)!",
				"success"
			)
		end,
	})

	__st.task.defer(function()
		if __win_any._destroying then
			return
		end
		local __auto_name: string = __current_autoload()
		if __auto_name == "" or __auto_name == "None" then
			return
		end
		if __auto_name == __preloaded_autoload then
			__refresh_ui(__auto_name)
			if __cfg_mod and __st.type(__cfg_mod.__save) == "function" then
				__st.pcall(__cfg_mod.__save)
			end
			return
		end
		local __ok: boolean = __cfg_mod.__load_profile(__auto_name)
		if __ok then
			__refresh_ui(__auto_name)
		end
	end)

	return __cfg_tab
end

__core.window.__mount_config_tab = __mount_config_tab
__core.window.mount_config_tab = __mount_config_tab

return __mount_config_tab
end

__modules["window/window"] = function(): any
local __state: __state_bundle = __require("core/state")


local __rt: __runtime = __state.rt
local __core: __core_bus = __state.core
local __zenthra: __zenthra_api = __state.zenthra

local __GUI_CHARS: string = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
local __REST_SCALE: number = 0.94
local __KEYBIND_LIST_W: number = 194
local __MODULE_BASE_TRANSPARENCY: number = 0.15
local __SIDEBAR_BASE_TRANSPARENCY: number = 0.35

local __h: { [string]: any } = {}

function __h.pick(__cfg: { [string]: any }?, ...: string): any
	local __util: any = __core.util
	if __util and __rt.stdlib.type(__util.__pick) == "function" then
		return __util.__pick(__cfg, ...)
	end
	if __rt.stdlib.type(__cfg) ~= "table" then
		return nil
	end
	local __count: number = __rt.stdlib.select("#", ...)
	for __idx = 1, __count do
		local __key: string = __rt.stdlib.select(__idx, ...)
		local __val: any = (__cfg :: { [string]: any })[__key]
		if __val ~= nil then
			return __val
		end
	end
	return nil
end

function __h.theme_color(__key: string): Color3
	local __theme_mod: any = __core.theme
	if __theme_mod and __rt.stdlib.type(__theme_mod.__get) == "function" then
		local __c: any = __theme_mod.__get(__key)
		if __rt.stdlib.typeof(__c) == "Color3" then
			return __c
		end
	end
	local __palette: any = __core.theme.palette
	local __alias: string? = __core.theme.key_aliases[__key]
	local __resolved: any = __palette[__alias or __key]
	if __rt.stdlib.typeof(__resolved) == "Color3" then
		return __resolved
	end
	return __rt.ctor.c3_rgb(246, 246, 249)
end

function __h.bind_theme(__inst: Instance, __prop: string, __key: string): ()
	local __util: any = __core.util
	if __util and __rt.stdlib.type(__util.__bind_theme) == "function" then
		__util.__bind_theme(__inst, __prop, __key)
		return
	end
	local __theme_mod: any = __core.theme
	if __theme_mod and __rt.stdlib.type(__theme_mod.__bind) == "function" then
		__theme_mod.__bind(__inst, __prop, __key)
		return
	end
	if __theme_mod and __rt.stdlib.type(__theme_mod.bind) == "function" then
		__theme_mod.bind(__inst, __prop, __key)
	end
end

function __h.random_name(): string
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__random_name) == "function" then
		return __env.__random_name()
	end
	if __env and __rt.stdlib.type(__env.random_name) == "function" then
		return __env.random_name()
	end
	local __n: number = __rt.stdlib.math.random(9, 15)
	local __parts: { string } = __rt.stdlib.table.create(__n)
	local __len: number = #__GUI_CHARS
	for __idx = 1, __n do
		local __pick_i: number = __rt.stdlib.math.random(1, __len)
		__parts[__idx] = __rt.stdlib.string.sub(__GUI_CHARS, __pick_i, __pick_i)
	end
	return __rt.stdlib.table.concat(__parts)
end

function __h.adopt_gui(__gui: ScreenGui): ScreenGui
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__adopt) == "function" then
		return __env.__adopt(__gui)
	end
	if __env and __rt.stdlib.type(__env.adopt) == "function" then
		return __env.adopt(__gui)
	end
	if __env and __rt.stdlib.type(__env.__registry) == "function" then
		local __reg: { Instance } = __env.__registry()
		__rt.stdlib.table.insert(__reg, __gui)
	end
	return __gui
end

function __h.ensure_plugin_cap(__force_flip: boolean?): ()
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__ensure_plugin_cap) == "function" then
		__env.__ensure_plugin_cap(__force_flip)
	elseif __env and __rt.stdlib.type(__env.ensure_plugin_cap) == "function" then
		__env.ensure_plugin_cap(__force_flip)
	end
end

function __h.promote_gui(__gui: ScreenGui, __order: number): ()
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__promote_gui) == "function" then
		__env.__promote_gui(__gui, __order)
	elseif __env and __rt.stdlib.type(__env.promote_gui) == "function" then
		__env.promote_gui(__gui, __order)
	end
end

function __h.prune_registry(__gui: Instance?): ()
	local __env: any = __core.env
	if __env and __rt.stdlib.type(__env.__prune_registry) == "function" then
		__env.__prune_registry(__gui)
	elseif __env and __rt.stdlib.type(__env.prune_registry) == "function" then
		__env.prune_registry(__gui)
	end
end

function __h.get_notify_gui(): ScreenGui?
	return __core.notify.gui or __core.env.notify_gui
end

function __h.get_notify_scale(): UIScale?
	return __core.notify.scale
end

function __h.get_genv(): { [string]: any }?
	if __rt.exec.getgenv ~= nil then
		local __ok: boolean, __env: any = __rt.stdlib.pcall(__rt.exec.getgenv)
		if __ok and __rt.stdlib.type(__env) == "table" then
			return __env
		end
	end
	return nil
end

function __h.random_name(): string
	local __env: any = __core.env
	local __fn: any = __env and (__env.__random_name or __env.random_name) or nil
	if __rt.stdlib.type(__fn) == "function" then
		local __ok: boolean, __res: any = __rt.stdlib.pcall(__fn)
		if __ok and __rt.stdlib.type(__res) == "string" and __res ~= "" then
			return __res :: string
		end
	end
	return "F" .. __rt.stdlib.tostring(__rt.stdlib.math.random(100000, 999999))
end

function __h.run_cleanup_key(__key_name: string?): ()
	local __st = __rt.stdlib
	if __st.type(__key_name) ~= "string" or __key_name == "" then
		return
	end
	local __genv: { [string]: any }? = __h.get_genv()
	local __genv_fn: any = nil
	if __genv ~= nil then
		__genv_fn = __st.rawget(__genv, __key_name)
		if __genv_fn ~= nil then
			__st.rawset(__genv, __key_name, nil)
		end
		if __st.type(__genv_fn) == "function" then
			__st.pcall(__genv_fn)
		end
		return
	end
	local __g_table: any = _G
	local __g_fn: any = nil
	if __st.type(__g_table) == "table" then
		__g_fn = __st.rawget(__g_table, __key_name)
		if __g_fn ~= nil then
			__st.rawset(__g_table, __key_name, nil)
		end
	end
	if __st.type(__g_fn) == "function" then
		__st.pcall(__g_fn)
	end
end

function __h.call_media(__method_internal: string, __method_pascal: string, ...: any): ...any
	local __media: any = __core.media or __zenthra.Media
	if __rt.stdlib.type(__media) ~= "table" then
		return nil
	end
	local __fn: any = __media[__method_internal] or __media[__method_pascal]
	if __rt.stdlib.type(__fn) == "function" then
		return __fn(...)
	end
	return nil
end

function __h.bind_game_cursor(__screen: ScreenGui): ()
	local __env: any = __core.env
	if __env == nil then
		return
	end
	local __fn: any = __env.__bind_game_cursor or __env.bind_game_cursor or __env.BindGameCursor
	if __rt.stdlib.type(__fn) == "function" then
		__rt.stdlib.pcall(__fn, __screen)
	end
end

function __h.set_cursor_active(__active: boolean): ()
	local __env: any = __core.env
	if __env == nil then
		return
	end
	local __fn: any = __env.__set_cursor_active or __env.set_cursor_active
	if __rt.stdlib.type(__fn) == "function" then
		__rt.stdlib.pcall(__fn, __active)
	end
end

function __h.prune_theme_roots(__roots: { Instance }): ()
	local __st = __rt.stdlib
	local __theme_mod: any = __core.theme
	if __theme_mod and __st.type(__theme_mod.__prune_roots) == "function" then
		__st.pcall(__theme_mod.__prune_roots, __roots)
		return
	end
	local __bindings = __core.state.theme_bindings
	for __idx = #__bindings, 1, -1 do
		local __entry = __bindings[__idx]
		local __inst: any = __entry and __entry.instance
		if __st.typeof(__inst) ~= "Instance" then
			__st.table.remove(__bindings, __idx)
		else
			local __matched: boolean = false
			for _, __root_inst: Instance in __st.ipairs(__roots) do
				if __inst == __root_inst then
					__matched = true
					break
				end
				local __ok_d: boolean, __is_d: any = __st.pcall(__inst.IsDescendantOf, __inst, __root_inst)
				if __ok_d and __is_d == true then
					__matched = true
					break
				end
			end
			if __matched then
				__st.table.remove(__bindings, __idx)
			end
		end
	end
end

function __h.is_pointer_over(__holder: Frame, __pos: any): boolean
	if __holder.Parent == nil or not __holder.Visible or __pos == nil then
		return false
	end
	local __p: Vector2 = __holder.AbsolutePosition
	local __s: Vector2 = __holder.AbsoluteSize
	return __pos.X >= __p.X
		and __pos.X <= (__p.X + __s.X)
		and __pos.Y >= __p.Y
		and __pos.Y <= (__p.Y + __s.Y)
end

function __h.disconnect_list(__conns: { RBXScriptConnection }): ()
	for __idx = #__conns, 1, -1 do
		local __c: RBXScriptConnection = __conns[__idx]
		__rt.stdlib.pcall(__c.Disconnect, __c)
		__conns[__idx] = nil :: any
	end
end

function __h.load_window_config(__win: any, _opts: any?): any
	local __st = __rt.stdlib
	__win._ConfigLoading = true
	for __flag: string, __val: any in __st.pairs(__core.state.saved) do
		__zenthra.Flags[__flag] = __val
		local __ctrl: any = __zenthra.Options[__flag]
		if __ctrl ~= nil then
			local __set_fn: any = __ctrl.Set or __ctrl.set
			if __st.type(__set_fn) == "function" then
				__st.pcall(__set_fn, __ctrl, __val, false, true)
			end
			local __ctrl_type: any = __ctrl.Type or __ctrl.type
			if __ctrl_type == "Colorpicker" then
				local __rb_saved: any = __core.state.saved[__flag .. "__rainbow"]
				local __set_rb: any = __ctrl.SetRainbow or __ctrl.set_rainbow
				if __rb_saved ~= nil and __st.type(__set_rb) == "function" then
					__st.pcall(__set_rb, __ctrl, __rb_saved == true)
				end
			end
		end
	end
	if __st.type(__win.Tabs) == "table" then
		for _, __tab_entry: any in __st.ipairs(__win.Tabs) do
			local __mods: any = __tab_entry.Modules or __tab_entry.modules
			if __st.type(__mods) == "table" then
				for _, __mod: any in __st.ipairs(__mods) do
					local __mod_flag: any = __mod.Flag or __mod.flag
					local __set_en: any = __mod.SetEnabled or __mod.set_enabled
					if
						__st.type(__mod_flag) == "string"
						and __st.type(__set_en) == "function"
						and __core.state.saved[__mod_flag] ~= nil
					then
						__st.pcall(__set_en, __mod, __core.state.saved[__mod_flag] == true, false, true)
					end
				end
			end
		end
	end
	__win._ConfigLoading = false
	local __on_loaded: any = __win.OnConfigLoaded or __win.on_config_loaded
	if __st.type(__on_loaded) == "function" then
		__st.pcall(__on_loaded)
	end
	return __win
end

local function __open(__raw_config: __window_config?): __window_api
	local __ctor = __rt.ctor
	local __stdlib = __rt.stdlib
	local __svc = __rt.svc
	local __layout = __core.layout
	local __util: any = __core.util
	local __theme_mod: any = __core.theme
	local __config_mod: any = __core.config
	local __notify_mod: any = __core.notify
	local __binds_mod: any = __core.binds
	local __enum = __stdlib.enum

	__h.ensure_plugin_cap(false)

	local __cfg: { [string]: any } = if __stdlib.type(__raw_config) == "table" then (__raw_config :: any) else {}

	local __cfg_folder: any = __h.pick(__cfg, "ConfigFolder", "config_folder")
	local __cfg_name: any = __h.pick(__cfg, "ConfigName", "config_name")
	local __preloaded_autoload: string? = nil
	if __cfg_folder == false then
		if __config_mod ~= nil then
			__config_mod.enabled = false
		end
	else
		local __folder_str: string = if __stdlib.type(__cfg_folder) == "string" and __cfg_folder ~= ""
			then __cfg_folder
			else "Zenthra"
		local __name_str: string = if __stdlib.type(__cfg_name) == "string" and __cfg_name ~= ""
			then __cfg_name
			else "config"
		if __config_mod and __stdlib.type(__config_mod.__setup) == "function" then
			__config_mod.__setup(__folder_str, __name_str)
		end
		local __loaded: any = if __config_mod and __stdlib.type(__config_mod.__load) == "function"
			then __config_mod.__load()
			else {}
		__core.state.saved = if __stdlib.type(__loaded) == "table" then __loaded else {}
		if
			__config_mod
			and __stdlib.type(__config_mod.__get_autoload) == "function"
			and __stdlib.type(__config_mod.__read_profile_raw) == "function"
			and __stdlib.type(__config_mod.__decode_value) == "function"
		then
			local __auto_name: string = __config_mod.__get_autoload()
			if __auto_name ~= "" and __auto_name ~= "None" then
				local __raw_auto: { [string]: any }? = __config_mod.__read_profile_raw(__auto_name)
				if __raw_auto ~= nil then
					local __is_ign: any = __config_mod.__is_ignored_flag
					for __a_flag: string, __a_val: any in __stdlib.pairs(__raw_auto) do
						if
							__stdlib.type(__a_flag) == "string"
							and (not __is_ign or not __is_ign(__a_flag))
						then
							local __ok_dec: boolean, __dec_val: any = __stdlib.pcall(__config_mod.__decode_value, __a_val)
							if __ok_dec and __dec_val ~= nil then
								__core.state.saved[__a_flag] = __dec_val
							end
						end
					end
					__preloaded_autoload = __auto_name
				end
			end
		end
		for __flag: string, __val: any in __stdlib.pairs(__core.state.saved) do
			__zenthra.Flags[__flag] = __val
		end
		local __saved_notify_pos: any = __core.state.saved.zenthra_notify_position
		if
			__stdlib.type(__saved_notify_pos) == "string"
			and __notify_mod
			and __stdlib.type(__notify_mod.__set_position) == "function"
		then
			__notify_mod.__set_position(__saved_notify_pos)
		end
	end

	local __cfg_media_folder: any = __h.pick(__cfg, "MediaFolder", "media_folder")
	if __stdlib.type(__cfg_media_folder) == "string" and __cfg_media_folder ~= "" then
		__zenthra.MediaFolder = __cfg_media_folder
		__zenthra.media_folder = __cfg_media_folder
	end

	local __cfg_sheet_url: any = __h.pick(__cfg, "SheetApiUrl", "sheet_api_url")
	if __stdlib.type(__cfg_sheet_url) == "string" and __cfg_sheet_url ~= "" then
		__zenthra.SheetApiUrl = __cfg_sheet_url
		__zenthra.sheet_api_url = __cfg_sheet_url
	end

	local __win: any = {}
	local __tabs_list: { __tab_api } = {}
	__win.Tabs = __tabs_list
	__win.tabs = __tabs_list
	__win.ActiveTab = nil
	__win.active_tab = nil
	__win.Open = true
	__win.open = true

	local __raw_toggle_key: any = __h.pick(__cfg, "ToggleKey", "toggle_key", "Keybind", "keybind")
	local __resolved_toggle_key: EnumItem? = nil
	if __stdlib.typeof(__raw_toggle_key) == "EnumItem" then
		__resolved_toggle_key = __raw_toggle_key
	elseif __raw_toggle_key ~= nil and __stdlib.type(__util.__to_key_code) == "function" then
		__resolved_toggle_key = __util.__to_key_code(__raw_toggle_key)
	end
	local __tracked_toggle_key: EnumItem = __resolved_toggle_key or __enum.KeyCode.RightShift
	__win.ToggleKey = __tracked_toggle_key
	__win.toggle_key = __tracked_toggle_key
	__win.Keybind = __tracked_toggle_key
	__win.keybind = __tracked_toggle_key

	local __cfg_auto_save: boolean = __h.pick(__cfg, "AutoSave", "auto_save") ~= false
	__win.AutoSave = __cfg_auto_save
	__win.auto_save = __cfg_auto_save
	__win._ConfigLoading = false
	local __cfg_on_loaded: any = __h.pick(__cfg, "OnConfigLoaded", "on_config_loaded")
	local __initial_on_loaded: (() -> ())? = if __stdlib.type(__cfg_on_loaded) == "function"
		then __cfg_on_loaded
		else nil
	__win.OnConfigLoaded = __initial_on_loaded
	__win.on_config_loaded = __initial_on_loaded
	local __cfg_sec_prefix: any = __h.pick(__cfg, "SectionFlagPrefix", "section_flag_prefix")
	local __initial_sec_prefix: string? = if __stdlib.type(__cfg_sec_prefix) == "string" and __cfg_sec_prefix ~= ""
		then __cfg_sec_prefix
		else nil
	__win.SectionFlagPrefix = __initial_sec_prefix
	__win.section_flag_prefix = __initial_sec_prefix

	local function __sync_toggle_key(): EnumItem
		if __win.toggle_key ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.toggle_key
		elseif __win.ToggleKey ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.ToggleKey
		elseif __win.keybind ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.keybind
		elseif __win.Keybind ~= __tracked_toggle_key then
			__tracked_toggle_key = __win.Keybind
		end
		__win.ToggleKey = __tracked_toggle_key
		__win.toggle_key = __tracked_toggle_key
		__win.Keybind = __tracked_toggle_key
		__win.keybind = __tracked_toggle_key
		return __tracked_toggle_key
	end

	local function __set_toggle_key(__kc: EnumItem?): ()
		if __kc == nil then
			return
		end
		__tracked_toggle_key = __kc
		__win.ToggleKey = __kc
		__win.toggle_key = __kc
		__win.Keybind = __kc
		__win.keybind = __kc
	end

	local __cfg_cleanup_key: any = __h.pick(__cfg, "CleanupKey", "cleanup_key")
	local __initial_cleanup_key: string? = if __stdlib.type(__cfg_cleanup_key) == "string" and __cfg_cleanup_key ~= ""
		then __cfg_cleanup_key
		else nil
	__win.CleanupKey = __initial_cleanup_key
	__win.cleanup_key = __initial_cleanup_key

	local __cfg_on_destroy: any = __h.pick(__cfg, "OnDestroy", "on_destroy")
	local __initial_on_destroy: (() -> ())? = if __stdlib.type(__cfg_on_destroy) == "function"
		then __cfg_on_destroy
		else nil
	__win.OnDestroy = __initial_on_destroy
	__win.on_destroy = __initial_on_destroy

	local function __resolve_on_destroy(): (() -> ())?
		local __picked_fn: any = nil
		if __win.on_destroy ~= __initial_on_destroy then
			__picked_fn = __win.on_destroy
		elseif __win.OnDestroy ~= __initial_on_destroy then
			__picked_fn = __win.OnDestroy
		else
			__picked_fn = __initial_on_destroy
		end
		return if __stdlib.type(__picked_fn) == "function" then __picked_fn else nil
	end

	local function __resolve_cleanup_key(): string?
		local __picked_key: any = nil
		if __win.cleanup_key ~= __initial_cleanup_key then
			__picked_key = __win.cleanup_key
		elseif __win.CleanupKey ~= __initial_cleanup_key then
			__picked_key = __win.CleanupKey
		else
			__picked_key = __initial_cleanup_key
		end
		return if __stdlib.type(__picked_key) == "string" and __picked_key ~= "" then __picked_key else nil
	end

	local __teardown_hooks: {
		stop_drag: (() -> ())?,
		destroy_pages: (() -> ())?,
	} = {
		stop_drag = nil,
		destroy_pages = nil,
	}

	local function __teardown_bridge(): ()
		if __teardown_hooks.stop_drag ~= nil then
			__stdlib.pcall(__teardown_hooks.stop_drag)
		end
		__h.set_cursor_active(false)
		if __stdlib.type(__win._mouse_conns) == "table" then
			__h.disconnect_list(__win._mouse_conns)
		end
		if __teardown_hooks.destroy_pages ~= nil then
			__stdlib.pcall(__teardown_hooks.destroy_pages)
		end
		local __fn: (() -> ())? = __resolve_on_destroy()
		local __key: string? = __resolve_cleanup_key()
		__win.OnDestroy = nil
		__win.on_destroy = nil
		__win.CleanupKey = nil
		__win.cleanup_key = nil
		if __fn ~= nil then
			__stdlib.pcall(__fn)
		end
		__h.run_cleanup_key(__key)
	end
	__core.state.on_destroy = __teardown_bridge

	local __genv_open: { [string]: any }? = __h.get_genv()
	local __env_teardown: any = (__core.env :: any).__teardown
	if __genv_open ~= nil and __stdlib.type(__env_teardown) == "function" then
		__stdlib.rawset(__genv_open, "__ZenthraTeardown", __env_teardown)
	end

	local __cfg_accent: any = __h.pick(__cfg, "Accent", "accent")
	if __stdlib.typeof(__cfg_accent) == "Color3" and __theme_mod and __stdlib.type(__theme_mod.__set_accent) == "function" then
		__theme_mod.__set_accent(__cfg_accent)
	end

	local __cfg_theme: any = __h.pick(__cfg, "Theme", "theme")
	if __stdlib.type(__cfg_theme) == "table" and __theme_mod and __stdlib.type(__theme_mod.__set) == "function" then
		__theme_mod.__set(__cfg_theme)
	end

	local __gui_order: number = __core.env.gui_display_order
	local __screen: ScreenGui = __h.adopt_gui(__util.__create("ScreenGui", {
		Name = __h.random_name(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		AutoLocalize = false,
		DisplayOrder = __gui_order,
		ZIndexBehavior = __enum.ZIndexBehavior.Sibling,
	}))
	__stdlib.pcall(function()
		(__screen :: any).Modal = false
	end)
	__h.promote_gui(__screen, __gui_order)

	__stdlib.pcall(function()
		local __order_conn: RBXScriptConnection = __screen:GetPropertyChangedSignal("DisplayOrder"):Connect(
			function()
				if __screen.DisplayOrder < __gui_order then
					__screen.DisplayOrder = __gui_order
				end
			end
		)
		__stdlib.table.insert(__core.state.connections, __order_conn)
	end)
	__win.Screen = __screen
	__win.screen = __screen
	if __h.pick(__cfg, "BindGameCursor", "bind_game_cursor") ~= false then
		__h.bind_game_cursor(__screen)
	end

	local __layer: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		Active = false,
		Parent = __screen,
	})

	local __scaler: UIScale = __util.__create("UIScale", { Scale = 1, Parent = __layer })
	__win.Scale = __scaler
	__win.scale = __scaler

	local __viewport_conn: RBXScriptConnection? = nil
	local __last_fit_scale: number = 0
	local function __fit_scale()
		if __win._destroying then
			return
		end
		local __cam: Camera? = __svc.workspace and __svc.workspace.CurrentCamera or nil
		local __viewport: Vector2
		if __cam ~= nil and __stdlib.typeof(__cam.ViewportSize) == "Vector2" then
			__viewport = __cam.ViewportSize
			__core.env.viewport = __viewport
		else
			local __env_vp: any = __core.env.viewport
			__viewport = if __stdlib.typeof(__env_vp) == "Vector2"
				then (__env_vp :: Vector2)
				else __ctor.v2(1280, 720)
		end
		local __margin: number = if __core.env.mobile then 30 else 90
		local __next_scale: number = __stdlib.math.clamp(
			__stdlib.math.min(
				__viewport.X / (__layout.width + __margin),
				__viewport.Y / (__layout.height + __margin)
			),
			0.4,
			1
		)
		if __stdlib.math.abs(__next_scale - __last_fit_scale) < 0.001 then
			return
		end
		__last_fit_scale = __next_scale
		__stdlib.pcall(function()
			__scaler.Scale = __next_scale
			local __n_scale: UIScale? = __h.get_notify_scale()
			if __n_scale ~= nil then
				__n_scale.Scale = __next_scale
			end
		end)
	end

	local function __bind_viewport_scale(): ()
		if __viewport_conn ~= nil then
			if __util and __stdlib.type(__util.__disconnect) == "function" then
				__stdlib.pcall(__util.__disconnect, __viewport_conn)
			else
				__stdlib.pcall(__viewport_conn.Disconnect, __viewport_conn)
			end
			__viewport_conn = nil
		end
		local __cam: Camera? = __svc.workspace and __svc.workspace.CurrentCamera or nil
		if __cam ~= nil then
			local __ok_sig: boolean, __vp_sig: any = __stdlib.pcall(function()
				return (__cam :: any):GetPropertyChangedSignal("ViewportSize")
			end)
			if __ok_sig and __vp_sig ~= nil then
				__viewport_conn = __util.__connect(__vp_sig, __fit_scale)
			end
		end
		__fit_scale()
	end
	__bind_viewport_scale()
	if __svc.workspace ~= nil then
		local __ok_ws: boolean, __cam_sig: any = __stdlib.pcall(function()
			return (__svc.workspace :: any):GetPropertyChangedSignal("CurrentCamera")
		end)
		if __ok_ws and __cam_sig ~= nil then
			__util.__connect(__cam_sig, __bind_viewport_scale)
		end
	end

	local __root_scale: UIScale = __util.__create("UIScale", { Scale = __REST_SCALE })
	local __holder: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_off(__layout.width, __layout.height),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = __layer,
	}, { __root_scale })
	__win.Holder = __holder
	__win.holder = __holder
	__win.RootScale = __root_scale
	__win.root_scale = __root_scale

	local __shadow: ImageLabel = __util.__create("ImageLabel", {
		Name = __h.random_name(),
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2(1, 97, 1, 111),
		BackgroundTransparency = 1,
		Image = __core.assets.textures.window_glow,
		ImageColor3 = __ctor.c3(0, 0, 0),
		ImageTransparency = 1,
		Parent = __holder,
	})

	local __root: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = __holder,
	}, { __util.__corner(13), __util.__stroke("border", 1.2, 0.35) })
	__h.bind_theme(__root, "BackgroundColor3", "background")
	__win.Root = __root
	__win.root = __root

	local __bg_canvas: CanvasGroup = __util.__create("CanvasGroup", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		GroupTransparency = 0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Active = false,
		Visible = false,
		ZIndex = 0,
		Parent = __root,
	}, { __util.__corner(13) })
	__win.BgCanvas = __bg_canvas
	__win.bg_canvas = __bg_canvas

	local __bg_video: VideoFrame = __util.__create("VideoFrame", {
		Name = "Video",
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_off(__layout.width, __layout.height),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Visible = false,
		Looped = true,
		Volume = 0,
		ZIndex = 1,
		Parent = __bg_canvas,
	})
	__win.BgVideo = __bg_video
	__win.bg_video = __bg_video

	local __wallpaper: ImageLabel = __util.__create("ImageLabel", {
		Name = "Image",
		AnchorPoint = __ctor.v2(0.5, 0.5),
		Position = __ctor.u2_scl(0.5, 0.5),
		Size = __ctor.u2_off(__layout.width, __layout.height),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Image = "",
		ImageTransparency = 1,
		ScaleType = __enum.ScaleType.Stretch,
		Visible = true,
		ZIndex = 2,
		Parent = __bg_canvas,
	})
	__win.Wallpaper = __wallpaper
	__win.wallpaper = __wallpaper

	local __fade_mask: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = false,
		Visible = false,
		ZIndex = 50,
		Parent = __root,
	}, { __util.__corner(13) })
	__h.bind_theme(__fade_mask, "BackgroundColor3", "background")

	local __drag_shield: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = true,
		Visible = false,
		ZIndex = 60,
		Parent = __root,
	})

	local __top_glow: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2(1, 0, 0, 74),
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = __root,
	}, { __util.__corner(13), __util.__gradient(nil, __util.__fade(0, 0.45, 1, 1), 90) })
	__h.bind_theme(__top_glow, "BackgroundColor3", "accent")

	local __topbar: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Size = __ctor.u2(1, 0, 0, __layout.topbar_h),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 4,
		Parent = __root,
	})

	local __title_group: Frame = __util.__create("Frame", {
		Position = __ctor.u2(0, 18, 0.5, 0),
		AnchorPoint = __ctor.v2(0, 0.5),
		Size = __ctor.u2_off(0, 18),
		AutomaticSize = __enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Parent = __topbar,
	}, {
		__util.__create("UIListLayout", {
			Padding = __ctor.u(0, 7),
			FillDirection = __enum.FillDirection.Horizontal,
			VerticalAlignment = __enum.VerticalAlignment.Center,
			SortOrder = __enum.SortOrder.LayoutOrder,
		}),
	})

	local __cfg_title: any = __h.pick(__cfg, "Title", "title", "Name", "name")
	local __title_text: string = if __stdlib.type(__cfg_title) == "string" and __cfg_title ~= ""
		then __cfg_title
		else "Zenthra"
	local __title_label: TextLabel = __util.__label({
		Text = __title_text,
		TextSize = 14,
		Weight = __layout.weight.Bold,
		AutomaticSize = __enum.AutomaticSize.X,
		Size = __ctor.u2_off(0, 16),
		LayoutOrder = 1,
		Parent = __title_group,
	})

	local __cfg_subtitle: any = __h.pick(__cfg, "Subtitle", "SubTitle", "subtitle", "sub_title")
	local __subtitle_label: TextLabel? = nil
	if __stdlib.type(__cfg_subtitle) == "string" and __cfg_subtitle ~= "" then
		__subtitle_label = __util.__label({
			Text = __cfg_subtitle,
			TextSize = 11,
			ColorKey = "muted",
			AutomaticSize = __enum.AutomaticSize.X,
			Size = __ctor.u2_off(0, 14),
			LayoutOrder = 2,
			Parent = __title_group,
		})
	end

	local function __top_button(__offset: number, __glyph_name: string, __color_key: string?): TextButton
		local __btn: TextButton = __util.__create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			AnchorPoint = __ctor.v2(1, 0.5),
			Position = __ctor.u2(1, -__offset, 0.5, 0),
			Size = __ctor.u2_off(26, 26),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Parent = __topbar,
		}, { __util.__corner(7) })
		__h.bind_theme(__btn, "BackgroundColor3", "surface_alt")

		local __glyph: ImageLabel = __util.__image({
			Image = __glyph_name,
			Size = __ctor.u2_off(13, 13),
			AnchorPoint = __ctor.v2(0.5, 0.5),
			Position = __ctor.u2_scl(0.5, 0.5),
			ImageTransparency = 0.25,
			ColorKey = "sub_text",
			Parent = __btn,
		})

		local __hover_key: string = __color_key or "text"
		__util.__hover(__btn, function()
			if __core.window.dragging == true then
				return
			end
			__util.__tween(__btn, { BackgroundTransparency = 0.25 }, 0.16)
			__util.__tween(__glyph, { ImageColor3 = __h.theme_color(__hover_key), ImageTransparency = 0 }, 0.16)
		end, function()
			if __core.window.dragging == true then
				return
			end
			__util.__tween(__btn, { BackgroundTransparency = 1 }, 0.2)
			__util.__tween(__glyph, { ImageColor3 = __h.theme_color("sub_text"), ImageTransparency = 0.25 }, 0.2)
		end)

		return __btn
	end

	local __minimize_button: TextButton = __top_button(14, "minus", nil)

	local __search: Frame = __util.__create("Frame", {
		AnchorPoint = __ctor.v2(1, 0.5),
		Position = __ctor.u2(1, -48, 0.5, 0),
		Size = __ctor.u2_off(150, 27),
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = __topbar,
	}, { __util.__corner(7), __util.__stroke("border_soft", 1, 0.25) })
	__h.bind_theme(__search, "BackgroundColor3", "surface")

	__util.__image({
		Image = "search",
		Size = __ctor.u2_off(12, 12),
		AnchorPoint = __ctor.v2(0, 0.5),
		Position = __ctor.u2(0, 9, 0.5, 0),
		ImageTransparency = 0.2,
		ColorKey = "muted",
		Parent = __search,
	})

	local __search_box: TextBox = __util.__create("TextBox", {
		Text = "",
		PlaceholderText = "Search",
		ClearTextOnFocus = false,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		TextWrapped = false,
		TextTruncate = __enum.TextTruncate.AtEnd,
		FontFace = __util.__font(__layout.weight.Medium),
		TextSize = 11.5,
		TextXAlignment = __enum.TextXAlignment.Left,
		Position = __ctor.u2(0, 27, 0, 0),
		Size = __ctor.u2(1, -34, 1, 0),
		Parent = __search,
	})
	__h.bind_theme(__search_box, "TextColor3", "text")
	__h.bind_theme(__search_box, "PlaceholderColor3", "muted")
	__win.SearchBox = __search_box
	__win.search_box = __search_box

	local __top_divider: Frame = __util.__create("Frame", {
		Position = __ctor.u2(0, 0, 0, __layout.topbar_h),
		Size = __ctor.u2(1, 0, 0, 1),
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = __root,
	})
	__h.bind_theme(__top_divider, "BackgroundColor3", "border")

	local __body_fixed_h: number = __layout.height - (__layout.topbar_h + 1)
	local __sidebar_fade: NumberSequence = __ctor.number_sequence.new({
		__ctor.number_sequence_keypoint.new(0, 0.1),
		__ctor.number_sequence_keypoint.new(0.48, 0.4),
		__ctor.number_sequence_keypoint.new(0.94, 0.7),
		__ctor.number_sequence_keypoint.new(0.968, 1),
		__ctor.number_sequence_keypoint.new(1, 1),
	})
	local __sidebar: Frame = __util.__create("Frame", {
		Name = "Sidebar",
		Position = __ctor.u2(0, 0, 0, __layout.topbar_h + 1),
		Size = __ctor.u2_off(__layout.sidebar_w, __body_fixed_h),
		BackgroundTransparency = __SIDEBAR_BASE_TRANSPARENCY,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = __root,
	}, { __util.__gradient(nil, __sidebar_fade, 90) })
	__h.bind_theme(__sidebar, "BackgroundColor3", "surface")
	__win.Sidebar = __sidebar
	__win.sidebar = __sidebar

	local __side_divider: Frame = __util.__create("Frame", {
		AnchorPoint = __ctor.v2(1, 0),
		Position = __ctor.u2(1, 0, 0, 0),
		Size = __ctor.u2(0, 1, 1, 0),
		BackgroundTransparency = 0.55,
		BorderSizePixel = 0,
		Parent = __sidebar,
	})
	__h.bind_theme(__side_divider, "BackgroundColor3", "border")

	local __tab_scroll: ScrollingFrame = __util.__create("ScrollingFrame", {
		Position = __ctor.u2(0, 12, 0, 12),
		Size = __ctor.u2(1, -24, 1, -24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		AutomaticCanvasSize = __enum.AutomaticSize.Y,
		CanvasSize = __ctor.u2(0, 0, 0, 0),
		ScrollingDirection = __enum.ScrollingDirection.Y,
		Parent = __sidebar,
	})

	local __indicator: Frame = __util.__create("Frame", {
		Name = "Indicator",
		Size = __ctor.u2(1, -(__layout.tab_pad * 2), 0, __layout.tab_h),
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 1,
		Parent = __tab_scroll,
	}, { __util.__corner(7), __util.__gradient(nil, __util.__fade(0.1, 0.55, 1), 0) })
	__h.bind_theme(__indicator, "BackgroundColor3", "accent")
	__win.Indicator = __indicator
	__win.indicator = __indicator
	__win.TabIndicatorTween = nil
	__win.tab_indicator_tween = nil

	local __indicator_bar: Frame = __util.__create("Frame", {
		AnchorPoint = __ctor.v2(0, 0.5),
		Position = __ctor.u2(0, 0, 0.5, 0),
		Size = __ctor.u2_off(2, 16),
		BorderSizePixel = 0,
		Parent = __indicator,
	}, { __util.__corner(2) })
	__h.bind_theme(__indicator_bar, "BackgroundColor3", "accent")

	local __tab_holder: Frame = __util.__create("Frame", {
		Size = __ctor.u2(1, 0, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = __tab_scroll,
	}, {
		__util.__list(__layout.tab_gap),
		__util.__padding(__layout.tab_pad, 0, __layout.tab_pad, __layout.tab_pad),
	})
	__win.TabHolder = __tab_holder
	__win.tab_holder = __tab_holder
	__win.TabScroll = __tab_scroll
	__win.tab_scroll = __tab_scroll

	local __content: Frame = __util.__create("Frame", {
		Name = __h.random_name(),
		Position = __ctor.u2(0, __layout.sidebar_w + 1, 0, __layout.topbar_h + 1),
		Size = __ctor.u2_off(__layout.width - (__layout.sidebar_w + 1), __body_fixed_h),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 4,
		Parent = __root,
	})
	__win.Content = __content
	__win.content = __content

	local __anim: {
		vis_tw: Tween?,
		shadow_tw: Tween?,
		pos_tw: Tween?,
		size_tw: Tween?,
		glow_tw: Tween?,
		vis_token: number,
		min_token: number,
		rest_pos: UDim2,
	} = {
		vis_tw = nil,
		shadow_tw = nil,
		pos_tw = nil,
		size_tw = nil,
		glow_tw = nil,
		vis_token = 0,
		min_token = 0,
		rest_pos = __holder.Position,
	}

	local __drag: {
		active: boolean,
		moved: boolean,
		dirty: boolean,
		first_applied: boolean,
		start: Vector3?,
		start_pos: UDim2?,
		pending_pos: Vector3?,
		conns: { RBXScriptConnection },
	} = {
		active = false,
		moved = false,
		dirty = false,
		first_applied = false,
		start = nil,
		start_pos = nil,
		pending_pos = nil,
		conns = {},
	}

	local function __apply_drag_pos(__pos: Vector3): ()
		local __ds: Vector3? = __drag.start
		local __sp: UDim2? = __drag.start_pos
		if __ds == nil or __sp == nil then
			return
		end
		local __delta: Vector3 = __pos - __ds
		if __delta.Magnitude > 4 then
			__drag.moved = true
		end
		local __inv_scale: number = __stdlib.math.max(__scaler.Scale, 0.01)
		local __next_x: number = __stdlib.math.floor(__sp.X.Offset + (__delta.X / __inv_scale) + 0.5)
		local __next_y: number = __stdlib.math.floor(__sp.Y.Offset + (__delta.Y / __inv_scale) + 0.5)
		local __next_pos: UDim2 = __ctor.u2(__sp.X.Scale, __next_x, __sp.Y.Scale, __next_y)
		__anim.rest_pos = __next_pos
		__holder.Position = __next_pos
	end

	local function __stop_drag(__flush: boolean): ()
		if __flush and __drag.dirty and __drag.pending_pos ~= nil then
			__drag.dirty = false
			__apply_drag_pos(__drag.pending_pos)
		end
		local __was_active: boolean = __drag.active
		__drag.active = false
		__drag.dirty = false
		__drag.first_applied = false
		__drag.pending_pos = nil
		__h.disconnect_list(__drag.conns)
		__core.window.dragging = false
		__drag_shield.Visible = false
		if __was_active then
			__h.call_media("__notify_resume", "__notify_resume")
		end
	end
	__teardown_hooks.stop_drag = function()
		__stop_drag(false)
	end

	__util.__connect(__topbar.InputBegan, function(__input: InputObject)
		if __core.window.block_drag or __win._destroying then
			return
		end
		local __ut: EnumItem = __input.UserInputType
		if __ut ~= __enum.UserInputType.MouseButton1 and __ut ~= __enum.UserInputType.Touch then
			return
		end
		if __anim.pos_tw ~= nil then
			__stdlib.pcall(__anim.pos_tw.Cancel, __anim.pos_tw)
			__anim.pos_tw = nil
		end
		if __fade_mask.Visible and __win.Open then
			__fade_mask.Visible = false
		end
		__anim.vis_token += 1
		__h.disconnect_list(__drag.conns)
		__drag.active = true
		__drag.moved = false
		__drag.dirty = false
		__drag.first_applied = false
		__drag.pending_pos = nil
		__drag.start = __input.Position
		__drag.start_pos = __holder.Position
		__anim.rest_pos = __holder.Position
		__core.window.dragging = true
		__drag_shield.Visible = true

		__stdlib.table.insert(
			__drag.conns,
			__svc.user_input.InputChanged:Connect(function(__move_input: InputObject)
				if not __drag.active then
					return
				end
				local __mut: EnumItem = __move_input.UserInputType
				if __mut ~= __enum.UserInputType.MouseMovement and __mut ~= __enum.UserInputType.Touch then
					return
				end
				local __mpos: Vector3 = __move_input.Position
				if not __drag.first_applied then
					__drag.first_applied = true
					__apply_drag_pos(__mpos)
					return
				end
				__drag.pending_pos = __mpos
				__drag.dirty = true
			end)
		)

		__stdlib.table.insert(
			__drag.conns,
			__svc.user_input.InputEnded:Connect(function(__end_input: InputObject)
				local __eut: EnumItem = __end_input.UserInputType
				if __eut ~= __enum.UserInputType.MouseButton1 and __eut ~= __enum.UserInputType.Touch then
					return
				end
				if not __drag.active then
					return
				end
				if __drag.dirty and __drag.pending_pos ~= nil then
					__drag.dirty = false
					__apply_drag_pos(__drag.pending_pos)
				end
				local __was_click: boolean = not __drag.moved
				__stop_drag(false)
				if __was_click and __stdlib.type(__win.CompactPillActive) == "function" and __win.CompactPillActive() then
					__win:Toggle()
				end
			end)
		)

		__stdlib.table.insert(
			__drag.conns,
			__svc.run.RenderStepped:Connect(function()
				if not __drag.active or __win._destroying then
					__stop_drag(false)
					return
				end
				if __drag.dirty and __drag.pending_pos ~= nil then
					__drag.dirty = false
					__apply_drag_pos(__drag.pending_pos)
				end
			end)
		)

		__stdlib.pcall(function()
			local __focus_sig: any = __svc.user_input.WindowFocusReleased
			if __focus_sig ~= nil then
				__stdlib.table.insert(
					__drag.conns,
					__focus_sig:Connect(function()
						if __drag.active then
							__stop_drag(false)
						end
					end)
				)
			end
		end)
	end)

	local __page_mod: any = __core.page
	local __page_create = __page_mod.__create or __page_mod.create
	local __search_page: Frame, __search_scroller: ScrollingFrame, __search_left: Frame, __search_right: Frame =
		__page_create(nil)
	local _unused_search_scroller = __search_scroller

	local function __collect_owned_pages(): { Instance }
		local __pages: { Instance } = {}
		if __search_page ~= nil then
			__stdlib.table.insert(__pages, __search_page)
		end
		if __stdlib.type(__win.Tabs) == "table" then
			for _, __tab_entry: any in __stdlib.ipairs(__win.Tabs) do
				local __tp: Instance? = __tab_entry.Page or __tab_entry.page
				if __tp ~= nil then
					__stdlib.table.insert(__pages, __tp)
				end
			end
		end
		return __pages
	end
	__teardown_hooks.destroy_pages = function()
		for _, __pg: Instance in __stdlib.ipairs(__collect_owned_pages()) do
			__stdlib.pcall(__pg.Destroy, __pg)
		end
	end

	local __empty_label: TextLabel = __util.__label({
		Text = "No modules found",
		TextSize = 12,
		ColorKey = "muted",
		TextXAlignment = __enum.TextXAlignment.Center,
		Position = __ctor.u2_scl(0, 0.32),
		Size = __ctor.u2(1, 0, 0, 16),
		Visible = false,
		Parent = __search_page,
	})

	local __search_state: {
		active: boolean,
		token: number,
		last_at: number,
		last_query: string,
		latest_query: string,
	} = {
		active = false,
		token = 0,
		last_at = 0,
		last_query = "",
		latest_query = "",
	}

	local function __apply_search(__query: string): ()
		if __win._destroying then
			return
		end
		local __str = __stdlib.string
		local __active: boolean = __query ~= ""
		local __matches: number = 0
		__search_state.last_query = __query

		for _, __tab_entry: any in __stdlib.ipairs(__win.Tabs) do
			local __mods: any = __tab_entry.Modules or __tab_entry.modules
			if __stdlib.type(__mods) == "table" then
				for _, __mod: any in __stdlib.ipairs(__mods) do
					local __kw: string = __mod.Keyword or __mod.keyword or ""
					local __hit: boolean = __active and __str.find(__kw, __query, 1, true) ~= nil
					local __mod_frame: Frame = __mod.Frame or __mod.frame
					local __target: Instance = __mod.Column or __mod.column
					if __hit then
						__matches = __matches + 1
						__mod_frame.LayoutOrder = __matches
						__target = if (__matches % 2 == 1) then __search_left else __search_right
					else
						__mod_frame.LayoutOrder = __mod.LayoutOrder or __mod.layout_order or 0
					end
					if __mod_frame.Parent ~= __target then
						__mod_frame.Parent = __target
					end
				end
			end
		end

		__empty_label.Visible = __active and __matches == 0

		if __active == __search_state.active then
			return
		end
		__search_state.active = __active

		local __active_tab: any = __win.ActiveTab or __win.active_tab
		if __active then
			if __active_tab ~= nil then
				local __ap: Frame = __active_tab.Page or __active_tab.page
				__ap.Visible = false
				__ap.Parent = nil
			end
			__search_page.Parent = __content
			__search_page.Visible = true
			__search_page.Position = __ctor.u2_off(0, 6)
			__util.__tween(__search_page, { Position = __ctor.u2_off(0, 0) }, 0.18)
		else
			__search_page.Visible = false
			__search_page.Parent = nil
			if __active_tab ~= nil then
				local __ap: Frame = __active_tab.Page or __active_tab.page
				__ap.Parent = __content
				__ap.Visible = true
				__ap.Position = __ctor.u2_off(0, 0)
			end
		end
	end

	__util.__connect(__search_box:GetPropertyChangedSignal("Text"), function()
		local __str = __stdlib.string
		local __query: string = __str.gsub(__str.gsub(__str.lower(__search_box.Text), "^%s+", ""), "%s+$", "")
		__search_state.token += 1
		__search_state.latest_query = __query
		if __query == "" then
			__search_state.last_at = 0
			if __search_state.active or __search_state.last_query ~= "" then
				__apply_search("")
			end
			return
		end
		if __query == __search_state.last_query then
			return
		end
		local __now: number = __ctor.clock()
		if (__now - __search_state.last_at) >= 0.08 then
			__search_state.last_at = __now
			__apply_search(__query)
			return
		end
		local __tok: number = __search_state.token
		__stdlib.task.delay(0.08, function()
			if __search_state.token == __tok and not __win._destroying then
				__search_state.last_at = __ctor.clock()
				__apply_search(__search_state.latest_query)
			end
		end)
	end)

	local __minimized: boolean = false

	local function __hide_on_minimize_enabled(): boolean
		return __zenthra.Flags.zenthra_hide_minimized == true
	end

	local function __compact_enabled(): boolean
		return __zenthra.Flags.zenthra_compact_minimized == true
	end

	local function __compact_width(): number
		local __cur_scale: number = __scaler.Scale * (if __root_scale ~= nil then __root_scale.Scale else 1)
		local __text_w: number = __title_label.AbsoluteSize.X / __stdlib.math.max(__cur_scale, 0.01)
		return __stdlib.math.clamp(__stdlib.math.floor(__text_w + 40), 110, __layout.width)
	end

	local function __rest_size(): UDim2
		if not __minimized then
			return __ctor.u2_off(__layout.width, __layout.height)
		end
		local __w: number = if __compact_enabled() then __compact_width() else __layout.width
		return __ctor.u2_off(__w, __layout.topbar_h)
	end

	local function __glow_rest_size(): UDim2
		return __ctor.u2(1, 0, 0, if __minimized then __layout.topbar_h else 74)
	end

	local function __shadow_rest(): UDim2
		return __ctor.u2(1, 97, 1, 111)
	end

	local function __apply_compact_chrome(): ()
		local __compact: boolean = __minimized and __compact_enabled()
		__search.Visible = not __compact
		__minimize_button.Visible = not __compact
		if __subtitle_label ~= nil then
			__subtitle_label.Visible = not __compact
		end
		__title_group.AnchorPoint = if __compact then __ctor.v2(0.5, 0.5) else __ctor.v2(0, 0.5)
		__title_group.Position = if __compact then __ctor.u2_scl(0.5, 0.5) else __ctor.u2(0, 18, 0.5, 0)
	end

	local __mu: {
		bind: string,
		bound: boolean,
		syncing: boolean,
		rmb_drag: boolean,
		conns: { RBXScriptConnection },
		unlock_fp: boolean,
	} = {
		bind = __h.random_name(),
		bound = false,
		syncing = false,
		rmb_drag = false,
		conns = {},
		unlock_fp = __h.pick(__cfg, "UnlockFirstPerson", "unlock_first_person") == true,
	}
	__core.state.ui_mouse_bind = __mu.bind
	__win._mouse_conns = __mu.conns

	local function __is_first_person_camera(): boolean
		if __core.state.thirdperson_active == true then
			return false
		end
		local __lp = __svc.local_player
		if __lp ~= nil and __lp.CameraMode == __enum.CameraMode.LockFirstPerson then
			return true
		end
		local __cam: Camera? = __svc.workspace.CurrentCamera
		if __cam == nil then
			return false
		end
		return (__cam.CFrame.Position - __cam.Focus.Position).Magnitude < 1.25
	end

	local function __unbind_mouse_unlock(): ()
		__mu.rmb_drag = false
		__mu.syncing = false
		__h.disconnect_list(__mu.conns)
		if __mu.bound then
			__mu.bound = false
			__stdlib.pcall(function()
				__svc.run:UnbindFromRenderStep(__mu.bind)
			end)
		end
		local __uis = __svc.user_input
		if __uis ~= nil and __uis.MouseBehavior == __enum.MouseBehavior.LockCurrentPosition then
			__stdlib.pcall(function()
				__uis.MouseBehavior = __enum.MouseBehavior.Default
			end)
		end
		__core.state.ui_cursor_unlocked = false
		__core.state.ui_orbit_lock = false
	end

	local function __step_mouse_unlock()
		if __mu.syncing then
			return
		end
		if not (__win.Open == true and __holder.Parent ~= nil and __holder.Visible and not __minimized) then
			__unbind_mouse_unlock()
			return
		end
		local __uis = __svc.user_input
		local __rmb_pressed: boolean = __uis:IsMouseButtonPressed(__enum.UserInputType.MouseButton2)
		local __rmb_drag: boolean = __mu.rmb_drag and (not __binds_mod.binding) and __rmb_pressed
		if not __rmb_drag then
			__mu.rmb_drag = false
		end
		local __alt: boolean = __uis:IsKeyDown(__enum.KeyCode.LeftAlt)
			or __uis:IsKeyDown(__enum.KeyCode.RightAlt)

		local __shooter_locked: boolean? = nil
		local __lock_fn: (() -> boolean)? = __core.state.get_shooter_mouse_locked
		if __stdlib.type(__lock_fn) == "function" then
			local __ok_lock: boolean, __res_lock: any = __stdlib.pcall(__lock_fn)
			if __ok_lock and __res_lock ~= nil then
				__shooter_locked = __res_lock == true
			end
		end

		local __want_behavior: EnumItem
		local __want_icon: boolean = false
		if __shooter_locked ~= nil then
			if not __shooter_locked then
				__core.state.ui_cursor_unlocked = true
				__core.state.ui_orbit_lock = false
				__want_behavior = __enum.MouseBehavior.Default
				__want_icon = true
			else
				__core.state.ui_cursor_unlocked = __alt
				__core.state.ui_orbit_lock = false
				__want_behavior = if __alt then __enum.MouseBehavior.Default else __enum.MouseBehavior.LockCenter
				__want_icon = __alt
			end
		else
			local __fp: boolean = __is_first_person_camera()
			if __mu.unlock_fp then
				__core.state.ui_cursor_unlocked = not __rmb_drag
				__core.state.ui_orbit_lock = (not __fp) and __rmb_drag
				if __rmb_drag then
					__want_behavior = if __fp
						then __enum.MouseBehavior.LockCenter
						else __enum.MouseBehavior.LockCurrentPosition
					__want_icon = false
				else
					__want_behavior = __enum.MouseBehavior.Default
					__want_icon = true
				end
			else
				__core.state.ui_cursor_unlocked = (__fp and __alt) or (not __fp and not __rmb_drag)
				__core.state.ui_orbit_lock = (not __fp) and __rmb_drag
				if __fp then
					__want_behavior = if __alt then __enum.MouseBehavior.Default else __enum.MouseBehavior.LockCenter
					__want_icon = __alt
				elseif __rmb_drag then
					__want_behavior = __enum.MouseBehavior.LockCurrentPosition
					__want_icon = false
				else
					__want_behavior = __enum.MouseBehavior.Default
					__want_icon = true
				end
			end
		end

		__mu.syncing = true
		__stdlib.pcall(function()
			if __uis.MouseBehavior ~= __want_behavior then
				__uis.MouseBehavior = __want_behavior
			end
			if __want_icon and __uis.MouseIconEnabled == false then
				__uis.MouseIconEnabled = true
			end
		end)
		__mu.syncing = false
	end

	local function __sync_mouse_unlock(): ()
		local __want: boolean = __win.Open == true and __holder.Visible and not __minimized
		if __want then
			if __mu.bound then
				__step_mouse_unlock()
				return
			end
			__mu.bound = true
			__mu.rmb_drag = false
			local __uis = __svc.user_input
			if #__mu.conns == 0 and __uis ~= nil then
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis:GetPropertyChangedSignal("MouseBehavior"):Connect(__step_mouse_unlock)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis:GetPropertyChangedSignal("MouseIconEnabled"):Connect(__step_mouse_unlock)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis.InputBegan:Connect(function(__input: InputObject, __processed: boolean)
							if
								not __processed
								and __input.UserInputType == __enum.UserInputType.MouseButton2
								and not __h.is_pointer_over(__holder, __input.Position)
							then
								__mu.rmb_drag = true
							end
						end)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis.InputEnded:Connect(function(__input: InputObject)
							if __input.UserInputType == __enum.UserInputType.MouseButton2 then
								__mu.rmb_drag = false
							end
						end)
					)
				end)
				__stdlib.pcall(function()
					__stdlib.table.insert(
						__mu.conns,
						__uis.WindowFocusReleased:Connect(function()
							__mu.rmb_drag = false
						end)
					)
				end)
			end
			__stdlib.pcall(function()
				__svc.run:UnbindFromRenderStep(__mu.bind)
			end)
			__step_mouse_unlock()
			__svc.run:BindToRenderStep(
				__mu.bind,
				__enum.RenderPriority.Camera.Value + 2,
				__step_mouse_unlock
			)
		else
			__unbind_mouse_unlock()
		end
	end

	local function __cancel_anim_tweens(): ()
		if __anim.vis_tw ~= nil then
			__stdlib.pcall(__anim.vis_tw.Cancel, __anim.vis_tw)
			__anim.vis_tw = nil
		end
		if __anim.shadow_tw ~= nil then
			__stdlib.pcall(__anim.shadow_tw.Cancel, __anim.shadow_tw)
			__anim.shadow_tw = nil
		end
		if __anim.pos_tw ~= nil then
			__stdlib.pcall(__anim.pos_tw.Cancel, __anim.pos_tw)
			__anim.pos_tw = nil
		end
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end
		if __anim.glow_tw ~= nil then
			__stdlib.pcall(__anim.glow_tw.Cancel, __anim.glow_tw)
			__anim.glow_tw = nil
		end
	end

	local function __set_minimized(__state_val: boolean): ()
		__anim.min_token += 1
		local __tok: number = __anim.min_token
		__minimized = __state_val
		__apply_compact_chrome()
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end
		if __anim.glow_tw ~= nil then
			__stdlib.pcall(__anim.glow_tw.Cancel, __anim.glow_tw)
			__anim.glow_tw = nil
		end
		if __anim.shadow_tw ~= nil then
			__stdlib.pcall(__anim.shadow_tw.Cancel, __anim.shadow_tw)
			__anim.shadow_tw = nil
		end
		if not __state_val then
			__top_divider.Visible = true
			__sidebar.Visible = true
			__content.Visible = true
			__shadow.Visible = true
			__h.call_media("__set_internal_paused", "__set_internal_paused", false, __win)
		else
			__sidebar.Visible = false
			__content.Visible = false
			__top_divider.Visible = false
			__bg_video.Visible = false
			__h.call_media("__set_internal_paused", "__set_internal_paused", true, __win)
		end
		__anim.size_tw = __util.__tween(__holder, { Size = __rest_size() }, 0.34)
		__anim.glow_tw = __util.__tween(__top_glow, { Size = __glow_rest_size() }, 0.34)
		__anim.shadow_tw = __util.__tween(
			__shadow,
			{ ImageTransparency = if __state_val then 1 else 0.45 },
			if __state_val then 0.2 else 0.34
		)
		if __state_val then
			__stdlib.task.delay(0.22, function()
				if __anim.min_token == __tok and __minimized and not __win._destroying then
					__shadow.Visible = false
				end
			end)
		end
		__sync_mouse_unlock()
	end

	local function __compact_pill_active(_self: any?): boolean
		return __minimized and __compact_enabled()
	end

	local function __refresh_minimized(_self: any?): ()
		if not __minimized then
			return
		end
		__apply_compact_chrome()
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end
		if __anim.glow_tw ~= nil then
			__stdlib.pcall(__anim.glow_tw.Cancel, __anim.glow_tw)
			__anim.glow_tw = nil
		end
		__sidebar.Visible = false
		__content.Visible = false
		__top_divider.Visible = false
		__bg_video.Visible = false
		__h.call_media("__set_internal_paused", "__set_internal_paused", true, __win)
		__anim.size_tw = __util.__tween(__holder, { Size = __rest_size() }, 0.3)
		__anim.glow_tw = __util.__tween(__top_glow, { Size = __glow_rest_size() }, 0.3)
	end

	local function __set_visible(__first: any, __second: any?): ()
		if __win._destroying then
			return
		end
		local __next_state: boolean = if __first == __win then (__second == true) else (__first == true)
		__win.Open = __next_state
		__win.open = __next_state
		__anim.vis_token += 1
		local __tok: number = __anim.vis_token

		__cancel_anim_tweens()
		__h.set_cursor_active(__next_state)

		if __next_state then
			if __minimized then
				__anim.min_token += 1
				__minimized = false
				__apply_compact_chrome()
				__top_divider.Visible = true
				__sidebar.Visible = true
				__content.Visible = true
				__h.call_media("__set_internal_paused", "__set_internal_paused", false, __win)
			end
			__holder.Visible = true
			__shadow.Visible = true
			__holder.Size = __rest_size()
			__shadow.Size = __shadow_rest()
			__top_glow.Size = __glow_rest_size()
			__h.call_media("__set_paused", "SetPaused", false)

			local __rp: UDim2 = __anim.rest_pos
			__holder.Position = __ctor.u2(__rp.X.Scale, __rp.X.Offset, __rp.Y.Scale, __rp.Y.Offset + 10)
			__fade_mask.Visible = true
			__fade_mask.BackgroundTransparency = 0
			__shadow.ImageTransparency = 1
			__anim.pos_tw = __util.__tween(__holder, { Position = __rp }, 0.22)
			__anim.vis_tw = __util.__tween(__fade_mask, { BackgroundTransparency = 1 }, 0.22)
			__anim.shadow_tw = __util.__tween(__shadow, { ImageTransparency = 0.45 }, 0.26)
			__stdlib.task.delay(0.24, function()
				if __anim.vis_token == __tok and __win.Open and not __win._destroying then
					__fade_mask.Visible = false
					if not __drag.active then
						__holder.Position = __anim.rest_pos
					end
				end
			end)
		else
			__h.call_media("__set_paused", "SetPaused", true)
			if __drag.active then
				__stop_drag(false)
			end
			if not __fade_mask.Visible and __holder.Visible then
				__anim.rest_pos = __holder.Position
			end
			local __rp: UDim2 = __anim.rest_pos
			local __close_pos: UDim2 = __ctor.u2(__rp.X.Scale, __rp.X.Offset, __rp.Y.Scale, __rp.Y.Offset + 10)
			__fade_mask.Visible = true
			__fade_mask.BackgroundTransparency = 1
			__anim.pos_tw = __util.__tween(__holder, { Position = __close_pos }, 0.18, __layout.ease, __layout.ease_in)
			__anim.vis_tw = __util.__tween(
				__fade_mask,
				{ BackgroundTransparency = 0 },
				0.18,
				__layout.ease,
				__layout.ease_in
			)
			__anim.shadow_tw = __util.__tween(
				__shadow,
				{ ImageTransparency = 1 },
				0.18,
				__layout.ease,
				__layout.ease_in
			)
			__stdlib.task.delay(0.2, function()
				if __anim.vis_token == __tok and not __win.Open and not __win._destroying then
					__holder.Visible = false
					__shadow.Visible = false
					__fade_mask.Visible = false
					__holder.Position = __anim.rest_pos
					__sync_mouse_unlock()
				end
			end)
		end
		__sync_mouse_unlock()
	end

	local function __toggle(_self: any?): ()
		if __hide_on_minimize_enabled() then
			if __win.Open and __holder.Visible then
				__set_visible(__win, false)
			else
				__set_visible(__win, true)
			end
			return
		end

		if not __win.Open or not __holder.Visible then
			__set_visible(__win, true)
			return
		end

		__set_minimized(not __minimized)
	end

	local function __destroy(_self: any?): ()
		if __win._destroying then
			return
		end
		__win._destroying = true
		__win.Open = false
		__win.open = false
		__anim.vis_token += 1
		__anim.min_token += 1
		__search_state.token += 1
		__stop_drag(false)
		__h.set_cursor_active(false)
		__unbind_mouse_unlock()
		__core.state.ui_mouse_bind = nil

		__cancel_anim_tweens()
		if __anim.size_tw ~= nil then
			__stdlib.pcall(__anim.size_tw.Cancel, __anim.size_tw)
			__anim.size_tw = nil
		end

		__stdlib.pcall(__h.call_media, "__stop", "Stop", __win)

		local __cleanup_fn: (() -> ())? = __resolve_on_destroy()
		local __active_cleanup_key: string? = __resolve_cleanup_key()
		__win.OnDestroy = nil
		__win.on_destroy = nil
		__win.CleanupKey = nil
		__win.cleanup_key = nil

		if
			__core.state.on_destroy == __initial_on_destroy
			or __core.state.on_destroy == __cleanup_fn
			or __core.state.on_destroy == __teardown_bridge
		then
			__core.state.on_destroy = nil
		end

		if __cleanup_fn ~= nil then
			__stdlib.pcall(__cleanup_fn)
		end
		__h.run_cleanup_key(__active_cleanup_key)

		if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
			__stdlib.pcall(__config_mod.__save)
		end

		for __idx: number, __entry: __window_api in __stdlib.ipairs(__zenthra.Windows) do
			if __entry == __win then
				__stdlib.table.remove(__zenthra.Windows, __idx)
				break
			end
		end

		local __owned_pages: { Instance } = __collect_owned_pages()
		local __prune_roots: { Instance } = { __screen }
		for _, __pg: Instance in __stdlib.ipairs(__owned_pages) do
			__stdlib.table.insert(__prune_roots, __pg)
		end

		local __no_windows_left: boolean = #__zenthra.Windows == 0
		local __n_gui: ScreenGui? = __h.get_notify_gui()
		if __no_windows_left then
			for _, __conn: RBXScriptConnection in __stdlib.ipairs(__core.state.connections) do
				__stdlib.pcall(function()
					__conn:Disconnect()
				end)
			end
			__stdlib.table.clear(__core.state.connections)
			__stdlib.table.clear(__zenthra.Options)
			__stdlib.table.clear(__core.state.theme_bindings)
			if __theme_mod and __stdlib.type(__theme_mod.__clear) == "function" then
				__stdlib.pcall(__theme_mod.__clear)
			else
				__h.prune_theme_roots(__prune_roots)
			end
			__stdlib.table.clear(__zenthra.Binds)
			__stdlib.table.clear(__core.binds.listeners)
			if __stdlib.type(__core.binds.bells) == "table" then
				__stdlib.table.clear(__core.binds.bells)
			end
			__core.binds.binding = false
			if __binds_mod and __stdlib.type(__binds_mod.__reset) == "function" then
				__stdlib.pcall(__binds_mod.__reset)
			end
			if __util and __stdlib.type(__util.__end_drag) == "function" then
				__stdlib.pcall(__util.__end_drag, true)
			end
			local __genv: { [string]: any }? = __h.get_genv()
			if __genv ~= nil then
				__stdlib.rawset(__genv, "__ZenthraTeardown", nil)
			end
		else
			__h.prune_theme_roots(__prune_roots)
		end

		__h.prune_registry(__screen)
		if __no_windows_left and __n_gui ~= nil then
			__h.prune_registry(__n_gui)
		end

		__fade_mask.Visible = true
		__fade_mask.BackgroundTransparency = 1
		__util.__tween(__fade_mask, { BackgroundTransparency = 0 }, 0.18)
		__util.__tween(__shadow, { ImageTransparency = 1 }, 0.18)
		__stdlib.task.delay(0.22, function()
			for _, __pg: Instance in __stdlib.ipairs(__owned_pages) do
				__stdlib.pcall(__pg.Destroy, __pg)
			end
			__stdlib.pcall(__screen.Destroy, __screen)
			if __no_windows_left and __n_gui ~= nil then
				__stdlib.pcall(__n_gui.Destroy, __n_gui)
				__core.notify.gui = nil
				__core.env.notify_gui = nil
			end
		end)
	end

	local function __tab(__first: any, __second: any?): __tab_api
		local __tab_cfg: __tab_config = if __first == __win
			then (if __stdlib.type(__second) == "table" then __second else {})
			else (if __stdlib.type(__first) == "table" then __first else {})
		__h.ensure_plugin_cap(false)
		local __tab_mod: any = __core.tab
		local __tab_create = __tab_mod.__create or __tab_mod.create
		return __tab_create(__win, __tab_cfg)
	end

	local function __notify(__first: any, ...: any): any
		if __first == __win then
			return __notify_mod.__push(...)
		end
		return __notify_mod.__push(__first, ...)
	end

	local function __load(_self: any?, __opts: any?): __window_api
		return __h.load_window_config(__win, __opts)
	end

	__win.CompactPillActive = __compact_pill_active
	__win.compact_pill_active = __compact_pill_active
	__win.RefreshMinimized = __refresh_minimized
	__win.refresh_minimized = __refresh_minimized
	__win.Toggle = __toggle
	__win.toggle = __toggle
	__win.SetVisible = __set_visible
	__win.set_visible = __set_visible
	__win.Destroy = __destroy
	__win.destroy = __destroy
	__win.Tab = __tab
	__win.tab = __tab
	__win.CreateTab = __tab
	__win.create_tab = __tab
	__win.Notify = __notify
	__win.notify = __notify
	__win.Load = __load
	__win.load = __load
	__win.LoadConfig = __load
	__win.load_config = __load

	__util.__connect(__minimize_button.MouseButton1Click, function()
		__toggle(__win)
	end)

	__util.__connect(__svc.user_input.InputBegan, function(__input: InputObject, __processed: boolean)
		if __processed or __binds_mod.binding then
			return
		end
		if __input.KeyCode == __sync_toggle_key() then
			__toggle(__win)
		end
	end)

	if __core.env.mobile then
		local __handle: TextButton = __util.__create("TextButton", {
			Name = "Handle",
			Text = "",
			AutoButtonColor = false,
			AnchorPoint = __ctor.v2(0, 0.5),
			Position = __ctor.u2(0, 16, 0.28, 0),
			Size = __ctor.u2_off(46, 46),
			BackgroundTransparency = 0.05,
			BorderSizePixel = 0,
			Parent = __screen,
		}, { __util.__corner(__ctor.u(1, 0)), __util.__stroke("border", 1, 0.3) })
		__h.bind_theme(__handle, "BackgroundColor3", "surface")

		local __cfg_icon: any = __h.pick(__cfg, "Icon", "icon")
		__util.__image({
			Image = if __stdlib.type(__cfg_icon) == "string" and __cfg_icon ~= "" then __cfg_icon else "sparkles",
			Size = __ctor.u2_off(20, 20),
			AnchorPoint = __ctor.v2(0.5, 0.5),
			Position = __ctor.u2_scl(0.5, 0.5),
			ColorKey = "accent",
			Parent = __handle,
		})

		local __handle_drag: boolean = false
		local __handle_origin: Vector3? = nil
		local __handle_start: UDim2? = nil
		local __handle_moved: boolean = false

		__util.__connect(__handle.InputBegan, function(__input: InputObject)
			if __input.UserInputType ~= __enum.UserInputType.Touch then
				return
			end
			__handle_drag = true
			__handle_moved = false
			__handle_origin = __input.Position
			__handle_start = __handle.Position
		end)

		__util.__connect(__svc.user_input.InputChanged, function(__input: InputObject)
			if not __handle_drag or __input.UserInputType ~= __enum.UserInputType.Touch then
				return
			end
			if __handle_origin == nil or __handle_start == nil then
				return
			end
			local __delta: Vector3 = __input.Position - __handle_origin
			if __delta.Magnitude > 6 then
				__handle_moved = true
			end
			__handle.Position = __ctor.u2(
				__handle_start.X.Scale,
				__handle_start.X.Offset + __delta.X,
				__handle_start.Y.Scale,
				__handle_start.Y.Offset + __delta.Y
			)
		end)

		__util.__connect(__svc.user_input.InputEnded, function(__input: InputObject)
			if not __handle_drag or __input.UserInputType ~= __enum.UserInputType.Touch then
				return
			end
			__handle_drag = false
			if not __handle_moved then
				__toggle(__win)
			end
		end)
	end

	local __keybind_list: CanvasGroup = __util.__create("CanvasGroup", {
		Name = "KeybindList",
		AnchorPoint = __ctor.v2(0, 0.5),
		Position = __ctor.u2(0, -__KEYBIND_LIST_W, 0.5, 0),
		Size = __ctor.u2(0, __KEYBIND_LIST_W, 0, 0),
		AutomaticSize = __enum.AutomaticSize.Y,
		BackgroundTransparency = 0.02,
		GroupTransparency = 1,
		BorderSizePixel = 0,
		Visible = false,
		Parent = __layer,
	}, {
		__util.__corner(10),
		__util.__stroke("border", 1, 0.32),
		__util.__padding(10, 11, 12, 12),
		__util.__list(5),
	})
	__h.bind_theme(__keybind_list, "BackgroundColor3", "surface")

	__util.__label({
		Text = "KEYBINDS",
		TextSize = 10,
		Weight = __layout.weight.Bold,
		ColorKey = "muted",
		Size = __ctor.u2(1, 0, 0, 12),
		LayoutOrder = 0,
		Parent = __keybind_list,
	})

	local __keybind_empty: TextLabel = __util.__label({
		Text = "Nothing bound yet",
		TextSize = 11,
		ColorKey = "muted",
		Size = __ctor.u2(1, 0, 0, 16),
		LayoutOrder = 1,
		Parent = __keybind_list,
	})

	local __keybind_rows: { Frame } = {}
	local __keybind_list_open: boolean = false

	local function __refresh_keybind_list(): ()
		for _, __row: Frame in __stdlib.ipairs(__keybind_rows) do
			__row:Destroy()
		end
		__stdlib.table.clear(__keybind_rows)

		local __count: number = 0
		for _, __entry: any in __stdlib.ipairs(__zenthra.Binds) do
			local __entry_key: EnumItem? = __entry.Key or __entry.key
			if __entry_key ~= nil then
				__count = __count + 1
				local __row: Frame = __util.__create("Frame", {
					Size = __ctor.u2(1, 0, 0, 18),
					BackgroundTransparency = 1,
					LayoutOrder = __count + 1,
					Parent = __keybind_list,
				}, { __util.__flex_row(6) })

				__util.__label({
					Text = __entry.Label or __entry.label or "",
					TextSize = 11.5,
					ColorKey = "sub_text",
					TextTruncate = __enum.TextTruncate.AtEnd,
					Size = __ctor.u2(0, 0, 1, 0),
					LayoutOrder = 1,
					Parent = __row,
				}, { __util.__grow() })

				local __chip: Frame = __util.__create("Frame", {
					Size = __ctor.u2_off(0, 16),
					AutomaticSize = __enum.AutomaticSize.X,
					BackgroundTransparency = 0.4,
					BorderSizePixel = 0,
					LayoutOrder = 2,
					Parent = __row,
				}, {
					__util.__corner(5),
					__util.__stroke("border", 1, 0.25),
					__util.__padding(0, 0, 6, 6),
				})
				__h.bind_theme(__chip, "BackgroundColor3", "surface_alt")

				__util.__label({
					Text = __util.__key_name(__entry_key),
					TextSize = 10,
					Weight = __layout.weight.SemiBold,
					TextXAlignment = __enum.TextXAlignment.Center,
					AutomaticSize = __enum.AutomaticSize.X,
					Size = __ctor.u2_off(0, 16),
					Parent = __chip,
				})

				__stdlib.table.insert(__keybind_rows, __row)
			end
		end

		__keybind_empty.Visible = __count == 0
	end

	local function __set_keybind_list_visible(__vis: boolean): ()
		__keybind_list_open = __vis
		if __vis then
			__refresh_keybind_list()
			__keybind_list.Visible = true
			__util.__tween(__keybind_list, { Position = __ctor.u2(0, 18, 0.5, 0), GroupTransparency = 0 }, 0.34)
		else
			__util.__tween(__keybind_list, {
				Position = __ctor.u2(0, -__KEYBIND_LIST_W, 0.5, 0),
				GroupTransparency = 1,
			}, 0.28, __layout.ease, __layout.ease_in)
			__stdlib.task.delay(0.3, function()
				if not __keybind_list_open then
					__keybind_list.Visible = false
				end
			end)
		end
	end

	if __binds_mod and __stdlib.type(__binds_mod.__on_changed) == "function" then
		__binds_mod.__on_changed(function()
			if __keybind_list_open then
				__refresh_keybind_list()
			end
		end)
	end

	if __h.pick(__cfg, "ConfigTab", "config_tab") ~= false then
		local __mount_cfg: any = __core.window.__mount_config_tab or __core.window.mount_config_tab
		if __stdlib.type(__mount_cfg) == "function" then
			__stdlib.pcall(__mount_cfg, __win, __preloaded_autoload)
		end
	end

	local __tab_mod_init: any = __core.tab
	local __tab_create_fn = __tab_mod_init.__create or __tab_mod_init.create
	local __gui_tab: __tab_api = __tab_create_fn(__win, {
		Title = "Gui",
		Icon = "settings",
		Internal = true,
		LayoutOrder = 9999,
	})
	__win.GuiTab = __gui_tab
	__win.gui_tab = __gui_tab

	local __interface: __module_api = __gui_tab:Module({
		Title = "Interface",
		Description = "Window behavior",
		Side = "Left",
		Toggleable = false,
	})

	__interface:Toggle({
		Title = "Hide on minimized",
		Flag = "zenthra_hide_minimized",
		Default = false,
		Keybind = false,
		Callback = function(__state_val: boolean)
			if __state_val and __minimized then
				__set_minimized(false)
			end
		end,
	})

	__interface:Toggle({
		Title = "Start minimized",
		Flag = "zenthra_start_minimized",
		Default = false,
		Keybind = false,
	})

	__interface:Toggle({
		Title = "Compact when minimized",
		Flag = "zenthra_compact_minimized",
		Default = false,
		Keybind = false,
		Callback = function()
			__refresh_minimized(__win)
		end,
	})

	__interface:Toggle({
		Title = "Keybind list",
		Flag = "zenthra_keybind_list",
		Default = false,
		Keybind = false,
		Callback = __set_keybind_list_visible,
	})

	local __toggle_key_ctrl: __controller = __interface:Keybind({
		Title = "Toggle key",
		Flag = "zenthra_toggle_key",
		Default = __win.ToggleKey,
		Changed = function(__kc: EnumItem?)
			__set_toggle_key(__kc)
		end,
	})
	if __toggle_key_ctrl.Value ~= nil then
		__set_toggle_key(__toggle_key_ctrl.Value)
	end

	__interface:Button({
		Title = "Unload UI",
		Callback = function()
			__destroy(__win)
		end,
	})

	local __notifications: __module_api = __gui_tab:Module({
		Title = "Notifications",
		Description = "Where toasts appear",
		Side = "Right",
		Toggleable = false,
	})

	local __current_notify_pos: string = if __notify_mod and __stdlib.type(__notify_mod.__get_position) == "function"
		then __notify_mod.__get_position()
		else __core.notify.position

	__notifications:Dropdown({
		Title = "Position",
		Flag = "zenthra_notify_position",
		Options = __zenthra.NotifyPositions,
		Default = __current_notify_pos,
		Callback = function(__val: any)
			if
				__stdlib.type(__val) == "string"
				and __notify_mod
				and __stdlib.type(__notify_mod.__set_position) == "function"
			then
				__notify_mod.__set_position(__val)
			end
		end,
	})

	__notifications:Button({
		Title = "Preview",
		Callback = function()
			__notify_mod.__push({
				Title = "Zenthra",
				Text = "Sample notification in the selected corner.",
				Type = "success",
			})
		end,
	})

	__notifications:Button({
		Title = "Preview (Content)",
		Callback = function()
			__notify_mod.__push({
				Title = "Zenthra",
				Content = "Same toast using Content instead of Text.",
				Type = "info",
			})
		end,
	})

	local __ok_extras: boolean = __stdlib.pcall(function()
		__win.ModuleTransparency = __stdlib.tonumber(__core.state.saved.gui_module_transparency) or 0
		__win.module_transparency = __win.ModuleTransparency

		local function __apply_module_transparency(__raw_val: any): ()
			local __val: number = __stdlib.math.clamp(__stdlib.tonumber(__raw_val) or 0, 0, 1)
			__win.ModuleTransparency = __val
			__win.module_transparency = __val
			local __transparency: number = __MODULE_BASE_TRANSPARENCY + (1 - __MODULE_BASE_TRANSPARENCY) * __val
			if __stdlib.type(__win.Tabs) == "table" then
				for _, __tab_entry: any in __stdlib.ipairs(__win.Tabs) do
					local __mods: any = __tab_entry.Modules or __tab_entry.modules
					if __stdlib.type(__mods) == "table" then
						for _, __mod: any in __stdlib.ipairs(__mods) do
							local __frame: Frame? = __mod.Frame or __mod.frame
							if __frame ~= nil and __frame.Parent ~= nil then
								__frame.BackgroundTransparency = __transparency
							end
						end
					end
				end
			end
			if __sidebar ~= nil then
				__sidebar.BackgroundTransparency = __SIDEBAR_BASE_TRANSPARENCY
					+ (1 - __SIDEBAR_BASE_TRANSPARENCY) * __val
			end
		end
		__win.ApplyModuleTransparency = __apply_module_transparency
		__win.apply_module_transparency = __apply_module_transparency

		local __theme_keys: { { title: string, flag: string, key: string } } = {
			{ title = "Main color", flag = "gui_theme_background", key = "background" },
			{ title = "Secondary", flag = "gui_theme_surface", key = "surface" },
			{ title = "Accent", flag = "gui_theme_accent", key = "accent" },
			{ title = "Stroke", flag = "gui_theme_border", key = "border" },
			{ title = "Text", flag = "gui_theme_text", key = "text" },
			{ title = "Subtext", flag = "gui_theme_subtext", key = "sub_text" },
		}

		local __appearance: __module_api = __gui_tab:Module({
			Title = "Appearance",
			Description = "Customize the menu colors",
			Side = "Right",
			Toggleable = false,
		})

		local __theme_pickers: { [string]: __controller } = {}
		for _, __entry in __stdlib.ipairs(__theme_keys) do
			__theme_pickers[__entry.key] = __appearance:Colorpicker({
				Title = __entry.title,
				Flag = __entry.flag,
				Default = __h.theme_color(__entry.key),
				Callback = function(__color: Color3)
					if __theme_mod and __stdlib.type(__theme_mod.__set) == "function" then
						__stdlib.pcall(__theme_mod.__set, { [__entry.key] = __color })
					end
				end,
			})
		end

		local __transparency_slider: __controller = __appearance:Slider({
			Title = "Module transparency",
			Flag = "gui_module_transparency",
			Min = 0,
			Max = 1,
			Decimals = 2,
			Default = 0,
			Callback = __apply_module_transparency,
		})

		__appearance:Button({
			Title = "Restore default theme",
			Callback = function()
				if __theme_mod and __stdlib.type(__theme_mod.__reset) == "function" then
					__stdlib.pcall(__theme_mod.__reset)
				end
				for _, __entry in __stdlib.ipairs(__theme_keys) do
					local __picker: __controller? = __theme_pickers[__entry.key]
					local __col: Color3 = __h.theme_color(__entry.key)
					if __picker ~= nil then
						local __picker_set = __picker.Set
						if __stdlib.type(__picker_set) == "function" and __picker_set ~= nil then
							__stdlib.pcall(__picker_set, __picker, __col, true)
						end
					end
				end
				if __transparency_slider ~= nil then
					local __slider_set = __transparency_slider.Set
					if __stdlib.type(__slider_set) == "function" and __slider_set ~= nil then
						__stdlib.pcall(__slider_set, __transparency_slider, 0)
					else
						__apply_module_transparency(0)
					end
				else
					__apply_module_transparency(0)
				end
			end,
		})

		__stdlib.task.defer(function()
			__apply_module_transparency(__zenthra.Flags.gui_module_transparency)
		end)

		local __media: any = __core.media or __zenthra.Media
		if __stdlib.type(__media) == "table" then
			local function __apply_background(__selected: any): ()
				__h.call_media("__apply", "Apply", __selected or __zenthra.Flags.gui_background_image, __win)
			end

			local __bg: __module_api = __gui_tab:Module({
				Title = "Background",
				Description = "Image, GIF or video via API",
				Side = "Left",
				Toggleable = false,
			})

			local __initial_list: { string } = __h.call_media("__list", "List") or { "None" }
			local __dropdown: __controller = __bg:Dropdown({
				Title = "Media",
				Flag = "gui_background_image",
				Options = __initial_list,
				Default = __zenthra.Flags.gui_background_image or "None",
				MaxVisible = 7,
				Callback = function(__val: any)
					if __stdlib.type(__val) == "table" then
						__val = __val[1]
					end
					__apply_background(__val)
				end,
			})

			__bg:Slider({
				Title = "Media Opacity",
				Flag = "gui_bg_image_opacity",
				Min = 0,
				Max = 1,
				Default = __stdlib.tonumber(__zenthra.Flags.gui_bg_image_opacity) or 0.45,
				Decimals = 2,
				Callback = function(__val: number)
					__h.call_media("__set_opacity", "SetOpacity", __val, __win)
				end,
			})

			__bg:Input({
				Title = "Media URL",
				Flag = "gui_bg_url",
				Placeholder = "https://... or rbxassetid://",
			})

			__bg:Input({
				Title = "Save as",
				Flag = "gui_bg_save_name",
				Placeholder = "Name for the file",
			})

			__bg:Button({
				Title = "Download and use",
				Callback = function()
					local __str = __stdlib.string
					local __url: any = __zenthra.Flags.gui_bg_url
					if __stdlib.type(__url) ~= "string" or __url == "" then
						__notify_mod.__push({
							Title = "Background",
							Content = "Paste a URL first",
							Type = "error",
							Duration = 3,
						})
						return
					end
					__url = __str.gsub(__str.gsub(__url, "^%s+", ""), "%s+$", "")
					if __str.match(__url, "^%d+$") ~= nil then
						__url = "rbxassetid://" .. __url
					end
					if __str.find(__url, "rbxassetid://", 1, true) ~= nil then
						__zenthra.Flags.gui_background_image = __url
						if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
							__stdlib.pcall(__config_mod.__save)
						end
						__apply_background(__url)
						if __dropdown ~= nil then
							local __set_val = __dropdown.Set
							if __stdlib.type(__set_val) == "function" and __set_val ~= nil then
								__stdlib.pcall(__set_val, __dropdown, __url, true)
							end
						end
						__notify_mod.__push({
							Title = "Background",
							Content = "Applied",
							Type = "success",
							Duration = 2,
						})
						return
					end
					__notify_mod.__push({
						Title = "Background",
						Content = "Converting via API...",
						Type = "info",
						Duration = 4,
					})
					__stdlib.task.spawn(function()
						local __ok_save: any, __result: any = __h.call_media(
							"__save",
							"Save",
							__url,
							__zenthra.Flags.gui_bg_save_name
						)
						if __win._destroying then
							return
						end
						if not __ok_save then
							__notify_mod.__push({
								Title = "Background",
								Content = __stdlib.tostring(__result),
								Type = "error",
								Duration = 5,
							})
							return
						end
						__zenthra.Flags.gui_background_image = __result
						if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
							__stdlib.pcall(__config_mod.__save)
						end
						__apply_background(__result)
						if __dropdown ~= nil then
							local __set_opts = __dropdown.SetOptions
							if __stdlib.type(__set_opts) == "function" and __set_opts ~= nil then
								__set_opts(__dropdown, __h.call_media("__list", "List") or { "None" })
								local __set_val = __dropdown.Set
								if __stdlib.type(__set_val) == "function" and __set_val ~= nil then
									__stdlib.pcall(__set_val, __dropdown, __result, true)
								end
							end
						end
						__notify_mod.__push({
							Title = "Background",
							Content = "Applied: " .. __stdlib.tostring(__result),
							Type = "success",
							Duration = 3,
						})
					end)
				end,
			})

			__bg:Button({
				Title = "Refresh list",
				Callback = function()
					if __dropdown ~= nil then
						local __set_opts = __dropdown.SetOptions
						if __stdlib.type(__set_opts) == "function" and __set_opts ~= nil then
							__set_opts(__dropdown, __h.call_media("__list", "List") or { "None" })
						end
					end
				end,
			})

			local __bg_delete_confirm: boolean = false
			__bg:Button({
				Title = "Delete Background",
				Callback = function()
					local __selected: any = __zenthra.Flags.gui_background_image
					if __stdlib.type(__selected) == "table" then
						__selected = __selected[1]
					end
					if __stdlib.type(__selected) ~= "string" or __selected == "None" or __selected == "" then
						__bg_delete_confirm = false
						__notify_mod.__push({
							Title = "Background",
							Content = "Select an image first",
							Type = "error",
							Duration = 3,
						})
						return
					end
					if not __bg_delete_confirm then
						__bg_delete_confirm = true
						__notify_mod.__push({
							Title = "Background",
							Content = "Are you sure? Click again to delete '" .. __stdlib.tostring(__selected) .. "'",
							Type = "warning",
							Duration = 5,
						})
						__stdlib.task.delay(5, function()
							__bg_delete_confirm = false
						end)
						return
					end
					__bg_delete_confirm = false
					local __ok_del: any, __result: any = __h.call_media("__delete", "Delete", __selected)
					if __ok_del then
						__zenthra.Flags.gui_background_image = "None"
						if __config_mod and __stdlib.type(__config_mod.__save) == "function" then
							__stdlib.pcall(__config_mod.__save)
						end
						__h.call_media("__stop", "Stop", __win)
						if __dropdown ~= nil then
							local __set_opts = __dropdown.SetOptions
							if __stdlib.type(__set_opts) == "function" and __set_opts ~= nil then
								__set_opts(__dropdown, __h.call_media("__list", "List") or { "None" })
							end
							local __set_val = __dropdown.Set
							if __stdlib.type(__set_val) == "function" and __set_val ~= nil then
								__stdlib.pcall(__set_val, __dropdown, "None", true)
							end
						end
						__notify_mod.__push({
							Title = "Background",
							Content = "Deleted " .. __stdlib.tostring(__result),
							Type = "success",
							Duration = 3,
						})
					else
						__notify_mod.__push({
							Title = "Background",
							Content = __stdlib.tostring(__result),
							Type = "error",
							Duration = 4,
						})
					end
				end,
			})

			__stdlib.task.defer(function()
				if __win._destroying then
					return
				end
				__h.call_media(
					"__set_opacity",
					"SetOpacity",
					__stdlib.tonumber(__zenthra.Flags.gui_bg_image_opacity) or 0.45,
					__win
				)
				__apply_background(nil)
			end)
		end
	end)
	local _unused_extras_ok = __ok_extras

	local __start_hidden: boolean = __core.state.saved.zenthra_start_minimized == true
	__stdlib.task.defer(function()
		if __win._destroying then
			return
		end
		if __start_hidden then
			__win.Open = false
			__win.open = false
			__h.set_cursor_active(false)
			__h.call_media("__set_paused", "SetPaused", true)
			__holder.Visible = false
			__shadow.Visible = false
		else
			__set_visible(__win, true)
		end
	end)

	__stdlib.table.insert(__zenthra.Windows, __win)
	return __win
end

__core.window.__open = __open
__core.window.open = __open
__core.window.__bind_game_cursor = __h.bind_game_cursor
__core.window.bind_game_cursor = __h.bind_game_cursor
__core.window.BindGameCursor = __h.bind_game_cursor

return __core.window
end

__modules["init"] = function(): any
__require("core/runtime")
local __state: __state_bundle = __require("core/state")
__require("core/env")
__require("core/icons")
__require("core/util")
__require("core/theme")
__require("core/config")
__require("core/notify")
__require("core/binds")

__require("components/option_root")
__require("components/toggle")
__require("components/slider")
__require("components/dropdown")
__require("components/keybind")
__require("components/input")
__require("components/button")
__require("components/colorpicker")
__require("components/display")

__require("layout/module_card")
__require("layout/page")
__require("layout/tab")
__require("media/media_manager")
__require("window/config_tab")
__require("window/window")


local __core: __core_bus = __state.core
local __core_proxy: __core_proxy = __state.core_proxy
local __zenthra: __zenthra_api = __state.zenthra

local function __api<R...>(__fn: (...any) -> R...): (...any) -> R...
	return function(__first: any, ...: any): R...
		if __first == __zenthra then
			return __fn(...)
		end
		return __fn(__first, ...)
	end
end

local __window_open = __api(function(__config: __window_config?): __window_api
	local __open_fn: any = __core.window.__open or __core.window.open
	return __open_fn(__config)
end)

local __notify_push = __api(function(__options: any, __text: string?): any
	local __push_fn: any = __core.notify.__push or __core.notify.push
	return __push_fn(__options, __text)
end)

local __theme_set = __api(function(__overrides: __theme_overrides?): ()
	local __set_fn: any = __core.theme.__set or __core.theme.set
	__set_fn(__overrides)
end)

local __theme_set_accent = __api(function(__color: Color3): ()
	local __accent_fn: any = __core.theme.__set_accent or __core.theme.set_accent
	__accent_fn(__color)
end)

local __theme_reset = __api(function(): ()
	local __reset_fn: any = __core.theme.__reset or __core.theme.reset
	__reset_fn()
end)

local __notify_set_position = __api(function(__name: string): boolean
	local __set_pos_fn: any = __core.notify.__set_position or __core.notify.set_position
	return __set_pos_fn(__name)
end)

local __notify_get_position = __api(function(): string
	local __get_pos_fn: any = __core.notify.__get_position or __core.notify.get_position
	return __get_pos_fn()
end)

local __binds_on_changed = __api(function(__listener: () -> ()): any
	local __on_changed_fn: any = __core.binds.__on_changed or __core.binds.on_changed
	return __on_changed_fn(__listener)
end)

local __config_save = __api(function(): ()
	local __save_fn: any = __core.config.__save or __core.config.save
	__save_fn()
end)

local __config_list = __api(function(): { string }
	local __list_fn: any = __core.config.__list_profiles or __core.config.list_profiles
	return __list_fn()
end)

local __config_save_profile = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__save_profile or __core.config.save_profile
	return __fn(__name)
end)

local __config_load_profile = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__load_profile or __core.config.load_profile
	return __fn(__name)
end)

local __config_delete_profile = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__delete_profile or __core.config.delete_profile
	return __fn(__name)
end)

local __config_get_autoload = __api(function(): string
	local __fn: any = __core.config.__get_autoload or __core.config.get_autoload
	return __fn()
end)

local __config_set_autoload = __api(function(__name: any): (boolean, any)
	local __fn: any = __core.config.__set_autoload or __core.config.set_autoload
	return __fn(__name)
end)

local __config_export = __api(function(__format: string?): (string?, string?)
	local __fn: any = __core.config.__export_string or __core.config.export_string
	return __fn(__format)
end)

local __config_import = __api(function(__raw: any): (boolean, any)
	local __fn: any = __core.config.__import_string or __core.config.import_string
	return __fn(__raw)
end)

local __config_apply = __api(function(__payload: any, __save_after: boolean?): (boolean, any)
	local __fn: any = __core.config.__apply_payload or __core.config.apply_payload
	return __fn(__payload, __save_after)
end)

local __flag_get = __api(function(__flag: string): any
	return __zenthra.Flags[__flag]
end)

local __init_self = __api(function(): __zenthra_api
	return __zenthra
end)

__zenthra.Core = __core_proxy
__zenthra.Window = __window_open
__zenthra.CreateWindow = __window_open
__zenthra.Notify = __notify_push
__zenthra.SetTheme = __theme_set
__zenthra.SetAccent = __theme_set_accent
__zenthra.ResetTheme = __theme_reset
__zenthra.SetNotifyPosition = __notify_set_position
__zenthra.GetNotifyPosition = __notify_get_position
__zenthra.OnBindsChanged = __binds_on_changed
__zenthra.SaveConfig = __config_save
__zenthra.ListConfigs = __config_list
__zenthra.SaveConfigProfile = __config_save_profile
__zenthra.LoadConfigProfile = __config_load_profile
__zenthra.DeleteConfigProfile = __config_delete_profile
__zenthra.GetAutoloadConfig = __config_get_autoload
__zenthra.SetAutoloadConfig = __config_set_autoload
__zenthra.ExportConfig = __config_export
__zenthra.ImportConfig = __config_import
__zenthra.ApplyConfig = __config_apply
__zenthra.GetFlag = __flag_get
__zenthra.Init = __init_self

__zenthra.core = __core_proxy
__zenthra.window = __window_open
__zenthra.create_window = __window_open
__zenthra.notify = __notify_push
__zenthra.set_theme = __theme_set
__zenthra.set_accent = __theme_set_accent
__zenthra.reset_theme = __theme_reset
__zenthra.set_notify_position = __notify_set_position
__zenthra.get_notify_position = __notify_get_position
__zenthra.on_binds_changed = __binds_on_changed
__zenthra.save_config = __config_save
__zenthra.list_configs = __config_list
__zenthra.save_config_profile = __config_save_profile
__zenthra.load_config_profile = __config_load_profile
__zenthra.delete_config_profile = __config_delete_profile
__zenthra.get_autoload_config = __config_get_autoload
__zenthra.set_autoload_config = __config_set_autoload
__zenthra.export_config = __config_export
__zenthra.import_config = __config_import
__zenthra.apply_config = __config_apply
__zenthra.get_flag = __flag_get
__zenthra.init = __init_self

return __zenthra
end

return __require("init")
