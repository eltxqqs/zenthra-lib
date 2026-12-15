--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")
require("./option_root")

type __paragraph_config = __types.__paragraph_config
type __divider_config = __types.__divider_config
type __controller = __types.__controller

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
local __zenthra: __types.__zenthra_api = __state.zenthra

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
