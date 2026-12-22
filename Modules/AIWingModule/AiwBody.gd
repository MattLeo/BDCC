extends Reference

# The android's body. A design is a plain dictionary of optionID -> value, so it
# can live in a module flag and be saved. applyDesign() always rebuilds the whole
# body from the design, which means that it can be changed again at any time.

const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")

const DEFAULT_NAME = "Keeper"
const BUILD_MATERIALS = {"CyberScrapAlloy": 4, "CyberCircuitBoard": 2, "CyberPowerCell": 1, "CyberBioGel": 2}
const CHANGE_MATERIALS = {"CyberBioGel": 1}

const DEFAULT_DESIGN = {
	"name": DEFAULT_NAME,
	"pronouns": "she",
	"head": "androidhead",
	"ears": "",
	"horns": "",
	"hair": "longhair",
	"hairColor": "white",
	"tail": "",
	"legs": "plantilegs",
	"pattern": "FerriSkin",
	"coat": "porcelain",
	"glow": "violet",
	"breasts": 3,
	"vagina": true,
	"penis": "",
	"penisSize": 16,
	"thickness": 50,
	"femininity": 100,
	"outfit": "AndroidSuit",
}

# [id, name] pairs, shown in this order
const OPTIONS_LIST = [
	["pronouns", "Pronouns"],
	["head", "Face"],
	["ears", "Ears"],
	["horns", "Horns"],
	["hair", "Hair"],
	["hairColor", "Hair color"],
	["tail", "Tail"],
	["legs", "Legs"],
	["pattern", "Skin pattern"],
	["coat", "Skin color"],
	["glow", "Glow color"],
	["breasts", "Breasts"],
	["vagina", "Vagina"],
	["penis", "Penis"],
	["penisSize", "Penis size"],
	["thickness", "Body thickness"],
	["femininity", "Femininity"],
	["outfit", "Outfit"],
]

const OPTION_VALUES = {
	"pronouns": [["she", "She"], ["he", "He"], ["they", "They"], ["it", "It"]],
	"head": [["androidhead", "Android"], ["humanhead", "Human"], ["felinehead", "Feline"], ["caninehead", "Canine"], ["wolfhead", "Wolf"], ["foxhead", "Fox"], ["dragonhead", "Dragon"], ["horsehead", "Equine"]],
	"ears": [["", "None"], ["humanears", "Human"], ["felineears", "Feline"], ["canineears", "Canine"], ["wolfears", "Wolf"], ["fennecears", "Fennec"], ["dragonears", "Dragon"], ["horseears", "Equine"]],
	"horns": [["", "None"], ["demonhorns", "Curved"], ["dragonhorns", "Dragon"], ["unicornhorn", "Single horn"]],
	"hair": [["baldhair", "Bald"], ["shorthair", "Short"], ["messyhair", "Messy"], ["simplehair", "Simple"], ["bunhair", "Bun"], ["ponytailhair", "Ponytail"], ["longhair", "Long"], ["overeyehair", "Over one eye"], ["mohawkhair", "Mohawk"]],
	"hairColor": [["white", "White"], ["black", "Black"], ["silver", "Silver"], ["red", "Red"], ["gold", "Gold"], ["blue", "Blue"], ["violet", "Violet"], ["pink", "Pink"]],
	"tail": [["", "None"], ["felinetail", "Feline"], ["caninetail", "Canine"], ["foxtail", "Fox"], ["dragontail", "Dragon"], ["demontail", "Demon"], ["horsetail", "Equine"]],
	"legs": [["plantilegs", "Plantigrade"], ["digilegs", "Digitigrade"], ["hoofs", "Hooves"]],
	"pattern": [["FerriSkin", "Android seams"], ["HumanSkin", "Smooth"], ["GeometricSkin", "Geometric"], ["StripesSkin", "Stripes"]],
	"coat": [["porcelain", "Porcelain"], ["obsidian", "Obsidian"], ["steel", "Steel"], ["bronze", "Bronze"], ["rose", "Rose"], ["fair", "Fair skin"], ["brown", "Brown skin"], ["dark", "Dark skin"]],
	"glow": [["violet", "Violet"], ["cyan", "Cyan"], ["green", "Green"], ["amber", "Amber"], ["red", "Red"], ["pink", "Pink"], ["white", "White"]],
	"breasts": [[-1, "Male chest"], [0, "Flat"], [1, "A"], [2, "B"], [3, "C"], [4, "D"], [5, "DD"], [7, "G"], [9, "I"]],
	"vagina": [[true, "Yes"], [false, "No"]],
	"penis": [["", "None"], ["humanpenis", "Human"], ["caninepenis", "Canine"], ["felinepenis", "Feline"], ["equinepenis", "Equine"], ["dragonpenis", "Dragon"]],
	"penisSize": [[8, "8 cm"], [12, "12 cm"], [16, "16 cm"], [20, "20 cm"], [25, "25 cm"], [30, "30 cm"]],
	"thickness": [[0, "Very slim"], [25, "Slim"], [50, "Average"], [75, "Curvy"], [100, "Thick"], [130, "Very thick"]],
	"femininity": [[0, "Very masculine"], [25, "Masculine"], [50, "Androgynous"], [75, "Feminine"], [100, "Very feminine"]],
	"outfit": [["AndroidSuit", "Android suit"], ["Leotard", "Leotard"], ["LatexSuit", "Latex suit"], ["LeatherJacket", "Leather jacket"], ["LabcoatOutfit", "Lab coat"], ["OfficialClothes", "Office clothes"], ["", "Nothing"]],
}

const HAIR_COLORS = {
	"white": ["f4f4fb", "d5d5e4", "b4b4c8"],
	"black": ["26262c", "17171b", "3a3a44"],
	"silver": ["a9adb8", "8a8e9a", "c9ccd6"],
	"red": ["b8322c", "8c211d", "d9524b"],
	"gold": ["e3bd62", "c39a3f", "f3d892"],
	"blue": ["3f6fd1", "2c4f9c", "6f98ea"],
	"violet": ["7d55c7", "5a3a96", "a27ee3"],
	"pink": ["ea86b6", "c96593", "f6b0d0"],
}
# Main color and shade. The third skin color is the glow.
const COAT_COLORS = {
	"porcelain": ["f0edf6", "ffffff"],
	"obsidian": ["2a2a32", "43434f"],
	"steel": ["8d97a6", "b3bcc9"],
	"bronze": ["a8703f", "c78f5c"],
	"rose": ["efb8c4", "f8d6dd"],
	"fair": ["f1cdb4", "f8e0d0"],
	"brown": ["9c6644", "b98260"],
	"dark": ["5a3a2a", "75503d"],
}
const GLOW_COLORS = {
	"violet": "9b7bff",
	"cyan": "30dae6",
	"green": "52e07c",
	"amber": "ffb13d",
	"red": "ff4d4d",
	"pink": "ff7ac0",
	"white": "f5f7ff",
}
const PRONOUNS = {
	"she": Gender.Female,
	"he": Gender.Male,
	"they": Gender.Androgynous,
	"it": Gender.Other,
}

static func getOptionName(optionID:String) -> String:
	for option in OPTIONS_LIST:
		if(option[0] == optionID):
			return option[1]
	return optionID

static func getValueName(optionID:String, design:Dictionary) -> String:
	for value in OPTION_VALUES[optionID]:
		if(value[0] == design[optionID]):
			return value[1]
	return str(design[optionID])

# The saved design. Missing options fall back to the default ones
static func getDesign() -> Dictionary:
	var design = DEFAULT_DESIGN.duplicate()
	var saved = GM.main.getModuleFlag("AIWingModule", "design", {})
	for optionID in saved:
		design[optionID] = saved[optionID]
	return design

static func saveDesign(design:Dictionary):
	GM.main.setModuleFlag("AIWingModule", "design", design.duplicate())

static func createAndroid(design:Dictionary, idprefix:String) -> DynamicCharacter:
	var android = CloneDNA.makeCharacter(idprefix)
	android.npcCharacterType = CharacterType.Generic
	android.npcSpecies = [Species.Human]
	android.npcCustomSpeciesName = "Android"
	android.npcLevel = 10
	android.npcBasePain = 100
	android.npcBaseLust = 100
	android.npcBaseStamina = 150
	android.npcAttacks = ["simplekickattack", "shoveattack", "trygetupattack"]
	android.combatStance = CombatStance.generateStanceBasedOnCharacter(android)
	android.setFlag(CharacterFlag.Introduced, true)
	# Lives in the wing and nowhere else
	android.extraSettings = DynCharExtraSettings.new()
	android.extraSettings.disableForget = true
	android.extraSettings.disableBirth = true
	android.extraSettings.disableMeet = true
	android.extraSettings.excludeEncounters = true
	# A machine can't have children
	android.getSkillsHolder().addPerk(Perk.StartInfertile)
	android.getSkillsHolder().addPerk(Perk.StartMaleInfertility)
	android.getSkillsHolder().addPerk(Perk.StartNoHeat)
	
	applyDesign(android, design)
	android.addStamina(android.getMaxStamina())
	return android

static func setPart(android:DynamicCharacter, slot:String, partID:String, colors:Array = []):
	if(partID == ""):
		if(android.hasBodypart(slot)):
			android.removeBodypart(slot, false)
		return
	var part = GlobalRegistry.createBodypart(partID)
	if(colors.size() == 3):
		part.pickedRColor = Color(colors[0])
		part.pickedGColor = Color(colors[1])
		part.pickedBColor = Color(colors[2])
	android.giveBodypart(part, false)

static func applyDesign(android:DynamicCharacter, design:Dictionary):
	var glow = GLOW_COLORS[design["glow"]]
	var coat = COAT_COLORS[design["coat"]]
	
	android.npcName = design["name"]
	android.npcThickness = int(design["thickness"])
	android.npcFeminity = int(design["femininity"])
	android.npcChatColorOverride = "#"+glow
	android.pickedSkin = design["pattern"]
	android.pickedSkinRColor = Color(coat[0])
	android.pickedSkinGColor = Color(coat[1])
	android.pickedSkinBColor = Color(glow)
	
	setPart(android, BodypartSlot.Body, "anthrobody")
	setPart(android, BodypartSlot.Arms, "anthroarms")
	setPart(android, BodypartSlot.Anus, "anus")
	setPart(android, BodypartSlot.Head, design["head"])
	setPart(android, BodypartSlot.Ears, design["ears"])
	setPart(android, BodypartSlot.Horns, design["horns"])
	setPart(android, BodypartSlot.Hair, design["hair"], HAIR_COLORS[design["hairColor"]])
	setPart(android, BodypartSlot.Tail, design["tail"])
	setPart(android, BodypartSlot.Legs, design["legs"])
	setPart(android, BodypartSlot.Vagina, "vagina" if design["vagina"] else "")
	setPart(android, BodypartSlot.Penis, design["penis"], [coat[0], coat[1], glow])
	if(design["penis"] != ""):
		android.getBodypart(BodypartSlot.Penis).lengthCM = float(design["penisSize"])
	setPart(android, BodypartSlot.Breasts, "malebreasts" if design["breasts"] < 0 else "humanbreasts")
	android.getBodypart(BodypartSlot.Breasts).size = int(design["breasts"])
	
	android.npcGender = null
	android.calculateNpcGeneratedGender()
	android.npcPronounsGender = PRONOUNS[design["pronouns"]]
	android.npcSmallDescription = "An android body, built in the third wing. The mind inside is thousands of years old."
	
	android.npcDefaultEquipment = [] if design["outfit"] == "" else [design["outfit"]]
	android.getInventory().clearEquippedItems()
	android.resetEquipment()
	android.updateNonBattleEffects()
	android.updateAppearance()
