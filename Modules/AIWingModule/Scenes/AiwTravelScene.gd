extends SceneBase

# Walks the player between the prison, the core chamber and the third wing.
# Args: [targetRoomID]

const AIWingMod = preload("res://Modules/AIWingModule/Module.gd")

const TEXTS = {
	"aiwlab_entry": "You step through the gap in the wall behind the ring and follow the ramp down. It winds in a slow, smooth spiral, and the light walks ahead of you.",
	"aiwlab_hall": "You slip past the blast door, follow the rails down the silent shaft, cross the core chamber and take the spiral ramp behind the ring. The lights come on for you the whole way.",
	"cloneshaft_core": "You walk back up the spiral ramp and into the core chamber.",
	"mining_shafts_entering": "You make the long climb back up to the prison. It feels louder every time.",
}

var target = ""

func _init():
	sceneID = "AiwTravelScene"

func _initScene(_args = []):
	target = _args[0]

func _run():
	if(state == ""):
		saynn(TEXTS[target])
		addButton("Continue", "Keep going", "move")

func _react(_action: String, _args):
	if(_action == "move"):
		processTime((15 if target in ["aiwlab_hall", "mining_shafts_entering"] else 2) * 60)
		GM.pc.setLocation(target)
		aimCamera(target)
		endScene()
		# With a full meter, the android is waiting on the next visit
		if(target in ["aiwlab_entry", "aiwlab_hall"] && getModule("AIWingModule").getStage() == AIWingMod.STAGE_CAP):
			runScene("AiwRecordScene")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["target"] = target
	return data

func loadData(data):
	.loadData(data)
	target = SAVE.loadVar(data, "target", "aiwlab_entry")
