data:extend({
	{
		type = "int-setting",
		name = "item_stack_multiplier",
		order = "aa",
		setting_type = "startup",
		default_value = 1,
		minimum_value = 1,
		maximum_value = 500,
    },
		{
		type = "int-setting",
		name = "rocket_cost_multiplier",
		order = "aa",
		setting_type = "startup",
		default_value = 1,
		minimum_value = 1,
		maximum_value = 1000,
    },
	{
		type = "string-setting",
		name = "all-item-types",
		order = "ac",
		setting_type = "startup",
		default_value = "item, ammo, capsule, module, repair-tool, item-with-entity-data, rail-planner, gun",
		allow_blank = true
	}
})