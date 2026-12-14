extends EventBase

# Ellis in the workshop, the elevator shaft task, and placeholders for the
# workbench and implant machine (stages 3 and 4 of the build).

func _init():
	id = "CyberLabWorkshopEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_workshop")
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_implant")

func run(_triggerID, _args):
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null):
		stage = 0
	
	if(GM.pc.getLocation() == "cyberlab_implant"):
		addDisabledButton("Implant machine", "The machine is dark. Ellis hasn't got it powered yet")
		return
	
	saynn("Ellis is here, hunched over one of the benches.")
	addButtonUnlessLate("Ellis", "Talk with the engineer", "talk")
	
	if(stage == 4):
		if(getModuleFlag("CyberneticsModule", "lastShaftWorkDay", -1) == GM.main.getDays()):
			addDisabledButton("Build shaft", "You already helped with the shaft today. Come back tomorrow")
		elif(GM.pc.getStamina() < 40):
			addDisabledButton("Build shaft", "You're too tired for heavy work right now")
		else:
			addButtonWithChecks("Build shaft", "Help Ellis build the elevator shaft for a few hours", "shaft", [], [ButtonChecks.NotLate, ButtonChecks.NotHandsBlocked])
	
	addDisabledButton("Workbench", "The fabricators are still dormant. Ellis is working on it")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "talk"):
		runScene("CyberEllisTalkScene")
	if(_method == "shaft"):
		runScene("CyberShaftWorkScene")
