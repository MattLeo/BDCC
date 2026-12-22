extends PerkBase

# Placeholder perk

func _init():
	id = "AiwKeptCompany"
	skillGroup = "Integration"
	dungeonWeight = 0.0

func getVisibleName():
	return "Kept Company"

func getVisibleDescription():
	return "You never quite fall asleep alone anymore. Resting is 25% more effective."

func getSkillTier():
	return 2

func getCost():
	return 1

func getPicture():
	return "res://Images/Perks/cherish.png"

func getRequiredPerks():
	return ["AiwQuietMind"]

func getBuffs():
	return [buff(Buff.RestEffectivenessBuff, [25])]
