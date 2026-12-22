extends EventBase

# Everything outside of the wing: the ring's first words, talking with it in the
# core chamber, and the ways into the wing.

func _init():
	id = "AiwStoryEvent"

func registerTriggers(es):
	for roomID in ["clonelab_hall", "cloneshaft_core", "mining_shafts_entering"]:
		es.addTrigger(self, Trigger.EnteringRoom, roomID)

func react(_triggerID, _args):
	var module = getModule("AIWingModule")
	if(_args[0] != "clonelab_hall" || module.getStage() != module.STAGE_NONE || !module.isCloningFinished()):
		return false
	
	# Starts on the first visit after the day the cloning path was completed
	var readyDay = getModuleFlag("AIWingModule", "readyDay", -1)
	if(readyDay < 0):
		setModuleFlag("AIWingModule", "readyDay", GM.main.getDays())
		return false
	if(GM.main.getDays() <= readyDay):
		return false
	runScene("AiwContactScene")
	return true

func run(_triggerID, _args):
	var module = getModule("AIWingModule")
	var stage = module.getStage()
	var roomID = GM.pc.getLocation()
	
	if(roomID == "cloneshaft_core"):
		if(stage in [module.STAGE_CONTACT, module.STAGE_WING, module.STAGE_BODY]):
			addButton("The ring", "Talk with the mind in the ring", "scene", ["AiwRingTalkScene"])
		if(stage >= module.STAGE_WING):
			addButton("Third wing", "Follow the ramp down into the third wing", "travel", ["aiwlab_entry"])
	if(roomID == "mining_shafts_entering" && stage >= module.STAGE_WING):
		addButton("Third wing", "Slip past the blast door and go all the way down", "travel", ["aiwlab_hall"])

func getPriority():
	return 4

func onButton(_method, _args):
	if(_method == "scene"):
		runScene(_args[0])
	if(_method == "travel"):
		runScene("AiwTravelScene", _args)
