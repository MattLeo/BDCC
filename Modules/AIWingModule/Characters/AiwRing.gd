extends Character

# The mind while it still lives in the energy ring. Only ever a voice, so it's
# never shown on screen. The android body is a separate dynamic character.

func _init():
	id = "aiwring"
	npcCharacterType = CharacterType.Generic
	npcHasMenstrualCycle = false

func _getName():
	if(int(GM.main.getModuleFlag("AIWingModule", "talksDone", 0)) < 1):
		return "Voice"
	return "Keeper"

func getGender():
	return Gender.Other

func getSmallDescription() -> String:
	return "A mind that lives in a ring of pale metal."

func getChatColor():
	return "#B9A6FF"

func getSpecies():
	return [Species.Unknown]

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("androidhead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("plantilegs"))
