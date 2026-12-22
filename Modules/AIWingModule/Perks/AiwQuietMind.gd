extends PerkBase

# Placeholder perk

func _init():
	id = "AiwQuietMind"
	skillGroup = "Integration"
	dungeonWeight = 0.0

func getVisibleName():
	return "Quiet Mind"

func getVisibleDescription():
	return "You borrowed a little of the patience that lasted for thousands of years. +5 lust armor."

func getSkillTier():
	return 1

func getCost():
	return 1

func getPicture():
	return "res://Images/Perks/mansory.png"

func getBuffs():
	return [buff(Buff.LustArmorBuff, [5])]
