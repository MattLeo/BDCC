extends Reference

# Placeholder cybernetics. Matt plans to replace these and add new mechanics later.
# Each implant goes into one body location; only one implant per location.

const LOCATIONS = ["eyes", "arms", "legs", "torso", "spine", "core"]

const LOCATION_NAMES = {
	"eyes": "Eyes",
	"arms": "Arms",
	"legs": "Legs",
	"torso": "Torso",
	"spine": "Spine",
	"core": "Power core",
}

const MATERIAL_NAMES = {
	"CyberScrapAlloy": "scrap alloy",
	"CyberCircuitBoard": "circuit board",
	"CyberPowerCell": "power cell",
	"CyberBioGel": "bio-gel",
}

const IMPLANTS = {
	"optics": {
		"name": "Targeting optics",
		"location": "eyes",
		"desc": "Replacement lenses that overlay aim assist on everything you look at.",
		"buffs": [["AccuracyBuff", 15]],
		"recipe": {"CyberCircuitBoard": 2, "CyberPowerCell": 1},
	},
	"servoarms": {
		"name": "Servo-reinforced arms",
		"location": "arms",
		"desc": "Servo bundles laced along the bones of your arms. Every swing hits harder.",
		"buffs": [["MeleeDamageBuff", 20]],
		"recipe": {"CyberScrapAlloy": 3, "CyberCircuitBoard": 1, "CyberPowerCell": 1},
	},
	"legactuators": {
		"name": "Leg actuators",
		"location": "legs",
		"desc": "Spring-loaded actuators in your calves and thighs that make you quicker on your feet.",
		"buffs": [["DodgeChanceBuff", 10]],
		"recipe": {"CyberScrapAlloy": 3, "CyberCircuitBoard": 1},
	},
	"plating": {
		"name": "Subdermal plating",
		"location": "torso",
		"desc": "Thin alloy plates grown under the skin of your torso.",
		"buffs": [["PhysicalArmorBuff", 5]],
		"recipe": {"CyberScrapAlloy": 4, "CyberBioGel": 1},
	},
	"dampener": {
		"name": "Neural dampener",
		"location": "spine",
		"desc": "A spinal implant that filters out some of the signals your body would rather you didn't get.",
		"buffs": [["ReceivedLustDamageBuff", -20]],
		"recipe": {"CyberCircuitBoard": 2, "CyberBioGel": 2},
	},
	"powercore": {
		"name": "Auxiliary power core",
		"location": "core",
		"desc": "A small reactor tucked under your ribs that keeps you going long after you should've dropped.",
		"buffs": [["MaxStaminaBuff", 30]],
		"recipe": {"CyberPowerCell": 2, "CyberCircuitBoard": 1, "CyberScrapAlloy": 1},
	},
}

static func getImplantIDs() -> Array:
	return IMPLANTS.keys()

static func hasImplant(implantID) -> bool:
	return IMPLANTS.has(implantID)

static func getImplant(implantID) -> Dictionary:
	if(!IMPLANTS.has(implantID)):
		return {}
	return IMPLANTS[implantID]

static func getImplantName(implantID) -> String:
	if(!IMPLANTS.has(implantID)):
		return "Unknown implant"
	return IMPLANTS[implantID]["name"]

static func getLocationName(location) -> String:
	if(!LOCATION_NAMES.has(location)):
		return str(location)
	return LOCATION_NAMES[location]

static func getEffectsText(implantID) -> String:
	var result = []
	for buffEntry in getImplant(implantID).get("buffs", []):
		var buffID = buffEntry[0]
		var amount = buffEntry[1]
		var signText = "+" if amount >= 0 else ""
		if(buffID == "AccuracyBuff"):
			result.append(signText+str(amount)+"% accuracy")
		elif(buffID == "MeleeDamageBuff"):
			result.append(signText+str(amount)+"% melee damage")
		elif(buffID == "DodgeChanceBuff"):
			result.append(signText+str(amount)+"% dodge chance")
		elif(buffID == "PhysicalArmorBuff"):
			result.append(signText+str(amount)+" physical armor")
		elif(buffID == "ReceivedLustDamageBuff"):
			result.append(signText+str(amount)+"% lust damage received")
		elif(buffID == "MaxStaminaBuff"):
			result.append(signText+str(amount)+" max stamina")
		else:
			result.append(buffID+" "+signText+str(amount))
	return Util.join(result, ", ")

static func getRecipeText(implantID) -> String:
	var result = []
	var recipe = getImplant(implantID).get("recipe", {})
	for itemID in recipe:
		result.append(str(recipe[itemID])+" "+MATERIAL_NAMES.get(itemID, itemID))
	return Util.join(result, ", ")

# Installed implants are stored as a module flag: {location: implantID}
static func getInstalled() -> Dictionary:
	var installed = GM.main.getModuleFlag("CyberneticsModule", "installedImplants", {})
	if(!(installed is Dictionary)):
		return {}
	return installed

static func setInstalled(installed:Dictionary):
	GM.main.setModuleFlag("CyberneticsModule", "installedImplants", installed)
	GM.pc.updateNonBattleEffects()
