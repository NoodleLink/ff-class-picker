extends Node

var selections : Array = []

func toggleSelection(additive: Selection):
	if additive not in selections:
		selections.append(additive)
		additive.self_modulate = Color("ffffff")
	else:
		print_debug(additive, " already in \"selections\" array, removing instead")
		removeSelection(additive)

func removeSelection(remove: Selection):
	if remove in selections:
		selections.erase(remove)
	remove.self_modulate = Color("505050")

func getRandomJob() -> Selection:
	if len(selections) > 0:
		var upperBounds := len(selections) - 1
		var random := randi_range(0, upperBounds)
		return selections[random]
	else:
		print_debug("Randomization attempted with 0 jobs selected, returning dummy")
		var dummy = Selection.new()
		dummy.name = "Please Select Jobs"
		dummy.icon = load("res://Job Icons/All-Rounder_Icon_1.png")
		return dummy
