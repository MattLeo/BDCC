extends EventBase

func _init():
	id = "CyberLabElevatorRoomEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_elevator")

func run(_triggerID, _args):
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage != null && stage >= 5):
		saynn("A sturdy freight elevator now waits at the bottom of the shaft, its control panel glowing.")
		addButton("Elevator", "Use it", "elevator")
	else:
		saynn("The shaft is still unfinished. Scaffolding, cables and loose tools hang from the half-built frame.")
		addDisabledButton("Elevator", "There is no elevator here yet")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "elevator"):
		runScene("ElevatorScene")
