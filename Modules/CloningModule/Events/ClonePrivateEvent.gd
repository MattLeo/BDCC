extends EventBase

# The private level: guards, the boss at the exit and a few things to find.

const CloningMod = preload("res://Modules/CloningModule/Module.gd")
const GUARD_ROOMS = ["cloneprivate_guardpost", "cloneprivate_junction"]

func _init():
	id = "ClonePrivateEvent"

func registerTriggers(es):
	for roomID in GUARD_ROOMS + ["cloneprivate_exit", "cloneprivate_office", "cloneprivate_holding"]:
		es.addTrigger(self, Trigger.EnteringRoom, roomID)

func react(_triggerID, _args):
	if(getModule("CloningModule").getStage() != CloningMod.STAGE_ESCAPE):
		return false
	var roomID = _args[0]
	if(roomID in GUARD_ROOMS && !getModuleFlag("CloningModule", "clearedGuards", {}).has(roomID)):
		runScene("ClonePrivateFightScene", [roomID, "guard"])
		return true
	if(roomID == "cloneprivate_exit"):
		runScene("ClonePrivateFightScene", [roomID, "boss"])
		return true
	return false

func run(_triggerID, _args):
	var roomID = GM.pc.getLocation()
	if(roomID == "cloneprivate_office"):
		saynn("One of the folders lies open on the desk: 'Project Lodestone. Purpose of station: excavation. Purpose of inmates: excavation. Sites located: 1 (biological). Sites suspected: 3.' Somebody has circled the three. They don't know about the cybernetics lab yet.")
	if(roomID == "cloneprivate_holding"):
		if(!getModuleFlag("CloningModule", "privateLockerLooted", false)):
			saynn("There's a first aid cabinet on the wall, stocked for patients who can't complain.")
			addButton("Cabinet", "Take what you can use", "loot")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "loot"):
		setModuleFlag("CloningModule", "privateLockerLooted", true)
		var _ok = GM.pc.getInventory().addXOfItemID("painkillers", 2)
		_ok = GM.pc.getInventory().addXOfItemID("CyberBioGel", 1)
		addMessage("You found some painkillers and a vial of bio-gel")
