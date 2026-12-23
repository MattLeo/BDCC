extends EventBase

# The third wing: restoring sections, using them, the small minds and Keeper.

const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")

func _init():
	id = "AiwLabEvent"

func registerTriggers(es):
	for roomID in ["aiwlab_entry", "aiwlab_hall", "aiwlab_loom", "aiwlab_archive", "aiwlab_cradle", "aiwlab_forge", "aiwlab_quarters"]:
		es.addTrigger(self, Trigger.EnteringRoom, roomID)

func run(_triggerID, _args):
	var module = getModule("AIWingModule")
	var stage = module.getStage()
	var roomID = GM.pc.getLocation()
	
	if(roomID in ["aiwlab_hall", "aiwlab_quarters"] && stage >= module.STAGE_AWAKE):
		runKeeper()
	
	for personaID in AiwWingDB.PERSONAS:
		var persona = AiwWingDB.PERSONAS[personaID]
		if(persona["room"] == roomID && AiwWingDB.hasPersona(personaID)):
			saynn(persona["room_text"])
			addButton(persona["name"], "Say hello", "scene", ["AiwPersonaScene", [personaID]])
	
	if(roomID == "aiwlab_entry"):
		addButton("Core chamber", "Walk back up the ramp", "travel", ["cloneshaft_core"])
		addButton("Mineshafts", "Take the long way back up to the prison", "travel", ["mining_shafts_entering"])
	
	for sectionID in AiwWingDB.SECTIONS:
		if(AiwWingDB.SECTIONS[sectionID]["room"] == roomID && !AiwWingDB.isRestored(sectionID)):
			runRestore(sectionID)
			return
	
	if(roomID == "aiwlab_archive"):
		addButton("Voices", "Listen to what the builders left behind", "scene", ["AiwArchiveScene", []])
	if(roomID == "aiwlab_cradle"):
		addButton("Cradle", "Wake one of the small minds and give it something to live in", "scene", ["AiwPersonaScene", []])
		addButton("Weapon", "Give a mind to something that you can carry into a fight", "scene", ["AiwWeaponCradleScene", []])
	if(roomID == "aiwlab_forge"):
		if(stage >= module.STAGE_AWAKE):
			addButton("Body forge", "Change the android's body", "scene", ["AiwForgeScene", []])
		else:
			addButton("Body forge", "Design a body for Keeper", "scene", ["AiwForgeScene", []])

func runKeeper():
	var module = getModule("AIWingModule")
	if(!module.hasAndroid()):
		return
	var android = GM.main.getCharacter(module.getAndroidID())
	if(GM.pc.getLocation() == "aiwlab_quarters"):
		saynn("Some of the cushions on the bed have been arranged by size. "+android.getName()+" has been here.")
	else:
		saynn(android.getName()+" is here, one hand resting against the wall, feeling the wing hum.")
	addButton(android.getName(), "Spend some time together", "scene", ["AiwKeeperScene", []])

func runRestore(sectionID):
	var section = AiwWingDB.SECTIONS[sectionID]
	for neededID in section["needs"]:
		if(!AiwWingDB.isRestored(neededID)):
			addDisabledButton("Restore", "You need to restore this first: "+AiwWingDB.SECTIONS[neededID]["name"].to_lower())
			return
	if(getModuleFlag("AIWingModule", "lastRestoreDay", -1) == GM.main.getDays()):
		addDisabledButton("Restore", "You've done enough for one day. Come back tomorrow")
	elif(GM.pc.getStamina() < 40):
		addDisabledButton("Restore", "You're too tired for heavy work right now")
	else:
		addButtonWithChecks("Restore", "Work on the "+section["name"].to_lower(), "scene", ["AiwRestoreScene", [sectionID]], [[ButtonChecks.NotLate], [ButtonChecks.NotHandsBlocked]])

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "scene"):
		runScene(_args[0], _args[1])
	if(_method == "travel"):
		runScene("AiwTravelScene", _args)
