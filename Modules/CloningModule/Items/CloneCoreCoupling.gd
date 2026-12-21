extends ItemBase

func _init():
	id = "CloneCoreCoupling"

func getVisibleName():
	return "Power coupling"

func getDescription():
	return "A palm-sized ring of the same pale material as the hidden lab's walls. It hums faintly and is always slightly warm. The damaged core in the sealed shaft is missing a few of these."

func getPrice():
	return 0

func canSell():
	return false

func canCombine():
	return true

func isImportant():
	return true

func getItemCategory():
	return ItemCategory.Generic

func getInventoryImage():
	# Placeholder icon until custom art exists
	return "res://Images/Items/equipment/ring.png"
