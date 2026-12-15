--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("../core/theme")
require("./option_root")

type __button_config = __types.__button_config
type __controller = __types.__controller

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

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
