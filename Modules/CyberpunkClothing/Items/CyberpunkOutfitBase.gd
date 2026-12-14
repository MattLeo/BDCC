extends ItemBase

# Shared behaviour for the cyberpunk outfits. Each outfit is a full Body-slot
# outfit (top + pants), like the core Leather Jacket. Subclasses set id, name,
# description, model folder and whether the top has sleeves.

const MODELS = "res://Modules/CyberpunkClothing/Models/"

var visibleName = "Cyberpunk outfit"
var description = ""
var modelName = ""
var topName = "top"         # used in the put on / take off text
var bottomName = "pants"
var sleeves = "long"        # "long", "short" or "none"; short/none leave the arms visible

func getVisibleName():
	return visibleName

func getDescription():
	return description

func getClothingSlot():
	return InventorySlot.Body

func getBuffs():
	return []

func getPrice():
	return 15

func getTags():
	return [ItemTag.SoldByUnderwearVendomat]

func getTakingOffStringLong(withS):
	if(withS):
		return "takes off your "+topName+" and pulls down the "+bottomName
	else:
		return "take off your "+topName+" and pull down the "+bottomName

func getPuttingOnStringLong(withS):
	if(withS):
		return "puts on your "+topName+" and the "+bottomName
	else:
		return "put on your "+topName+" and the "+bottomName

func generateItemState():
	itemState = SimpleRemoveState.new()
	itemState.revealAnim = "ClothingFullOpen"

func getRiggedParts(_character):
	if(itemState.isRemoved()):
		return null
	return {
		"clothing": MODELS+modelName+"/"+modelName+".tscn",
	}

func getHidesParts(_character):
	if(itemState.isRemoved()):
		return null
	var removed = {
		BodypartSlot.Body: true,
		BodypartSlot.Legs: true,
		BodypartSlot.Breasts: true,
		"panties": true,
		"bra": true,
		"top": true,
	}
	if(sleeves == "long"):
		removed[BodypartSlot.Arms] = true
	if(!itemState.areShortsPulledDown() && !itemState.isDamaged()):
		removed[BodypartSlot.Penis] = true
	return removed
