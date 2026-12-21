extends Character

# The AlphaTech executive behind the shaft job. Placeholder name and look.
# No adult content is planned for this character.

func _init():
	id = "cloneexecutive"
	npcCharacterType = CharacterType.Generic
	npcHasMenstrualCycle = false
	
	pickedSkin="HumanSkin"
	pickedSkinRColor=Color("ffe8c9b0")
	pickedSkinGColor=Color("ffd6a88f")
	pickedSkinBColor=Color("fff4e2d6")
	npcSkinData={
	"hair": {"r": Color("ff8f9296"),"g": Color("ffb8bcc2"),"b": Color("ff6d7075"),},
	}
	
	npcPersonality = {
		PersonalityStat.Brat: -0.8,
		PersonalityStat.Mean: 0.8,
		PersonalityStat.Subby: -0.9,
		PersonalityStat.Impatient: -0.6,
		PersonalityStat.Naive: -1.0,
		PersonalityStat.Coward: 0.2,
	}

func _getName():
	return "Harrow"

func getGender():
	return Gender.Male

func getSmallDescription() -> String:
	return "A soft-spoken AlphaTech executive in an expensive suit. No badge, no title, and no record of him ever being here."

func getChatColor():
	return '#C9A86A'

func getSpecies():
	return ["human"]

func getThickness() -> int:
	return 40

func getFemininity() -> int:
	return 10

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("humanhead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("humanears"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthroarms"))
	var breasts = GlobalRegistry.createBodypart("malebreasts")
	breasts.size = -1
	giveBodypartUnlessSame(breasts)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("plantilegs"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("combedbackhair"))

func getDefaultEquipment():
	return ["OfficialClothes"]
