extends Character

# Boss of the private level, guards the way out. Placeholder name and look.

func _init():
	id = "cloneoperative"
	npcLevel = 12
	npcBasePain = 220
	npcBaseLust = 180
	npcBaseStamina = 150
	npcCharacterType = CharacterType.Guard
	npcHasMenstrualCycle = false
	npcArmor = {
		DamageType.Physical: 10,
	}
	
	pickedSkin="WoonaSkin"
	pickedSkinRColor=Color("ff3a3a40")
	pickedSkinGColor=Color("ff5a5a63")
	pickedSkinBColor=Color("ff1c1c20")
	npcSkinData={
	"hair": {"r": Color("ff17171a"),"g": Color("ff2a2a2f"),"b": Color("ff17171a"),},
	}
	
	npcPersonality = {
		PersonalityStat.Brat: -0.8,
		PersonalityStat.Mean: 0.5,
		PersonalityStat.Subby: -0.6,
		PersonalityStat.Impatient: -0.5,
		PersonalityStat.Naive: -0.8,
		PersonalityStat.Coward: -1.0,
	}
	
	npcLustInterests = {
		InterestTopic.BDSMRestraints: Interest.Likes,
		InterestTopic.FullyNaked: Interest.KindaLikes,
		InterestTopic.ExposedBreasts: Interest.KindaLikes,
		InterestTopic.ExposedCock: Interest.Dislikes,
		InterestTopic.ExposedPussy: Interest.KindaLikes,
		InterestTopic.MasculineBody: Interest.Likes,
		InterestTopic.FeminineBody: Interest.Likes,
		InterestTopic.ThickButt: Interest.ReallyLikes,
		InterestTopic.CoveredInCum: Interest.Hates,
	}

func _getName():
	return "Operative Six"

func getGender():
	return Gender.Male

func getSmallDescription() -> String:
	return "A broad-shouldered wolf in unmarked black armor. He doesn't wear a name, a rank or an expression."

func getChatColor():
	return '#9AA3B5'

func getSpecies():
	return [Species.Canine]

func _getAttacks():
	return ["HeatGrenade", "BolaThrow", "StrongPunch", "stunbatonAttack", "stunbatonStrongAttack", "simplekickattack", "trygetupattack"]

func getFightIntro(_battleName):
	return "Six plants himself in front of the door and lets his baton slide out to its full length.\n\n"+formatSay("Last chance to go back to your table.")

func getThickness() -> int:
	return 90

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
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("shorthair"))
	giveBodypartUnlessSame(GlobalRegistry.createBodypart("caninetail"))

func getDefaultEquipment():
	return ["GuardArmor"]
