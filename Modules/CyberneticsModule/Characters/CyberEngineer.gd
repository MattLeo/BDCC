extends Character

# Placeholder name and look. Human male AlphaTech engineer, shy and aloof.
# No adult content is planned for this character.

func _init():
	id = "cyberengineer"
	npcCharacterType = CharacterType.Engineer
	npcHasMenstrualCycle = false
	
	pickedSkin="HumanSkin"
	pickedSkinRColor=Color("ffe0b49c")
	pickedSkinGColor=Color("ffcf9a84")
	pickedSkinBColor=Color("fff0d8c8")
	npcSkinData={
	"hair": {"r": Color("ff2a2420"),"g": Color("ff3d342e"),"b": Color("ff2a2420"),},
	}
	
	npcPersonality = {
		PersonalityStat.Brat: -0.5,
		PersonalityStat.Mean: -0.3,
		PersonalityStat.Subby: 0.3,
		PersonalityStat.Impatient: -0.4,
		PersonalityStat.Naive: -0.6,
		PersonalityStat.Coward: 0.5,
	}

func _getName():
	return "Ellis"

func getGender():
	return Gender.Male

func getSmallDescription() -> String:
	return "A quiet AlphaTech engineer who would rather talk to his scanner than to you."

func getChatColor():
	return '#7FD8FF'

func getSpecies():
	return ["human"]

func getThickness() -> int:
	return 30

func getFemininity() -> int:
	return 15

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("humanhead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("humanears"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	var breasts = GlobalRegistry.createBodypart("malebreasts")
	breasts.size = -1
	giveBodypartUnlessSame(breasts)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("plantilegs"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("shorthair"))

func getDefaultEquipment():
	return ["EngineerClothes"]
