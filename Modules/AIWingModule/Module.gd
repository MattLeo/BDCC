extends Module

# AI wing module: the mind in the energy ring, the third builder wing and the
# android body. Needs the Cloning module (which needs the Cybernetics module).
#
# questStage values (flag "AIWingModule.questStage"):
#   0 = nothing yet, waiting for the cloning path to be completed
#   1 = the ring spoke, the player is getting through to it
#   2 = the ring opened the third wing, restoring it
#   3 = wing restored, the body can be built
#   4 = the android is awake, no route chosen yet
#   5 = route chosen, one interaction per day raises the meter
#   6 = meter is full
#   7 = the android showed the player the precursor DNA record (end for now)

const STAGE_NONE = 0
const STAGE_CONTACT = 1
const STAGE_WING = 2
const STAGE_BODY = 3
const STAGE_AWAKE = 4
const STAGE_ROUTE = 5
const STAGE_CAP = 6
const STAGE_RECORD = 7

const CLONING_STAGE_NEEDED = 8   # CloningModule.STAGE_REVIVED
const TALKS_NEEDED = 3           # talks with the ring before it opens the wing

const ROUTE_LOVE = "love"
const ROUTE_DOM = "dom"

# Meter values that unlock new activities. Each one also gives a point in the
# Integration skill tree. The last one is the cap.
const THRESHOLDS = [3, 6, 10, 15, 20]
const METER_MAX = 20

const SKILL_ID = "Integration"
const FLOOR_ID = "AiwLabFloor"
const FLOOR_PATH = "res://Modules/AIWingModule/Floors/AiwLabFloor.tscn"

func getFlags():
	return {
		"questStage": flag(FlagType.Number),
		"readyDay": flag(FlagType.Number),         # day the cloning path was seen as completed
		"talksDone": flag(FlagType.Number),
		"lastTalkDay": flag(FlagType.Number),
		"restoredSections": flag(FlagType.Dict),   # {sectionID: work steps done}
		"lastRestoreDay": flag(FlagType.Number),
		"foundLogs": flag(FlagType.Dict),          # {logID: true}
		"personas": flag(FlagType.Dict),           # {personaID: true}, small minds woken in the wing
		"design": flag(FlagType.Dict),             # the android's body, see AiwBody.gd
		"androidID": flag(FlagType.Text),
		"route": flag(FlagType.Text),              # ROUTE_LOVE or ROUTE_DOM
		"meter": flag(FlagType.Number),            # love or domination, 0 to METER_MAX
		"lastInteractionDay": flag(FlagType.Number),
		"activitiesDone": flag(FlagType.Dict),     # {activityID: times done}
		"weaponBuilt": flag(FlagType.Bool),        # the sentient weapon, see AiwWeaponDB.gd
		"weaponActive": flag(FlagType.Text),       # the mind that's in it right now
		"weaponMinds": flag(FlagType.Dict),        # {mindID: {name, bond, ..}}
		"precursorRecord": flag(FlagType.Bool),    # the final leg of the story starts from this
	}

func _init():
	id = "AIWingModule"
	author = "MattLeo"
	
	var path = "res://Modules/AIWingModule/"
	scenes = [
		path+"Scenes/AiwContactScene.gd",
		path+"Scenes/AiwRingTalkScene.gd",
		path+"Scenes/AiwTravelScene.gd",
		path+"Scenes/AiwRestoreScene.gd",
		path+"Scenes/AiwArchiveScene.gd",
		path+"Scenes/AiwPersonaScene.gd",
		path+"Scenes/AiwForgeScene.gd",
		path+"Scenes/AiwAwakenScene.gd",
		path+"Scenes/AiwKeeperScene.gd",
		path+"Scenes/AiwRecordScene.gd",
		path+"Scenes/AiwAdultSlotScene.gd",
		path+"Scenes/AiwWeaponCradleScene.gd",
		path+"Scenes/AiwWeaponTalkScene.gd",
	]
	characters = [
		path+"Characters/AiwRing.gd",
		path+"Characters/AiwWeaponVoice.gd",
	]
	items = [
		path+"Items/AiwWeapon.gd",
	]
	events = [
		path+"Events/AiwStoryEvent.gd",
		path+"Events/AiwLabEvent.gd",
	]
	quests = [
		path+"Quests/AiwQuest.gd",
	]
	attacks = [
		path+"Attacks/AiwDischargeAttack.gd",
		path+"Attacks/AiwWeaponAttack.gd",
		path+"Attacks/AiwWeaponSpecialAttack.gd",
	]
	skills = [
		path+"Skills/AiwIntegrationSkill.gd",
	]
	perks = [
		path+"Perks/AiwSteadyCurrent.gd",
		path+"Perks/AiwSecondSight.gd",
		path+"Perks/AiwSharedReflexes.gd",
		path+"Perks/AiwQuietMind.gd",
		path+"Perks/AiwDischarge.gd",
		path+"Perks/AiwKeptCompany.gd",
	]

func register():
	.register()
	# Modules register before the world instances its floors, so this is in time.
	GlobalRegistry.registerMapFloor(FLOOR_ID, FLOOR_PATH)

func getStage() -> int:
	return int(GM.main.getModuleFlag("AIWingModule", "questStage", 0))

func setStage(stage:int):
	GM.main.setModuleFlag("AIWingModule", "questStage", stage)

func isCloningFinished() -> bool:
	if(!GlobalRegistry.getModules().has("CloningModule")):
		return false
	return int(GM.main.getModuleFlag("CloningModule", "questStage", 0)) >= CLONING_STAGE_NEEDED

func getAndroidID() -> String:
	return GM.main.getModuleFlag("AIWingModule", "androidID", "")

func hasAndroid() -> bool:
	return getAndroidID() != "" && GM.main.getCharacter(getAndroidID()) != null

func getAndroidName() -> String:
	return GM.main.getCharacter(getAndroidID()).getName() if hasAndroid() else "Keeper"

func getRoute() -> String:
	return GM.main.getModuleFlag("AIWingModule", "route", "")

func getMeter() -> int:
	return int(GM.main.getModuleFlag("AIWingModule", "meter", 0))

func getMeterName() -> String:
	return "Domination" if getRoute() == ROUTE_DOM else "Love"

func canInteractToday() -> bool:
	return int(GM.main.getModuleFlag("AIWingModule", "lastInteractionDay", -1)) != GM.main.getDays()

# How many thresholds a meter value has reached
static func getThresholdsReached(meter:int) -> int:
	var result = 0
	for threshold in THRESHOLDS:
		if(meter >= threshold):
			result += 1
	return result

# Uses up the daily interaction and raises the meter by one. Returns the
# threshold that was just reached, or 0.
func doDailyInteraction() -> int:
	if(!canInteractToday()):
		return 0
	GM.main.setModuleFlag("AIWingModule", "lastInteractionDay", GM.main.getDays())
	
	var oldMeter = getMeter()
	if(oldMeter >= METER_MAX):
		return 0
	var newMeter = oldMeter + 1
	GM.main.setModuleFlag("AIWingModule", "meter", newMeter)
	if(newMeter >= METER_MAX && getStage() < STAGE_CAP):
		setStage(STAGE_CAP)
	if(!(newMeter in THRESHOLDS)):
		return 0
	
	var skillsHolder = GM.pc.getSkillsHolder()
	skillsHolder.ensureSkillExists(SKILL_ID)
	skillsHolder.getSkill(SKILL_ID).setLevel(getThresholdsReached(newMeter))
	return newMeter
