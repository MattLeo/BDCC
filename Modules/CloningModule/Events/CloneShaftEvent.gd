extends EventBase

# The sealed shaft: radiation, ferals, couplings and the core.

const CloningMod = preload("res://Modules/CloningModule/Module.gd")

const FERAL_ROOMS = {
	"cloneshaft_rails": "inmate",
	"cloneshaft_fork": "inmate",
	"cloneshaft_bunk": "inmate",
	"cloneshaft_collapse": "engineer",
	"cloneshaft_drill": "engineer",
	"cloneshaft_foreman": "foreman",
	"cloneshaft_glow": "inmate",
	"cloneshaft_excavator": "engineer",
}
const COUPLING_ROOMS = {
	"cloneshaft_lockers": "One of the lockers has been turned into a shrine. Candles, a torn-out magazine page, and in the middle of it, a pale metal ring that hums when you get close.",
	"cloneshaft_drill": "A pale metal ring is stuck on the melted drill bit, like somebody tried to wear it down and gave up.",
	"cloneshaft_excavator": "Something pale is glinting between the teeth of the excavator's scoop.",
}
const FERALS_RETURN_DAYS = 3

func _init():
	id = "CloneShaftEvent"

func registerTriggers(es):
	for roomID in ["cloneshaft_gate", "cloneshaft_core", "cloneshaft_lockers"] + FERAL_ROOMS.keys():
		es.addTrigger(self, Trigger.EnteringRoom, roomID)

func isDangerous() -> bool:
	return getModule("CloningModule").getStage() < CloningMod.STAGE_ESCAPE

func hasFeral(roomID:String) -> bool:
	if(!FERAL_ROOMS.has(roomID) || !isDangerous()):
		return false
	if(FERAL_ROOMS[roomID] == "foreman"):
		return !getModuleFlag("CloningModule", "foremanBeaten", false)
	var cleared = getModuleFlag("CloningModule", "clearedRooms", {})
	return !cleared.has(roomID) || GM.main.getDays() - cleared[roomID] >= FERALS_RETURN_DAYS

func react(_triggerID, _args):
	if(!isDangerous()):
		return false
	var roomID = _args[0]
	
	if(roomID != "cloneshaft_gate"):
		var exposure = int(min(100, getModuleFlag("CloningModule", "exposure", 0) + CloningMod.EXPOSURE_PER_ROOM))
		setModuleFlag("CloningModule", "exposure", exposure)
		if(exposure >= 100):
			runScene("CloneExposureScene")
			return true
	
	if(hasFeral(roomID)):
		runScene("CloneFeralScene", [roomID, FERAL_ROOMS[roomID]])
		return true
	
	if(roomID == "cloneshaft_core" && getModule("CloningModule").getStage() < CloningMod.STAGE_CORE):
		runScene("CloneCoreScene", ["find"])
		return true
	return false

func run(_triggerID, _args):
	var roomID = GM.pc.getLocation()
	var dangerous = isDangerous()
	
	if(!dangerous && FERAL_ROOMS.has(roomID)):
		saynn("It's quiet here now. The ferals are gone, taken up to medical with sheets around their shoulders and no idea what to say to each other.")
	
	if(roomID == "cloneshaft_gate"):
		addButton("Leave shaft", "Go back to the mineshafts", "travel", ["mining_shafts_entering"])
	
	if(COUPLING_ROOMS.has(roomID) && dangerous && !getModuleFlag("CloningModule", "foundCouplings", {}).has(roomID)):
		saynn(COUPLING_ROOMS[roomID])
		addButton("Take ring", "It might be important", "coupling", [roomID])
	
	if(roomID == "cloneshaft_core"):
		if(dangerous):
			var have = GM.pc.getInventory().getXOfTotal("CloneCoreCoupling")
			if(have >= CloningMod.COUPLINGS_NEEDED):
				addButton("Repair core", "Put the couplings back where they belong", "repair")
			else:
				addDisabledButton("Repair core", "You need "+str(CloningMod.COUPLINGS_NEEDED)+" power couplings and have "+str(have))
		else:
			addButton("Bio-lab", "Go through the tall door", "travel", ["clonelab_entry"])

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "travel"):
		runScene("CloneShaftTravelScene", _args)
	if(_method == "repair"):
		runScene("CloneCoreScene", ["repair"])
	if(_method == "coupling"):
		var found = getModuleFlag("CloningModule", "foundCouplings", {}).duplicate()
		if(found.has(_args[0])):
			return
		found[_args[0]] = true
		setModuleFlag("CloningModule", "foundCouplings", found)
		var _ok = GM.pc.getInventory().addXOfItemID("CloneCoreCoupling", 1)
		addMessage("You took a power coupling ("+str(found.size())+"/"+str(CloningMod.COUPLINGS_NEEDED)+")")
