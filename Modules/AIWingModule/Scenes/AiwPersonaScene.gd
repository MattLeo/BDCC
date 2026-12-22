extends SceneBase

# The embedding cradle: waking small minds and giving them a place to live.
# Args: [] for the cradle, or [personaID] to talk with one that's already awake.

const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")

var personaID = ""

func _init():
	sceneID = "AiwPersonaScene"

func _initScene(_args = []):
	if(_args.size() > 0):
		personaID = _args[0]
		state = "talk"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("Three glass beads rest in a tray next to the pit. Each one holds a small, simple mind that was woven long ago and never got to live anywhere. You can move each of them into a part of the wing.")
		
		for id in AiwWingDB.PERSONAS:
			var persona = AiwWingDB.PERSONAS[id]
			var needs = "Needs: "+AiwWingDB.getMaterialsText(persona["materials"])
			if(AiwWingDB.hasPersona(id)):
				addDisabledButton(persona["name"], "Already awake")
			elif(AiwWingDB.hasMaterials(persona["materials"])):
				addButton(persona["name"], persona["tooltip"]+". "+needs, "wake", [id])
			else:
				addDisabledButton(persona["name"], persona["tooltip"]+". You don't have enough materials. "+needs)
		addButton("Leave", "Step away from the cradle", "endthescene")
	
	if(state == "woken"):
		saynn("You wire up a new home for it, set the bead down in the middle of the pit and step back.")
		
		saynn(AiwWingDB.PERSONAS[personaID]["intro"])
		
		addButton("Continue", "The wing feels a little less empty", "")
	
	if(state == "talk"):
		saynn(RNG.pick(AiwWingDB.PERSONAS[personaID]["talk"]))
		addButton("Leave", "Leave it to its work", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "wake"):
		personaID = _args[0]
		AiwWingDB.takeMaterials(AiwWingDB.PERSONAS[personaID]["materials"])
		AiwWingDB.addPersona(personaID)
		processTime(60 * 60)
		addExperienceToPlayer(20)
		setState("woken")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["personaID"] = personaID
	return data

func loadData(data):
	.loadData(data)
	personaID = SAVE.loadVar(data, "personaID", "")
