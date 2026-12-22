extends PerkBase

# Placeholder perk

func _init():
	id = "AiwSharedReflexes"
	skillGroup = "Integration"
	dungeonWeight = 0.0

func getVisibleName():
	return "Shared Reflexes"

func getVisibleDescription():
	return "A quiet warning in the back of your head tells you when to move. +5% dodge chance."

func getSkillTier():
	return 1

func getCost():
	return 1

func getPicture():
	return "res://Images/Perks/avoidance.png"

func getBuffs():
	return [buff(Buff.DodgeChanceBuff, [5])]
