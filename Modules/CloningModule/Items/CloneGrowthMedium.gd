extends ItemBase

func _init():
	id = "CloneGrowthMedium"

func getVisibleName():
	return "Growth medium"

func getDescription():
	return "A sealed canister of thick, faintly glowing gel. Enough to feed one clone from the first cell to a fully grown adult."

func getPrice():
	return 5

func canSell():
	return true

func canCombine():
	return true

func getItemCategory():
	return ItemCategory.Generic

func getInventoryImage():
	# Placeholder icon until custom art exists
	return "res://Images/Items/medical/water-bottle-blue.png"
