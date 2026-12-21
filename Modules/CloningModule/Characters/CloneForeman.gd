extends Character

# Mini-boss of the sealed shaft: the engineer who ran it before the radiation.
# Placeholder look.

func _init():
	id = "cloneforeman"
	npcLevel = 9
	npcBasePain = 170
	npcBaseLust = 140
	npcBaseStamina = 200
	npcCharacterType = CharacterType.Engineer
	npcHasMenstrualCycle = false
	
	pickedSkin="WildSkin"
	pickedSkinRColor=Color("ff8a6a4a")
	pickedSkinGColor=Color("ffb89670")
	pickedSkinBColor=Color("ff4d3826")
	npcSkinData={
	"hair": {"r": Color("ff3a2a1c"),"g": Color("ff57402c"),"b": Color("ff8f5fd0"),},
	}
	
	npcPersonality = {
		PersonalityStat.Brat: -0.3,
		PersonalityStat.Mean: 0.8,
		PersonalityStat.Subby: -1.0,
		PersonalityStat.Impatient: 0.9,
		PersonalityStat.Naive: 0.2,
		PersonalityStat.Coward: -1.0,
	}
	
	npcLustInterests = {
		InterestTopic.FullyNaked: Interest.Loves,
		InterestTopic.ExposedPussy: Interest.Loves,
		InterestTopic.ExposedAnus: Interest.Likes,
		InterestTopic.ExposedBreasts: Interest.Likes,
		InterestTopic.ExposedCock: Interest.Likes,
		InterestTopic.ThickButt: Interest.Likes,
		InterestTopic.CoveredInCum: Interest.Likes,
	}

func _getName():
	return "The Foreman"

func getGender():
	return Gender.Male

func getSmallDescription() -> String:
	return "A huge canine in the shredded remains of an engineer's uniform. Violet light flickers behind his eyes."

func getChatColor():
	return '#A67BE0'

func getSpecies():
	return [Species.Canine]

func _getAttacks():
	return ["StrongPunch", "NpcScratch", "biteattack", "shoveattack", "simplekickattack", "trygetupattack"]

func getFightIntro(_battleName):
	return "The Foreman drops from his throne of ore crates and lands hard enough to shake dust from the ceiling.\n\n"+formatSay("Mine. Shaft's mine. You're mine.")

func getThickness() -> int:
	return 110

func getFemininity() -> int:
	return 0

func createBodyparts():
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("wolfhead"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("wolfears"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anthrobody"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("buffarms"))
	var breasts = GlobalRegistry.createBodypart("malebreasts")
	breasts.size = -1
	giveBodypartUnlessSame(breasts)
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("digilegs"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("manehair"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("caninetail"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("anus"))
	var penis = GlobalRegistry.createBodypart("caninepenis")
	penis.lengthCM = 24
	giveBodypartUnlessSame(penis)

func getDefaultEquipment():
	return ["EngineerClothes"]
