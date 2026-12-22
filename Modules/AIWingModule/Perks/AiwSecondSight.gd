extends PerkBase

# Placeholder perk

func _init():
	id = "AiwSecondSight"
	skillGroup = "Integration"
	dungeonWeight = 0.0

func getVisibleName():
	return "Second Sight"

func getVisibleDescription():
	return "Sometimes you notice things a moment before you should, as if someone else was looking too. You are 10% more accurate."

func getSkillTier():
	return 0

func getCost():
	return 1

func getPicture():
	return "res://Images/Perks/warlock-eye.png"

func getBuffs():
	return [buff(Buff.AccuracyBuff, [10])]
