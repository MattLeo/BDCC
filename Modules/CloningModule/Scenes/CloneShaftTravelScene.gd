extends SceneBase

# Walks the player between the prison, the sealed shaft and the bio-lab.
# Args: [targetRoomID]

var target = ""

const TEXTS = {
	"cloneshaft_gate": "You hold your wristband against the blast door. The lock thinks about it, then lets you through. The door closes behind you a lot faster than it opened.",
	"mining_shafts_entering": "You make your way back up and out. The air of the mining level has never tasted this good.",
	"clonelab_entry": "The tall door recognizes the touch of the repaired core and slides open for you without a sound.",
	"cloneshaft_core": "You step out of the airlock and back into the core chamber. The ring of pale metal turns slowly in the air, calm and quiet now.",
	"clonelab_hall": "You slip past the blast door, follow the rails down into the silent shaft, cross the core chamber and step through the tall door. It's a long walk, but nobody else is making it.",
}

func _init():
	sceneID = "CloneShaftTravelScene"

func _initScene(_args = []):
	target = _args[0]

func _run():
	if(state == ""):
		saynn(TEXTS[target])
		if(target == "mining_shafts_entering" && getModuleFlag("CloningModule", "exposure", 0) > 0):
			saynn("The heat under your skin fades with every breath, and your thoughts slowly become your own again.")
		
		addButton("Continue", "Keep going", "move")

func _react(_action: String, _args):
	if(_action == "move"):
		var longWalk = (target in ["mining_shafts_entering", "clonelab_hall"])
		processTime((15 if longWalk else 2) * 60)
		if(target == "mining_shafts_entering"):
			setModuleFlag("CloningModule", "exposure", 0)
		GM.pc.setLocation(target)
		aimCamera(target)
		endScene()
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["target"] = target
	return data

func loadData(data):
	.loadData(data)
	target = SAVE.loadVar(data, "target", "cloneshaft_gate")
