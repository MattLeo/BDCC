extends Attack

# The sentient weapon's normal attack. What it does depends on the mind inside.

const AiwWeaponDB = preload("res://Modules/AIWingModule/AiwWeaponDB.gd")
const AiwWeaponTalkDB = preload("res://Modules/AIWingModule/AiwWeaponTalkDB.gd")
const QUIP_CHANCE = 40

func _init():
	id = "AiwWeaponAttack"
	category = Category.Physical
	aiCategory = AICategory.Offensive
	isWeaponAttack = true

func getVisibleName(_context = {}):
	var item = getItem(_context)
	if(item == null):
		return "error"
	return item.getVisibleName()

func getVisibleDesc(_context = {}):
	var item = getItem(_context)
	if(item == null):
		return "error"
	return item.getVisibleDescription()

func addQuip(text:String, kind:String, chance:float = QUIP_CHANCE) -> String:
	if(!RNG.chance(chance)):
		return text
	return "[say=aiwweapon]"+RNG.pick(AiwWeaponTalkDB.QUIPS[AiwWeaponDB.getActiveID()][kind])+"[/say]\n\n"+text

# Returns the miss or dodge result, or null if the attack lands
func getFailedResult(_attacker, _receiver):
	var result = null
	if(checkMissed(_attacker, _receiver, DamageType.Physical)):
		result = genericMissMessage(_attacker, _receiver)
	elif(checkDodged(_attacker, _receiver, DamageType.Physical)):
		result = genericDodgeMessage(_attacker, _receiver)
	if(result != null):
		result["text"] = addQuip(result["text"], "miss")
	return result

func _doAttack(_attacker, _receiver, _context = {}):
	var mindID = AiwWeaponDB.getActiveID()
	var combat = AiwWeaponDB.COMBAT[mindID]
	AiwWeaponDB.rememberFight(mindID, _receiver.getName())
	
	var failed = getFailedResult(_attacker, _receiver)
	if(failed != null):
		return failed
	
	var damageRange = AiwWeaponDB.getDamageRange(mindID)
	var damage = RNG.randi_range(damageRange[0], damageRange[1])
	var text = ""
	
	if(mindID == "cruel"):
		text = "{attacker.name} strikes {receiver.name}, and the weapon bites down with a crackle of red sparks."
		if(_receiver.getPainLevel() >= combat["hurt_level"]):
			damage = int(round(damage * combat["hurt_mult"]))
			text += " It finds the spot that already hurts."
		if(RNG.chance(combat["bleed_chance"]) && _receiver.addEffect(StatusEffect.Bleeding)):
			text += " {receiver.name} is now [color=red]bleeding[/color]."
	elif(mindID == "guardian"):
		text = "{attacker.name} strikes {receiver.name} and the weapon pushes {receiver.him} back with a pulse of blue light."
		if(RNG.chance(combat["guard_chance"]) && _attacker.addEffect(StatusEffect.Blocking, [1, combat["guard_block"]])):
			text += " The light stays between you, like a shield."
	else:
		text = "{attacker.name} brushes the weapon against {receiver.name}, and a wave of pink warmth rolls through {receiver.his} body."
	
	return {
		text = addQuip(text, "hit"),
		("lust" if mindID == "tempter" else "pain"): damage,
	}

func _canUse(_attacker, _receiver, _context = {}):
	return itemExists(_context) && AiwWeaponDB.getActiveID() != ""

func getAttackSoloAnimation():
	return "stunbaton"

func getExperience():
	return [[Skill.Combat, 5]]

func getRecieverArmorScaling(_attacker, _receiver, _damageType) -> float:
	return 0.5

# Same as the other weapons: the damage comes from the weapon, not from the wielder
func getAttackerDamageMultiplierEfficiency(_attacker, _receiver, _damageType) -> float:
	return 0.0

func getRequirements():
	return [AttackRequirement.FreeArms, AttackRequirement.FreeHands]
