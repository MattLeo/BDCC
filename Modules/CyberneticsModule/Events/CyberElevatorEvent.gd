extends EventBase

# Adds the hidden lab as a stop on the main elevator once the shaft is built.

func _init():
	id = "CyberElevatorEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.InsideElevator)

func run(_triggerID, _args):
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null || stage < 5):
		return
	
	if(GM.pc.getLocation() == "cyberlab_elevator"):
		addDisabledButton("Old lab", "You are already here")
		return
	addButton("Old lab", "The hidden lab buried under the mineshafts", "golab")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "golab"):
		GM.pc.setLocation("cyberlab_elevator")
		GM.main.endCurrentScene()
		GM.main.reRun()
