extends Module

# Cybernetics module: a hidden pre-AlphaTech lab under the mineshafts.
#
# questStage values (flag "CyberneticsModule.questStage"):
#   0 = Ellis not met yet
#   1 = met Ellis, declined to help for now
#   2 = helping Ellis search for the signal
#   3 = signal pinpointed, ready to dig through
#   4 = dug into the lab, building the elevator shaft
#   5 = elevator shaft finished, lab has its own elevator stop

const SIGNAL_NEEDED = 6       # signal progress needed to pinpoint the source
const SIGNAL_PER_SEARCH = 2   # gained from a dedicated search (once a day)
const SIGNAL_PER_SHIFT = 1    # gained from a normal mining shift
const SHAFT_NEEDED = 3        # shifts of work needed to finish the elevator shaft

const LAB_FLOOR_ID = "CyberLabFloor"
const LAB_FLOOR_PATH = "res://Modules/CyberneticsModule/Floors/CyberLabFloor.tscn"

func getFlags():
	return {
		"questStage": flag(FlagType.Number),
		"signalProgress": flag(FlagType.Number),
		"lastSearchDay": flag(FlagType.Number),
		"shaftProgress": flag(FlagType.Number),
		"lastShaftWorkDay": flag(FlagType.Number),
		"askedAboutEllis": flag(FlagType.Bool),
		"askedAboutLab": flag(FlagType.Bool),
		"lastSalvageDay": flag(FlagType.Number),
		"installedImplants": flag(FlagType.Dict), # {location: implantID}
		"ellisGone": flag(FlagType.Bool), # set by other mods when Ellis is no longer around
	}

func _init():
	id = "CyberneticsModule"
	author = "MattLeo"
	
	scenes = [
		"res://Modules/CyberneticsModule/Scenes/CyberEllisIntroScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberSignalSearchScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberBreakthroughScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberShaftWorkScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberEllisTalkScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberCrawlTunnelScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberWorkbenchScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberImplantMachineScene.gd",
		"res://Modules/CyberneticsModule/Scenes/CyberSalvageScene.gd",
	]
	items = [
		"res://Modules/CyberneticsModule/Items/CyberScrapAlloy.gd",
		"res://Modules/CyberneticsModule/Items/CyberCircuitBoard.gd",
		"res://Modules/CyberneticsModule/Items/CyberPowerCell.gd",
		"res://Modules/CyberneticsModule/Items/CyberBioGel.gd",
		"res://Modules/CyberneticsModule/Items/CyberImplantItem.gd",
	]
	statusEffects = [
		"res://Modules/CyberneticsModule/StatusEffects/CyberImplantsStatus.gd",
	]
	characters = [
		"res://Modules/CyberneticsModule/Characters/CyberEngineer.gd",
	]
	events = [
		"res://Modules/CyberneticsModule/Events/CyberMineshaftEvent.gd",
		"res://Modules/CyberneticsModule/Events/CyberMiningShiftEvent.gd",
		"res://Modules/CyberneticsModule/Events/CyberLabTunnelEvent.gd",
		"res://Modules/CyberneticsModule/Events/CyberLabWorkshopEvent.gd",
		"res://Modules/CyberneticsModule/Events/CyberLabElevatorRoomEvent.gd",
		"res://Modules/CyberneticsModule/Events/CyberElevatorEvent.gd",
	]
	quests = [
		"res://Modules/CyberneticsModule/Quests/CyberSignalQuest.gd",
	]

func register():
	.register()
	# Adds the lab as its own map floor without touching the core floor folder.
	# Modules register before the world instances its floors, so this is in time.
	GlobalRegistry.registerMapFloor(LAB_FLOOR_ID, LAB_FLOOR_PATH)
