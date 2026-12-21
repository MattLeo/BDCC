extends EventBase

# Ellis in the workshop, the elevator shaft task, the workbench, the implant
# machine, and salvaging in the records room.

func _init():
	id = "CyberLabWorkshopEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_workshop")
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_implant")
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_records")

func run(_triggerID, _args):
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null):
		stage = 0
	
	if(GM.pc.getLocation() == "cyberlab_implant"):
		if(stage >= 5):
			addButtonUnlessLate("Implant machine", "Install or remove cybernetic implants", "implant")
		else:
			addDisabledButton("Implant machine", "The machine is dark. It needs more power than the lab has right now")
		return
	
	if(GM.pc.getLocation() == "cyberlab_records"):
		if(stage < 4):
			return
		if(getModuleFlag("CyberneticsModule", "lastSalvageDay", -1) == GM.main.getDays()):
			addDisabledButton("Salvage", "You've already picked through what's easy to reach today")
		elif(GM.pc.getStamina() < 20):
			addDisabledButton("Salvage", "You're too tired to dig through junk right now")
		else:
			addButtonWithChecks("Salvage", "Search the lab for parts you could use for implants", "salvage", [], [ButtonChecks.NotLate, ButtonChecks.NotHandsBlocked])
		return
	
	if(!getModuleFlag("CyberneticsModule", "ellisGone", false)):
		saynn("Ellis is here, hunched over one of the benches.")
		addButtonUnlessLate("Ellis", "Talk with the engineer", "talk")
	else:
		saynn("The bench Ellis used to hunch over is empty. His tools are still lined up by size.")
	
	if(stage == 4):
		if(getModuleFlag("CyberneticsModule", "lastShaftWorkDay", -1) == GM.main.getDays()):
			addDisabledButton("Build shaft", "You already helped with the shaft today. Come back tomorrow")
		elif(GM.pc.getStamina() < 40):
			addDisabledButton("Build shaft", "You're too tired for heavy work right now")
		else:
			addButtonWithChecks("Build shaft", "Help Ellis build the elevator shaft for a few hours", "shaft", [], [ButtonChecks.NotLate, ButtonChecks.NotHandsBlocked])
	
	if(stage >= 5):
		addButtonUnlessLate("Workbench", "Build cybernetic implants", "workbench")
	else:
		addDisabledButton("Workbench", "The fabricators are still dormant. They need more power than the crawlway cables can carry")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "talk"):
		runScene("CyberEllisTalkScene")
	if(_method == "shaft"):
		runScene("CyberShaftWorkScene")
	if(_method == "workbench"):
		runScene("CyberWorkbenchScene")
	if(_method == "implant"):
		runScene("CyberImplantMachineScene")
	if(_method == "salvage"):
		runScene("CyberSalvageScene")
