--!strict

local __types = require("../types/zenthra_types")
local __assets: __types.__assets_catalog = require("../assets/assets")

type __exec_api = __types.__exec_api
type __ctor_api = __types.__ctor_api
type __stdlib_api = __types.__stdlib_api
type __service_map = __types.__service_map
type __tween_presets = __types.__tween_presets
type __layout_metrics = __types.__layout_metrics
type __runtime = __types.__runtime

local __typeof = typeof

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
	setidentity = ((__typeof(setthreadidentity) == "function") and setthreadidentity)
		or ((__typeof(set_thread_identity) == "function") and set_thread_identity)
		or ((__typeof(setidentity) == "function") and setidentity)
		or nil,
	getidentity = ((__typeof(getthreadidentity) == "function") and getthreadidentity)
		or ((__typeof(get_thread_identity) == "function") and get_thread_identity)
		or ((__typeof(getidentity) == "function") and getidentity)
		or nil,
}

local __cloneref: <T>(object: T) -> T = (__typeof(cloneref) == "function") and cloneref
	or function<T>(object: T): T
		return object
	end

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

local __game_inst: any = game
local __players: any = __cloneref(__game_inst:GetService("Players"))
local __replicated_storage: any = __cloneref(__game_inst:GetService("ReplicatedStorage"))
local __collection_service: any = __cloneref(__game_inst:GetService("CollectionService"))
local __run: any = __cloneref(__game_inst:GetService("RunService"))
local __tween: any = __cloneref(__game_inst:GetService("TweenService"))
local __user_input: any = __cloneref(__game_inst:GetService("UserInputService"))
local __workspace: any = __cloneref(__game_inst:GetService("Workspace"))
local __gui: any = __cloneref(__game_inst:GetService("GuiService"))
local __http: any = __cloneref(__game_inst:GetService("HttpService"))
local __core_gui: any = __cloneref(__game_inst:GetService("CoreGui"))
local __local_player: any = __players.LocalPlayer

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
	core_gui = __core_gui,
	local_player = __local_player,
}

local __is_mobile: boolean = (__user_input.TouchEnabled == true) and (__user_input.KeyboardEnabled ~= true)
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
