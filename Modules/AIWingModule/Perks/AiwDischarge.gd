extends PerkBase

# Placeholder perk

func _init():
	id = "AiwDischarge"
	skillGroup = "Integration"
	dungeonWeight = 0.0

func getVisibleName():
	return "Discharge"

func getVisibleDescription():
	return "You learn to let go of the ring's energy all at once. Gives you a new attack that shocks your opponent and can stun them."

func getSkillTier():
	return 2

func getCost():
	return 1

func getPicture():
	return "res://Images/Perks/augmentation.png"

func getRequiredPerks():
	return ["AiwSteadyCurrent"]

func addsAttacks():
	return ["AiwDischargeAttack"]
