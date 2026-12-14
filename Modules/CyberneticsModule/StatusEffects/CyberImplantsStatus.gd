extends StatusEffectBase

# Shows the player's installed implants and applies their buffs.
# The installed list lives in the module flag "installedImplants".

const CyberImplantDB = preload("res://Modules/CyberneticsModule/CyberImplantDB.gd")

func _init():
	id = "CyberImplantsStatus"
	isBattleOnly = false
	alwaysCheckedForPlayer = true
	alwaysCheckedForNPCs = false

func shouldApplyTo(_npc):
	if(GM.main == null || _npc != GM.pc):
		return false
	return !CyberImplantDB.getInstalled().empty()

func initArgs(_args = []):
	pass

func processBattleTurn():
	pass

func processTime(_minutesPassed: int):
	pass

func getEffectName():
	return "Cybernetic implants"

func getEffectDesc():
	var installed = CyberImplantDB.getInstalled()
	var lines = []
	for location in CyberImplantDB.LOCATIONS:
		if(installed.has(location)):
			lines.append(CyberImplantDB.getLocationName(location)+": "+CyberImplantDB.getImplantName(installed[location]))
	return "Your body has been upgraded.\n"+Util.join(lines, "\n")

func getEffectImage():
	# Placeholder icon until custom art exists
	return "res://Images/StatusEffects/biceps.png"

func getIconColor():
	return IconColorBlue

func combine(_args = []):
	pass

func getBuffs():
	var result = []
	var installed = CyberImplantDB.getInstalled()
	for location in installed:
		var implant = CyberImplantDB.getImplant(installed[location])
		for buffEntry in implant.get("buffs", []):
			result.append(buff(buffEntry[0], [buffEntry[1]]))
	return result
