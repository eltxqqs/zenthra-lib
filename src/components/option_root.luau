--!strict

local __types = require("../types/zenthra_types")
local __state: __types.__state_bundle = require("../core/state")
require("../core/util")

local __rt: __types.__runtime = __state.rt
local __core: __types.__core_bus = __state.core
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
