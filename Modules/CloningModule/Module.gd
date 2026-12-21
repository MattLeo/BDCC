extends Module

# Cloning facility module. Needs the Cybernetics module (Ellis, the hidden lab
# and its crafting materials).
#
# questStage values (flag "CloningModule.questStage"):
#   0 = nothing yet, waiting for the cybernetics path to be completed
#   1 = saw a feral inmate break out of the sealed shaft
#   2 = met the executive, hasn't accepted the job
#   3 = accepted the job, going down the shaft
#   4 = found the damaged core, looking for couplings to repair it
#   5 = betrayed, trying to escape the private level
#   6 = escaped, restoring the bio-lab
#   7 = bio-lab restored, cloning chamber usable
#   8 = Ellis' clone was grown and woken up

const STAGE_NONE = 0
const STAGE_BREACH = 1
const STAGE_OFFER = 2
const STAGE_DESCENT = 3
const STAGE_CORE = 4
const STAGE_ESCAPE = 5
const STAGE_RESTORE = 6
const STAGE_CLONING = 7
const STAGE_REVIVED = 8

const COUPLINGS_NEEDED = 3    # couplings needed to repair the core
const GROW_DAYS = 5           # days a clone needs in the vat
const EXPOSURE_PER_ROOM = 4   # radiation gained per room in the shaft (max 100)

const FLOORS = {
	"CloneShaftFloor": "res://Modules/CloningModule/Floors/CloneShaftFloor.tscn",
	"CloneBioLabFloor": "res://Modules/CloningModule/Floors/CloneBioLabFloor.tscn",
	"ClonePrivateFloor": "res://Modules/CloningModule/Floors/ClonePrivateFloor.tscn",
}

func getFlags():
	return {
		"questStage": flag(FlagType.Number),
		"readyDay": flag(FlagType.Number),        # day the cybernetics path was seen as completed
		"breachDay": flag(FlagType.Number),
		"exposure": flag(FlagType.Number),        # 0-100, only grows inside the shaft
		"clearedRooms": flag(FlagType.Dict),      # {roomID: day it was cleared}
		"foremanBeaten": flag(FlagType.Bool),
		"foundCouplings": flag(FlagType.Dict),    # {roomID: true}
		"clearedGuards": flag(FlagType.Dict),     # {roomID: true}, private level
		"privateLockerLooted": flag(FlagType.Bool),
		"restoredSections": flag(FlagType.Dict),  # {sectionID: work steps done}
		"lastRestoreDay": flag(FlagType.Number),
		"foundLogs": flag(FlagType.Dict),         # {logID: true}
		"dnaProfiles": flag(FlagType.Dict),       # {profileID: profile}, see CloneDNA.gd
		"nextProfileID": flag(FlagType.Number),
		"vat": flag(FlagType.Dict),               # the growing clone, empty if none
		"ellisCloneID": flag(FlagType.Text),
		"ellisMind": flag(FlagType.Text),         # CloneDNA.MIND_* the clone was grown with
		"ellisPlace": flag(FlagType.Text),        # "lab", "slave" or "inmate"
		"ellisIntimate": flag(FlagType.Bool),
		"clonesGrown": flag(FlagType.Number),
	}

func _init():
	id = "CloningModule"
	author = "MattLeo"
	
	var path = "res://Modules/CloningModule/"
	scenes = [
		path+"Scenes/CloneBreachScene.gd",
		path+"Scenes/CloneOfferScene.gd",
		path+"Scenes/CloneShaftTravelScene.gd",
		path+"Scenes/CloneFeralScene.gd",
		path+"Scenes/CloneExposureScene.gd",
		path+"Scenes/CloneCoreScene.gd",
		path+"Scenes/CloneBetrayalScene.gd",
		path+"Scenes/ClonePrivateFightScene.gd",
		path+"Scenes/CloneRestoreScene.gd",
		path+"Scenes/CloneArchiveScene.gd",
		path+"Scenes/CloneBenchScene.gd",
		path+"Scenes/CloneScanScene.gd",
		path+"Scenes/CloneChamberScene.gd",
		path+"Scenes/CloneAwakenScene.gd",
		path+"Scenes/CloneEllisScene.gd",
		path+"Scenes/CloneAdultSlotScene.gd",
	]
	characters = [
		path+"Characters/CloneExecutive.gd",
		path+"Characters/CloneNurse.gd",
		path+"Characters/CloneOperative.gd",
		path+"Characters/CloneForeman.gd",
	]
	items = [
		path+"Items/CloneCoreCoupling.gd",
		path+"Items/CloneDNAScanner.gd",
		path+"Items/CloneGrowthMedium.gd",
	]
	statusEffects = [
		path+"StatusEffects/CloneRadiationStatus.gd",
	]
	events = [
		path+"Events/CloneStoryEvent.gd",
		path+"Events/CloneShaftEvent.gd",
		path+"Events/ClonePrivateEvent.gd",
		path+"Events/CloneBioLabEvent.gd",
	]
	quests = [
		path+"Quests/CloneQuest.gd",
	]

func register():
	.register()
	# Modules register before the world instances its floors, so this is in time.
	for floorID in FLOORS:
		GlobalRegistry.registerMapFloor(floorID, FLOORS[floorID])

func getStage() -> int:
	var stage = GM.main.getModuleFlag("CloningModule", "questStage", 0)
	if(stage == null):
		return 0
	return int(stage)

func hasCyberneticsFinished() -> bool:
	if(!GlobalRegistry.getModules().has("CyberneticsModule")):
		return false
	var stage = GM.main.getModuleFlag("CyberneticsModule", "questStage", 0)
	return stage != null && stage >= 5
