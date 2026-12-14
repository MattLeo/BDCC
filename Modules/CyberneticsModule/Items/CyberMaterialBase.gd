extends ItemBase

# Shared base for crafting materials found around the hidden lab.

func getVisibleName():
	return "Material"

func getPrice():
	return 1

func canSell():
	return true

func canCombine():
	return true

func getItemCategory():
	return ItemCategory.Generic

func getInventoryImage():
	# Placeholder icon until custom art exists
	return "res://Images/Items/generic/chip.png"
