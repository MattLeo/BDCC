extends SceneBase

# Fights on the private level. Args: [roomID, kind], kind is "guard" or "boss".

var roomID = ""
var kind = "guard"
var npcID = ""

func _init():
	sceneID = "ClonePrivateFightScene"

func _initScene(_args = []):
	roomID = _args[0]
	kind = _args[1]

func _reactInit():
	if(kind == "boss"):
		npcID = "cloneoperative"
	else:
		npcID = GuardGenerator.new().generate({NpcGen.Temporary: true}).getID()
		getCharacter(npcID).npcName = "Private guard"
	addCharacter(npcID)

func resolveCustomCharacterName(_charID):
	if(_charID == "npc"):
		return npcID

func _run():
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc=npcID})
		if(kind == "boss"):
			saynn("The wolf from the core chamber stands in front of the only door out, arms crossed, mask off. He looks at your torn straps, at the blood on your hands, and then back at your face. He seems to be redoing some calculation.")
			
			saynn("[say=npc]You're supposed to be drooling.[/say]")
			
			saynn("[say=pc]Sorry to disappoint. Move.[/say]")
			
			saynn("[say=npc]It's nothing personal. I liked watching you work.[/say]")
			
			addButton("Fight", "He's between you and the exit", "fight")
		else:
			saynn("A guard in unmarked armor looks up. It takes {npc.himHer} a second to understand what {npc.he} {npc.isAre} seeing. Patients on this level don't usually walk around.")
			
			saynn("[say=npc]Hey. HEY! We've got one loose![/say]")
			
			addButton("Fight", "Shut them up, quickly", "fight")
	
	if(state == "won"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID, npcAction="defeat"})
		saynn("You drag {npc.himHer} behind the nearest desk and take a moment to catch your breath. No alarm. Harrow probably never told anyone up there that this level exists, so there's nobody to call.")
		
		addButton("Continue", "Keep moving", "endthescene")
	
	if(state == "bosswon"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID, npcAction="defeat"})
		saynn("Six goes down on one knee, tries to stand, and thinks better of it.")
		
		saynn("[say=npc]..He'll send me after you. You know that.[/say]")
		
		saynn("You take out the datapad and press play. Harrow's soft, friendly voice fills the corridor. 'Is a shovel. A very profitable shovel.'")
		
		saynn("[say=pc]Tell him I made copies. If I have another accident, everybody on this station gets to listen to it. His shareholders too.[/say]")
		
		saynn("Six listens to the recording until the end. Then, very slowly, he slides his keycard over the floor to you.")
		
		saynn("[say=npc]I'll tell him you got away before I got here.[/say]")
		
		addButton("The elevator", "Leave this place", "escape")
	
	if(state == "escape"):
		removeCharacter(npcID)
		playAnimation(StageScene.Solo, "stand")
		saynn("The service elevator drops you off behind a panel in the main hall that you must have walked past a hundred times. Inmates shuffle by on their way to the canteen. Somebody complains about the soup. It's an ordinary day.")
		
		saynn("The official story spreads by the evening. A cave-in at the sealed shaft, one engineer dead, one inmate miraculously unharmed. People ask you what it was like. You tell them that you don't remember.")
		
		saynn("In your cell, you open Ellis' datapad and begin to read.")
		
		addButton("Continue", "You have a lab to rebuild", "endthescene")
	
	if(state == "lost"):
		playAnimation(StageScene.Duo, "defeat", {npc=npcID})
		saynn("You hit the floor and don't manage to get up again. {npc.He} {npc.verbS('drag')} you down the corridor by your collar.")
		
		saynn("[say=npc]Back in the box. Someone needs to wake up the nurse.[/say]")
		
		addButton("Continue", "See what happens next", "cell")
	
	if(state == "cell"):
		removeCharacter(npcID)
		playAnimation(StageScene.Solo, "sit")
		saynn("You're thrown into one of the glass cells. {npc.He} {npc.verbS('forget')} just one thing: you still have the nurse's keycard. You give yourself some time to stop hurting. Then you swipe it.")
		
		addButton("Continue", "Try again", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "fight"):
		runScene("FightScene", [npcID], "privatefight")
		return
	
	if(_action == "escape"):
		setModuleFlag("CloningModule", "questStage", 6)
		GM.pc.setLocation("hall_elevator")
		aimCameraAndSetLocName("hall_elevator")
		addMessage("Quest updated: The Sealed Shaft")
	
	if(_action == "cell"):
		processTime(60 * 60)
		GM.pc.addPain(-GM.pc.getPain())
		GM.pc.addLust(-GM.pc.getLust())
		GM.pc.addStamina(GM.pc.getMaxStamina())
		GM.pc.setLocation("cloneprivate_holding")
		aimCameraAndSetLocName("cloneprivate_holding")
	
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag != "privatefight"):
		return
	processTime(5 * 60)
	if(_result[0] != "win"):
		setState("lost")
		return
	
	if(kind == "boss"):
		setState("bosswon")
		addExperienceToPlayer(150)
		return
	
	setState("won")
	addExperienceToPlayer(40)
	var cleared = getModuleFlag("CloningModule", "clearedGuards", {}).duplicate()
	cleared[roomID] = true
	setModuleFlag("CloningModule", "clearedGuards", cleared)

func saveData():
	var data = .saveData()
	data["roomID"] = roomID
	data["kind"] = kind
	data["npcID"] = npcID
	return data

func loadData(data):
	.loadData(data)
	roomID = SAVE.loadVar(data, "roomID", "")
	kind = SAVE.loadVar(data, "kind", "guard")
	npcID = SAVE.loadVar(data, "npcID", "")
