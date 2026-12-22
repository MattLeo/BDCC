extends PerkBase

# Placeholder perk

func _init():
	id = "AiwSteadyCurrent"
	skillGroup = "Integration"
	dungeonWeight = 0.0

func getVisibleName():
	return "Steady Current"

func getVisibleDescription():
	return "The android taught your body to waste less of its energy. You have 25 more stamina."

func getSkillTier():
	return 0

func getCost():
	return 1

func getPicture():
	return "res://Images/Perks/speedometer.png"

func getBuffs():
	return [buff(Buff.MaxStaminaBuff, [25])]
