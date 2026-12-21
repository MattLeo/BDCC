extends EventBase

# Everything that happens on the prison's normal floors: the breach, Harrow's
# offer, and the entrance to the sealed shaft.

const MINE_ROOMS = ["mining_elevator", "mining_nearentrance", "mining_shafts_entering"]

func _init():
	id = "CloneStoryEvent"

func registerTriggers(es):
	for roomID in MINE_ROOMS:
		es.addTrigger(self, Trigger.EnteringRoom, roomID)
	es.addTrigger(self, Trigger.WakeUpInCell)

func canStartStory() -> bool:
	return !GM.main.isVeryLate() && !GM.main.MS.isOnMission() && !GM.main.isInDungeon()

func react(_triggerID, _args):
	var module = getModule("CloningModule")
	var stage = module.getStage()
	if(stage > module.STAGE_BREACH || !canStartStory()):
		return false
	
	if(stage == module.STAGE_NONE):
		if(!module.hasCyberneticsFinished()):
			return false
		var readyDay = getModuleFlag("CloningModule", "readyDay", -1)
		if(readyDay < 0):
			setModuleFlag("CloningModule", "readyDay", GM.main.getDays())
			return false
		if(_triggerID != Trigger.EnteringRoom || GM.main.getDays() <= readyDay):
			return false
		runScene("CloneBreachScene")
		return true
	
	# Harrow sends for the player the next morning, or when they're back at the mines
	if(GM.main.getDays() <= getModuleFlag("CloningModule", "breachDay", 0)):
		return false
	runScene("CloneOfferScene")
	return true

func run(_triggerID, _args):
	if(_triggerID != Trigger.EnteringRoom || GM.pc.getLocation() != "mining_shafts_entering"):
		return
	var module = getModule("CloningModule")
	var stage = module.getStage()
	
	if(stage == module.STAGE_BREACH):
		saynn("The blast door in the side passage has been welded shut. Something on the other side of it keeps scratching.")
	elif(stage == module.STAGE_OFFER):
		saynn("A guard in unmarked armor is leaning next to the blast door in the side passage, pretending to be bored.")
		addButtonUnlessLate("Sealed shaft", "Tell the guard that you want to talk about the job", "offer")
	elif(stage in [module.STAGE_DESCENT, module.STAGE_CORE]):
		saynn("The blast door in the side passage is waiting for your wristband.")
		addButtonWithChecks("Sealed shaft", "Go through the blast door", "travel", ["cloneshaft_gate"], [[ButtonChecks.NotLate]])
	elif(stage >= module.STAGE_RESTORE):
		addButton("Bio-lab", "Slip past the blast door and take the long way down", "travel", ["clonelab_hall"])

func getPriority():
	return 5

func onButton(_method, _args):
	if(_method == "offer"):
		runScene("CloneOfferScene", ["return"])
	if(_method == "travel"):
		runScene("CloneShaftTravelScene", _args)
