--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")

type __runtime = __types.__runtime
type __core_bus = __types.__core_bus
type __page_factory = __types.__page_factory

export type __page_handle = {
	root: CanvasGroup,
	Root: CanvasGroup,
	page: CanvasGroup,
	Page: CanvasGroup,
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

local function __create_page(parent: Instance): (CanvasGroup, ScrollingFrame, Frame, Frame)
	local __util: any = __core.util

	local __page: CanvasGroup = __util.__create("CanvasGroup", {
		Name = "Page",
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		Visible = false,
		Parent = parent,
	}) :: CanvasGroup

	local __scroller: ScrollingFrame = __util.__create("ScrollingFrame", {
		Size = __u2_scl(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageTransparency = 0.45,
		AutomaticCanvasSize = __enum.AutomaticSize.Y,
		CanvasSize = __u2(),
		ScrollingDirection = __enum.ScrollingDirection.Y,
		TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
		BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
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

local function __create_handle(parent: Instance): __page_handle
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
__page_mod.__create = __create_page
__page_mod.create = __create_page
__page_mod.Create = __create_page
__page_mod.__create_handle = __create_handle
__page_mod.create_handle = __create_handle
__page_mod.CreateHandle = __create_handle
__page_mod.__next_column = __next_column
__page_mod.next_column = __next_column
__page_mod.NextColumn = __next_column
__page_mod.__add = __add_to_columns
__page_mod.add = __add_to_columns
__page_mod.Add = __add_to_columns

return __page_mod
