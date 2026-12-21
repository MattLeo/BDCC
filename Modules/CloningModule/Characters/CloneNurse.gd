extends Character

# Runs the procedures on the private level. Placeholder name and look.

func _init():
	id = "clonenurse"
	npcCharacterType = CharacterType.Nurse
	npcHasMenstrualCycle = false
	
	pickedSkin="ArconSkin"
	pickedSkinRColor=Color("ffd9d9de")
	pickedSkinGColor=Color("fff4f4f7")
	pickedSkinBColor=Color("ff8a8a96")
	npcSkinData={
	"hair": {"r": Color("ff2b2b33"),"g": Color("ff3d3d47"),"b": Color("ff1d1d22"),},
	}
	
	npcPersonality = {
		PersonalityStat.Brat: -0.6,
		PersonalityStat.Mean: 0.6,
		PersonalityStat.Subby: 0.2,
		PersonalityStat.Impatient: 0.1,
		PersonalityStat.Naive: -0.5,
		PersonalityStat.Coward: -0.4,
	}

func _getName():
	return "Nurse Pell"

func getGender():
	return Gender.Female

func getSmallDescription() -> String:
	return "A grey feline in a spotless nurse's uniform. She looks at people the way others look at paperwork."

func getChatColor():
	return '#B8D8D0'

func getSpecies():
	return [Species.Feline]

func getThickness() -> int:
	return 45

func getFemininity() -> int:
	return 90

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("felinehead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("felineears"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	var breasts = GlobalRegistry.createBodypart("humanbreasts")
	breasts.size = BreastsSize.B
	giveBodypartUnlessSame(breasts)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("digilegs"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("bunhair"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("felinetail"))

func getDefaultEquipment():
	return ["NurseClothes"]
