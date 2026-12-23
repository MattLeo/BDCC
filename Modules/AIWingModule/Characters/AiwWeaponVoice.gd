extends Character

# The mind in the sentient weapon. Only ever a voice, so it's never shown on
# screen. Its name and text color follow the mind that's in the weapon right now.

const AiwWeaponDB = preload("res://Modules/AIWingModule/AiwWeaponDB.gd")

func _init():
	id = "aiwweapon"
	npcCharacterType = CharacterType.Generic
	npcHasMenstrualCycle = false

func _getName():
	return AiwWeaponDB.getName(AiwWeaponDB.getActiveID())

func getGender():
	return Gender.Other

func getSmallDescription() -> String:
	return "A mind that lives in a weapon."

func getChatColor():
	var mindID = AiwWeaponDB.getActiveID()
	return AiwWeaponDB.MINDS[mindID]["chat_color"] if mindID != "" else "#FFFFFF"

func getSpecies():
	return [Species.Unknown]

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("androidhead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("plantilegs"))
