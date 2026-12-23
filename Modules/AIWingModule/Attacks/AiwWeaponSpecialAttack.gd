extends "res://Modules/AIWingModule/Attacks/AiwWeaponAttack.gd"

# The stronger attack that the sentient weapon unlocks through its bond

func _init():
	id = "AiwWeaponSpecialAttack"

func getVisibleName(_context = {}):
	var mindID = AiwWeaponDB.getActiveID()
	return AiwWeaponDB.MINDS[mindID]["special_name"] if mindID != "" else "error"

func getVisibleDesc(_context = {}):
	var mindID = AiwWeaponDB.getActiveID()
	if(mindID == ""):
		return "error"
	var damageName = "lust" if mindID == "tempter" else "physical"
	return AiwWeaponDB.MINDS[mindID]["special_desc"]+"\nDoes "+Util.dmgRangeArrayStr(AiwWeaponDB.getDamageRange(mindID, true))+" "+damageName+" damage."

func _doAttack(_attacker, _receiver, _context = {}):
	var mindID = AiwWeaponDB.getActiveID()
	var combat = AiwWeaponDB.COMBAT[mindID]
	AiwWeaponDB.rememberFight(mindID, _receiver.getName())
	
	var failed = getFailedResult(_attacker, _receiver)
	if(failed != null):
		return failed
	
	var damageRange = AiwWeaponDB.getDamageRange(mindID, true)
	var damage = RNG.randi_range(damageRange[0], damageRange[1])
	var text = ""
	
	if(mindID == "cruel"):
		text = "{attacker.name} jabs the weapon into {receiver.name} and twists. It screams with delight."
		if(_receiver.addEffect(StatusEffect.Bleeding, [combat["special_bleed_turns"]])):
			text += " {receiver.name} is now [color=red]bleeding heavily[/color]."
	elif(mindID == "guardian"):
		text = "{attacker.name} swings the weapon in a wide arc, and a wall of blue force slams into {receiver.name}."
		if(_attacker.addEffect(StatusEffect.Blocking, [1, combat["special_block"]])):
			text += " A shield settles around {attacker.name}."
		if(RNG.chance(combat["special_stun_chance"]) && _receiver.addEffect(StatusEffect.Stunned, [1])):
			text += "\n[b]{receiver.name} is stunned![/b]"
	else:
		text = "{attacker.name} rests the weapon against {receiver.name}'s neck. Whatever it whispers, only {receiver.he} can hear it, and {receiver.his} knees buckle."
		if(RNG.chance(combat["special_weak_chance"]) && _receiver.addEffect(StatusEffect.Weakness, [combat["special_weak_turns"]])):
			text += "\n[b]{receiver.name} is weakened![/b]"
	
	return {
		text = addQuip(text, "special", 100),
		("lust" if mindID == "tempter" else "pain"): damage,
	}

func _canUse(_attacker, _receiver, _context = {}):
	return ._canUse(_attacker, _receiver, _context) && AiwWeaponDB.hasSpecial(AiwWeaponDB.getActiveID())

func getRequirements():
	return [AttackRequirement.FreeArms, AttackRequirement.FreeHands, [AttackRequirement.Stamina, AiwWeaponDB.SPECIAL_STAMINA]]
