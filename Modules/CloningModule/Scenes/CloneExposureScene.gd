extends SceneBase

# The player's exposure reached 100% while still inside the shaft.

var npcID = ""
var npc2ID = ""

func _init():
	sceneID = "CloneExposureScene"

func _reactInit():
	npcID = InmateGenerator.new().generate({NpcGen.Temporary: true}).getID()
	getCharacter(npcID).npcName = "Feral inmate"
	npc2ID = EngineerGenerator.new().generate({NpcGen.Temporary: true}).getID()
	getCharacter(npc2ID).npcName = "Feral engineer"
	addCharacter(npcID)
	addCharacter(npc2ID)

func resolveCustomCharacterName(_charID):
	if(_charID == "npc"):
		return npcID
	if(_charID == "npc2"):
		return npc2ID

func _run():
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc=npcID})
		saynn("Your wristband blinks red, then goes dark. You notice it the way you'd notice something happening to somebody else.")
		
		saynn("It's so warm. Your clothes are too tight, your thoughts are too slow, and the violet light in the rock beats in time with your heart. Or the other way around. When two of the ferals walk out of the dark, you don't raise your fists.")
		
		saynn("They don't attack. They sniff at you, and then they lean in close, like you're one of them. You are, a little.")
		
		addButton("Let go", "Stop thinking", "slot")
		addButton("Fight it", "Use your last clear thought to run", "run")
	
	if(state == "after"):
		playAnimation(StageScene.Sleeping, "sleep")
		saynn("Two guards in unmarked armor find you behind the blast door, half naked and laughing at nothing. By the time they've poured a second bucket of water over you, you remember your own name.")
		
		addButton("Continue", "Never again. Probably", "endthescene")
	
	if(state == "run"):
		playAnimation(StageScene.Solo, "stand")
		saynn("You bite down on your own lip until it bleeds. The pain is sharp and boring, and it's yours. You hold on to it and run.")
		
		saynn("You don't remember most of the way up. When your head clears, you're standing in the mining level with your forehead against the cold outside of the blast door.")
		
		addButton("Continue", "That was close", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "slot"):
		runScene("CloneAdultSlotScene", ["exposure_collapse", {"npc": npcID, "npc2": npc2ID}], "exposureslot")
		return
	
	if(_action == "run"):
		GM.pc.addPain(20)
		GM.pc.addStamina(-50)
		leaveShaft()
	
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "exposureslot"):
		processTime(2 * 60 * 60)
		GM.pc.addStamina(-50)
		leaveShaft()
		setState("after")

func leaveShaft():
	clearCharacter()
	setModuleFlag("CloningModule", "exposure", 0)
	GM.pc.setLocation("mining_shafts_entering")
	aimCameraAndSetLocName("mining_shafts_entering")

func saveData():
	var data = .saveData()
	data["npcID"] = npcID
	data["npc2ID"] = npc2ID
	return data

func loadData(data):
	.loadData(data)
	npcID = SAVE.loadVar(data, "npcID", "")
	npc2ID = SAVE.loadVar(data, "npc2ID", "")
