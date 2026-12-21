extends EventBase

# The bio-lab: restoring sections, using them, and Ellis' clone.

const CloneLabDB = preload("res://Modules/CloningModule/CloneLabDB.gd")
const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")
const CloningMod = preload("res://Modules/CloningModule/Module.gd")

func _init():
	id = "CloneBioLabEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.EnteringRoom, "clonelab_entry")
	for sectionID in CloneLabDB.SECTIONS:
		es.addTrigger(self, Trigger.EnteringRoom, CloneLabDB.SECTIONS[sectionID]["room"])

func run(_triggerID, _args):
	var roomID = GM.pc.getLocation()
	if(roomID == "clonelab_entry"):
		addButton("Core chamber", "Step out into the core chamber", "travel", ["cloneshaft_core"])
		addButton("Mineshafts", "Take the long way back up to the prison", "travel", ["mining_shafts_entering"])
		return
	
	if(roomID == "clonelab_hall"):
		runEllis()
	
	for sectionID in CloneLabDB.SECTIONS:
		if(CloneLabDB.SECTIONS[sectionID]["room"] == roomID && !CloneLabDB.isRestored(sectionID)):
			runRestore(sectionID)
			return
	
	if(roomID == "clonelab_bench"):
		addButton("Workbench", "Build DNA scanners and growth medium", "scene", ["CloneBenchScene"])
	if(roomID == "clonelab_archive"):
		addButton("Reading desk", "Read or search the data logs", "scene", ["CloneArchiveScene"])
	if(roomID == "clonelab_chamber"):
		var daysLeft = CloneDNA.getVatDaysLeft(CloningMod.GROW_DAYS)
		if(daysLeft == 0):
			saynn("The vat is glowing green. Somebody is ready to wake up.")
		elif(daysLeft > 0):
			saynn("A shape is floating in the vat. Days left: "+str(daysLeft))
		addButton("Cloning vat", "Use the control pillar", "scene", ["CloneChamberScene"])

func runRestore(sectionID):
	var section = CloneLabDB.SECTIONS[sectionID]
	for neededID in section["needs"]:
		if(!CloneLabDB.isRestored(neededID)):
			addDisabledButton("Restore", "You need to restore this first: "+CloneLabDB.SECTIONS[neededID]["name"].to_lower())
			return
	if(getModuleFlag("CloningModule", "lastRestoreDay", -1) == GM.main.getDays()):
		addDisabledButton("Restore", "You've done enough for one day. Come back tomorrow")
	elif(GM.pc.getStamina() < 40):
		addDisabledButton("Restore", "You're too tired for heavy work right now")
	else:
		addButtonWithChecks("Restore", "Work on the "+section["name"].to_lower(), "restore", [sectionID], [[ButtonChecks.NotLate], [ButtonChecks.NotHandsBlocked]])

func runEllis():
	if(getModuleFlag("CloningModule", "ellisPlace", "") != "lab"):
		return
	var clone = GM.main.getCharacter(getModuleFlag("CloningModule", "ellisCloneID", ""))
	if(clone == null):
		return
	saynn(clone.getName()+" is here, surrounded by half a pillar's worth of parts.")
	addButton(clone.getName(), "Talk with Ellis' clone", "scene", ["CloneEllisScene"])

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "travel"):
		runScene("CloneShaftTravelScene", _args)
	if(_method == "restore"):
		runScene("CloneRestoreScene", _args)
	if(_method == "scene"):
		runScene(_args[0])
