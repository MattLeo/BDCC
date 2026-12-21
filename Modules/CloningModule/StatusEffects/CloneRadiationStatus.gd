extends StatusEffectBase

# Radiation from the damaged core. Exposure lives in the module flag "exposure"
# (0-100), grows while exploring the shaft and clears once the player leaves.

func _init():
	id = "CloneRadiationStatus"
	isBattleOnly = false
	alwaysCheckedForPlayer = true
	alwaysCheckedForNPCs = false

func getExposure() -> int:
	return int(GM.main.getModuleFlag("CloningModule", "exposure", 0))

func shouldApplyTo(_npc):
	if(GM.main == null || _npc != GM.pc):
		return false
	return getExposure() > 0

func getEffectName():
	return "Strange radiation"

func getEffectDesc():
	var exposure = getExposure()
	var text = "Exposure: "+str(exposure)+"%\n"
	if(exposure < 35):
		text += "Your skin prickles and your heart beats a little too fast."
	elif(exposure < 70):
		text += "You feel hot, restless and very aware of your own body. It's hard to tell if you want to hit something or grab it."
	else:
		text += "Your thoughts keep sliding away from you. You should get out of here before you stop wanting to."
	return text+"\nIt fades once you leave the shaft."

func getEffectImage():
	return "res://Images/StatusEffects/wildfires.png"

func getIconColor():
	return IconColorPurple if getExposure() >= 70 else IconColorYellow

func getBuffs():
	var exposure = getExposure()
	if(exposure < 10):
		return []
	return [
		buff(Buff.AmbientLustBuff, [int(exposure / 2.0)]),
		buff(Buff.PhysicalDamageBuff, [int(exposure / 4.0)]),
		buff(Buff.ReceivedLustDamageBuff, [int(exposure / 3.0)]),
	]
