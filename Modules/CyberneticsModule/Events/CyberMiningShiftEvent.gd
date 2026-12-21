extends EventBase

# Every normal mining shift nudges the signal hunt along a little.
# Once the lab is found, shifts can also turn up crafting materials.

const CyberMod = preload("res://Modules/CyberneticsModule/Module.gd")

func _init():
	id = "CyberMiningShiftEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.WorkingInMines)

func react(_triggerID, _args):
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null):
		stage = 0
	
	if(stage >= 4):
		var inventory = GM.pc.getInventory()
		if(RNG.chance(40)):
			var _ok = inventory.addXOfItemID("CyberScrapAlloy", 1)
			addMessage("You found a chunk of scrap alloy in the rock and pocketed it for the workbench.")
		if(RNG.chance(15)):
			var _ok2 = inventory.addXOfItemID("CyberCircuitBoard", 1)
			addMessage("You found an old circuit board buried in the rubble.")
		return false
	
	if(stage != 2):
		return false
	
	var progress = getModuleFlag("CyberneticsModule", "signalProgress", 0)
	if(progress == null):
		progress = 0
	if(progress >= CyberMod.SIGNAL_NEEDED):
		return false
	
	progress = int(min(CyberMod.SIGNAL_NEEDED, progress + CyberMod.SIGNAL_PER_SHIFT))
	setModuleFlag("CyberneticsModule", "signalProgress", progress)
	if(progress >= CyberMod.SIGNAL_NEEDED):
		setModuleFlag("CyberneticsModule", "questStage", 3)
		addMessage("While mining, you get a clear fix on the signal. You should tell Ellis right away!")
	else:
		addMessage("While mining, you keep an ear on the rock like Ellis showed you. The signal seems a little clearer.")
	return false

func getPriority():
	return 0
