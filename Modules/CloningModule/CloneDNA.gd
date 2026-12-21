extends Reference

# Everything about DNA profiles and turning them into clones.
#
# A profile is a plain dictionary, so it can live in a module flag and be saved:
#   {name, sourceID, sampleType, isEllis, data}
# "data" is the save data of a DynamicCharacter copied from the source, so the
# profile keeps working even if the source later changes or disappears.
#
# Edits are a dictionary too. A missing key means "keep the original":
#   {name, penis, penisSize, vagina, breasts, thickness, femininity, hair, mind}

const ELLIS_PROFILE = "ellis"

const MIND_ORIGINAL = "original"   # the same person, untouched
const MIND_OPEN = "open"           # warmer, less guarded, makes their own choices
const MIND_DEVOTED = "devoted"     # eager to please and be told what to do

const MIN_SAMPLE_ML = 5.0
const SAMPLE_FLUIDS = ["Cum", "GirlCum", "Milk"]

const PENIS_OPTIONS = [
	["", "None"],
	["humanpenis", "Human"],
	["caninepenis", "Canine"],
	["felinepenis", "Feline"],
	["equinepenis", "Equine"],
	["dragonpenis", "Dragon"],
]
const PENIS_SIZE_OPTIONS = [[8, "8 cm"], [12, "12 cm"], [16, "16 cm"], [20, "20 cm"], [25, "25 cm"], [30, "30 cm"]]
const VAGINA_OPTIONS = [[false, "No"], [true, "Yes"]]
const BREAST_OPTIONS = [[-1, "Male chest"], [0, "Flat"], [1, "A"], [2, "B"], [3, "C"], [4, "D"], [5, "DD"], [7, "G"], [9, "I"]]
const THICKNESS_OPTIONS = [[0, "Very slim"], [25, "Slim"], [50, "Average"], [75, "Curvy"], [100, "Thick"], [130, "Very thick"]]
const FEMININITY_OPTIONS = [[0, "Very masculine"], [25, "Masculine"], [50, "Androgynous"], [75, "Feminine"], [100, "Very feminine"]]
const HAIR_OPTIONS = [["baldhair", "Bald"], ["shorthair", "Short"], ["messyhair", "Messy"], ["simplehair", "Simple"], ["bunhair", "Bun"], ["ponytailhair", "Ponytail"], ["longhair", "Long"], ["mohawkhair", "Mohawk"]]
const MIND_OPTIONS = [
	[MIND_ORIGINAL, "Untouched", "The same mind they always had"],
	[MIND_OPEN, "Open", "Warmer and less guarded. They still make their own choices"],
	[MIND_DEVOTED, "Devoted", "Deeply submissive to you. They will want to be told what to do"],
]

const EDIT_NAMES = {
	"penis": "Penis",
	"penisSize": "Penis size",
	"vagina": "Vagina",
	"breasts": "Breasts",
	"thickness": "Body thickness",
	"femininity": "Femininity",
	"hair": "Hair",
	"mind": "Mind",
}

static func getEditOptions(editID) -> Array:
	if(editID == "penis"):
		return PENIS_OPTIONS
	if(editID == "penisSize"):
		return PENIS_SIZE_OPTIONS
	if(editID == "vagina"):
		return VAGINA_OPTIONS
	if(editID == "breasts"):
		return BREAST_OPTIONS
	if(editID == "thickness"):
		return THICKNESS_OPTIONS
	if(editID == "femininity"):
		return FEMININITY_OPTIONS
	if(editID == "hair"):
		return HAIR_OPTIONS
	if(editID == "mind"):
		return MIND_OPTIONS
	return []

static func getEditValueName(editID, edits:Dictionary) -> String:
	if(!edits.has(editID)):
		return "original"
	for option in getEditOptions(editID):
		if(option[0] == edits[editID]):
			return str(option[1]).to_lower()
	return str(edits[editID])

# Profiles

static func getProfiles() -> Dictionary:
	var profiles = GM.main.getModuleFlag("CloningModule", "dnaProfiles", {})
	if(!(profiles is Dictionary)):
		return {}
	return profiles

static func getProfile(profileID) -> Dictionary:
	return getProfiles().get(profileID, {})

static func saveProfile(profileID, profile:Dictionary):
	var profiles = getProfiles().duplicate()
	profiles[profileID] = profile
	GM.main.setModuleFlag("CloningModule", "dnaProfiles", profiles)

static func deleteProfile(profileID):
	var profiles = getProfiles().duplicate()
	var _ok = profiles.erase(profileID)
	GM.main.setModuleFlag("CloningModule", "dnaProfiles", profiles)

static func hasProfileOf(charID:String) -> bool:
	var profiles = getProfiles()
	for profileID in profiles:
		if(profiles[profileID]["sourceID"] == charID):
			return true
	return false

# Reads the body, looks and personality of a character into plain data
static func readCharacter(charID:String) -> Dictionary:
	var source = GlobalRegistry.getCharacter(charID)
	if(source == null):
		return {}
	var reader = makeCharacter("clonereader")
	reader.copyEverythingFrom(source)
	# A static character's personality and fetishes live in its base data
	var data = reader.saveData().duplicate(true)
	reader.deleteSelf()
	
	# Only the biology is wanted. Belongings, relationships and conditions are not
	data["inventory"] = {}
	data["npcDefaultEquipment"] = []
	data["flags"] = {}
	data["npcSlavery"] = null
	data["enslaveQuest"] = null
	for key in ["statusEffects", "timedBuffs", "timedBuffsTurns", "menstrualCycle", "tfHolder", "extraSettings", "datapackID", "npcLootOverride"]:
		var _ok = data.erase(key)
	data["bodyFluids"] = {}
	data["temporaryCharacter"] = false
	return data

static func addProfileFrom(charID:String, sampleType:String) -> String:
	var data = readCharacter(charID)
	if(data.empty()):
		return ""
	var number = int(GM.main.getModuleFlag("CloningModule", "nextProfileID", 1))
	GM.main.setModuleFlag("CloningModule", "nextProfileID", number + 1)
	var profileID = "dna"+str(number)
	saveProfile(profileID, {
		"name": data["npcName"],
		"sourceID": charID,
		"sampleType": sampleType,
		"isEllis": false,
		"data": data,
	})
	return profileID

# The profile Ellis stored on his datapad. His in-game body has no genitals,
# because the original has no adult content, so the profile fills those in.
static func addEllisProfile():
	if(getProfiles().has(ELLIS_PROFILE)):
		return
	var data = readCharacter("cyberengineer")
	if(data.empty()):
		return
	data["bodyparts"][BodypartSlot.Penis] = {"id": "humanpenis", "data": {"lengthCM": 15.0}}
	data["bodyparts"][BodypartSlot.Anus] = {"id": "anus", "data": {}}
	data["npcGeneratedGender"] = NpcGender.Male
	saveProfile(ELLIS_PROFILE, {
		"name": "Ellis",
		"sourceID": "cyberengineer",
		"sampleType": "datapad",
		"isEllis": true,
		"data": data,
	})

# Samples: containers the player carries, plus whatever is on or in their body.
# Returns [{fluids, fluidType, charID, amount, where}]

static func findSamples() -> Array:
	var result = []
	for item in GM.pc.getInventory().getItems():
		if(item.getFluids() != null):
			collectSamples(result, item.getFluids(), item.getVisibleName())
	collectSamples(result, GM.pc.getFluids(), "Your skin")
	for slot in [BodypartSlot.Vagina, BodypartSlot.Anus, BodypartSlot.Head]:
		if(!GM.pc.hasBodypart(slot)):
			continue
		var orifice = GM.pc.getBodypart(slot).getOrifice()
		if(orifice != null):
			collectSamples(result, orifice.fluids, "Inside you")
	return result

static func collectSamples(result:Array, fluidHolder, where:String):
	for entry in fluidHolder.contents:
		if(!(entry["fluidType"] in SAMPLE_FLUIDS) || entry["fluidDNA"] == null || entry["fluidDNA"].isBlank()):
			continue
		var charID = entry["fluidDNA"].getCharacterID()
		if(GlobalRegistry.getCharacter(charID) == null):
			continue
		result.append({
			"fluidType": entry["fluidType"],
			"charID": charID,
			"amount": entry["amount"],
			"where": where,
		})

# Building clones

static func makeCharacter(idprefix:String) -> DynamicCharacter:
	var newChar = DynamicCharacter.new()
	newChar.id = GM.main.generateCharacterID(idprefix)
	GM.main.addDynamicCharacter(newChar)
	return newChar

static func createClone(profile:Dictionary, edits:Dictionary, idprefix:String = "clone") -> DynamicCharacter:
	var clone = makeCharacter(idprefix)
	clone.loadData(profile["data"].duplicate(true))
	clone.npcName = edits.get("name", profile["name"])
	clone.npcCharacterType = CharacterType.Inmate
	clone.npcGender = null
	clone.npcPronounsGender = null
	clone.npcDefaultEquipment = []
	clone.setFlag(CharacterFlag.Introduced, true)
	
	applyBodyEdits(clone, edits)
	applyMind(clone, edits.get("mind", MIND_ORIGINAL))
	
	clone.npcSmallDescription = Util.getSpeciesName(clone.npcSpecies)+". "+NpcGender.getVisibleName(clone.npcGeneratedGender)+". Grown in the bio-lab under the mineshafts."
	clone.extraSettings = DynCharExtraSettings.new()
	clone.extraSettings.disableForget = true
	clone.updateNonBattleEffects()
	clone.addPain(-clone.getPain())
	clone.addLust(-clone.getLust())
	clone.addStamina(clone.getMaxStamina())
	clone.updateAppearance()
	return clone

static func applyBodyEdits(clone:DynamicCharacter, edits:Dictionary):
	var bodyChanged = false
	for editID in edits:
		if(!(editID in ["name", "mind"])):
			bodyChanged = true
	
	if(edits.has("penis")):
		if(edits["penis"] == ""):
			if(clone.hasBodypart(BodypartSlot.Penis)):
				clone.removeBodypart(BodypartSlot.Penis)
		else:
			var newPenis = GlobalRegistry.createBodypart(edits["penis"])
			if(clone.hasBodypart(BodypartSlot.Penis)):
				newPenis.lengthCM = clone.getBodypart(BodypartSlot.Penis).lengthCM
			clone.giveBodypart(newPenis, false)
	if(edits.has("penisSize") && clone.hasBodypart(BodypartSlot.Penis)):
		clone.getBodypart(BodypartSlot.Penis).lengthCM = float(edits["penisSize"])
	
	if(edits.has("vagina")):
		if(edits["vagina"] && !clone.hasBodypart(BodypartSlot.Vagina)):
			clone.giveBodypart(GlobalRegistry.createBodypart("vagina"), false)
		elif(!edits["vagina"] && clone.hasBodypart(BodypartSlot.Vagina)):
			clone.removeBodypart(BodypartSlot.Vagina)
	
	if(edits.has("breasts")):
		var newBreasts = GlobalRegistry.createBodypart("malebreasts" if edits["breasts"] < 0 else "humanbreasts")
		newBreasts.size = int(edits["breasts"])
		clone.giveBodypart(newBreasts, false)
	if(edits.has("hair")):
		clone.giveBodypart(GlobalRegistry.createBodypart(edits["hair"]), false)
	if(edits.has("thickness")):
		clone.npcThickness = int(edits["thickness"])
	if(edits.has("femininity")):
		clone.npcFeminity = int(edits["femininity"])
	
	if(bodyChanged):
		clone.calculateNpcGeneratedGender()
		clone.npcMimicArtworkID = "" # artwork of the original would no longer match

static func applyMind(clone:DynamicCharacter, mind:String):
	var personality = clone.getPersonality()
	if(mind == MIND_OPEN):
		personality.setStat(PersonalityStat.Mean, -0.6)
		personality.setStat(PersonalityStat.Coward, 0.0)
	elif(mind == MIND_DEVOTED):
		personality.setStat(PersonalityStat.Subby, 1.0)
		personality.setStat(PersonalityStat.Brat, -1.0)
		personality.setStat(PersonalityStat.Mean, -0.8)
		personality.setStat(PersonalityStat.Naive, 0.6)
		personality.setStat(PersonalityStat.Impatient, -0.5)

# What happens to a finished clone

static func dressAs(clone:DynamicCharacter, inmateType):
	var uniform = "inmateuniform"
	if(inmateType == InmateType.HighSec):
		uniform = "inmateuniformHighsec"
	elif(inmateType == InmateType.SexDeviant):
		uniform = "inmateuniformSexDeviant"
	clone.setFlag(CharacterFlag.InmateType, inmateType)
	clone.npcDefaultEquipment = ["inmatecollar", uniform]
	clone.resetEquipment()

static func releaseAsInmate(clone:DynamicCharacter, inmateType):
	dressAs(clone, inmateType)
	GM.main.addDynamicCharacterToPool(clone.getID(), CharacterPool.Inmates)

static func canEnslave() -> bool:
	return GlobalRegistry.getModule("NpcSlaveryModule").hasFreeSpaceToEnslave()

static func enslave(clone:DynamicCharacter, slaveType, mind:String) -> bool:
	dressAs(clone, InmateType.General)
	if(!GlobalRegistry.getModule("NpcSlaveryModule").doEnslaveCharacter(clone.getID(), slaveType)):
		return false
	if(mind == MIND_DEVOTED):
		# Grown to obey, so they skip most of the breaking in
		var slavery = clone.getNpcSlavery()
		slavery.addObedienceRaw(0.9)
		slavery.addAwarenessRaw(1.0)
		slavery.addLoveRaw(0.5)
	elif(mind == MIND_OPEN):
		var slavery2 = clone.getNpcSlavery()
		slavery2.addLoveRaw(0.3)
	return true

# The vat holds one growing clone: {profileID, profile, edits, startDay}

static func getVat() -> Dictionary:
	var vat = GM.main.getModuleFlag("CloningModule", "vat", {})
	if(!(vat is Dictionary)):
		return {}
	return vat

static func startVat(profileID, edits:Dictionary):
	GM.main.setModuleFlag("CloningModule", "vat", {
		"profileID": profileID,
		"profile": getProfile(profileID).duplicate(true),
		"edits": edits.duplicate(true),
		"startDay": GM.main.getDays(),
	})

static func clearVat():
	GM.main.setModuleFlag("CloningModule", "vat", {})

static func getVatDaysLeft(growDays:int) -> int:
	var vat = getVat()
	if(vat.empty()):
		return -1
	return int(max(0, int(vat["startDay"]) + growDays - GM.main.getDays()))
