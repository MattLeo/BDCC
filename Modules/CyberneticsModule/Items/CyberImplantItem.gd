extends ItemBase

# A crafted cybernetic implant, waiting to be installed at the lab's implant machine.
# One item id covers every implant type; implantID says which one it is.

const CyberImplantDB = preload("res://Modules/CyberneticsModule/CyberImplantDB.gd")

var implantID = "optics"

func _init():
	id = "CyberImplant"

func setImplantID(newID):
	implantID = newID

func getVisibleName():
	return CyberImplantDB.getImplantName(implantID)

func getDescription():
	var implant = CyberImplantDB.getImplant(implantID)
	return str(implant.get("desc", ""))+"\n\nLocation: "+CyberImplantDB.getLocationName(implant.get("location", ""))+"\nEffect: "+CyberImplantDB.getEffectsText(implantID)+"\n\nNeeds to be installed at the implant machine in the hidden lab."

func getPrice():
	return 0

func canSell():
	return false

func canCombine():
	return true

func tryCombine(_otherItem):
	if(implantID != _otherItem.implantID):
		return false
	return .tryCombine(_otherItem)

func getItemCategory():
	return ItemCategory.Generic

func saveData():
	var data = .saveData()
	data["implantID"] = implantID
	return data

func loadData(data):
	.loadData(data)
	implantID = SAVE.loadVar(data, "implantID", "optics")

func getInventoryImage():
	# Placeholder icon until custom art exists
	return "res://Images/Items/generic/chip.png"
