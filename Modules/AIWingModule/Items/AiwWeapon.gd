extends ItemBase

# The sentient weapon. No charges, no price and no tags that would put it into
# shops, loot or onto NPCs: the embedding cradle is the only place to get it.
# It isn't illegal for now. Return [ItemTag.Illegal] from getTags() to change that.

const AiwWeaponDB = preload("res://Modules/AIWingModule/AiwWeaponDB.gd")

func _init():
	id = "AiwWeapon"

func getMindID() -> String:
	return AiwWeaponDB.getActiveID()

func getVisibleName():
	return AiwWeaponDB.getName(getMindID())

func getA():
	return "" # It's a name

func getDescription():
	var mindID = getMindID()
	if(mindID == ""):
		return "A baton of pale metal with a hollow in the grip, just big enough for a bead of glass."
	
	var mind = AiwWeaponDB.MINDS[mindID]
	var damageName = "lust" if mindID == "tempter" else "physical"
	var text = "A baton of pale metal with a mind of its own. "+mind["desc"]
	text += "\nDoes "+Util.dmgRangeArrayStr(AiwWeaponDB.getDamageRange(mindID))+" "+damageName+" damage. Never runs out of charge."
	text += "\nPersonality: "+mind["name"]
	text += "\nBond: "+AiwWeaponDB.getBondText(mindID)
	return text

func getAttacks():
	var mindID = getMindID()
	if(mindID == ""):
		return []
	if(AiwWeaponDB.hasSpecial(mindID)):
		return ["AiwWeaponAttack", "AiwWeaponSpecialAttack"]
	return ["AiwWeaponAttack"]

func getPossibleActions():
	if(getMindID() == ""):
		return []
	return [
		{
			"name": "Talk",
			"scene": "AiwWeaponTalkScene",
			"description": "Have a conversation with "+getVisibleName(),
			"onlyWhenCalm": true,
		},
	]

func getTags():
	return []

func canSell():
	return false

func isImportant():
	return true

func getItemCategory():
	return ItemCategory.Weapons

func getInventoryImage():
	# Placeholder icon until custom art exists
	return "res://Images/Items/weapon/stunbaton.png"

func getInventoryImageColor():
	var mindID = getMindID()
	return AiwWeaponDB.MINDS[mindID]["item_color"] if mindID != "" else Color.white
