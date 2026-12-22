extends Attack

# Placeholder ability from the Integration skill tree

func _init():
	id = "AiwDischargeAttack"
	category = Category.Special
	aiCategory = AICategory.Offensive

func getVisibleName(_context = {}):
	return "Discharge"

func getVisibleDesc(_context = {}):
	return "Shock them for "+scaledDmgRangeStr(DamageType.Physical, 20, 30)+" damage, with a 50% chance to stun them for a turn. Can't be dodged. Uses 50 stamina"

func _doAttack(_attacker, _receiver, _context = {}):
	if(checkMissed(_attacker, _receiver, DamageType.Physical)):
		return genericMissMessage(_attacker, _receiver, "shock")
	
	var text = "Violet light crawls down {attacker.name}'s arm and jumps over to {receiver.name}."
	if(RNG.chance(50) && _receiver.addEffect(StatusEffect.Stunned, [1])):
		text += "\n[b]{receiver.name} is stunned![/b]"
	
	return {
		text = text,
		pain = RNG.randi_range(20, 30),
	}

func _canUse(_attacker, _receiver, _context = {}):
	return true

func getRequirements():
	return [[AttackRequirement.Stamina, 50]]

func getAnticipationText(_attacker, _receiver):
	return "{attacker.name} raises a hand, and the air starts to hum."

func getAttackSoloAnimation():
	return "shove"

func getExperience():
	return [[Skill.Combat, 10]]
