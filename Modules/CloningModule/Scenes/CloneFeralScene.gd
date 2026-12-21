extends SceneBase

# A fight inside the sealed shaft. Args: [roomID, kind], kind is "inmate",
# "engineer" or "foreman".

var roomID = ""
var kind = "inmate"
var npcID = ""

func _init():
	sceneID = "CloneFeralScene"

func _initScene(_args = []):
	roomID = _args[0]
	kind = _args[1]

func _reactInit():
	if(kind == "foreman"):
		npcID = "cloneforeman"
	else:
		var generator = InmateGenerator.new()
		if(kind == "engineer"):
			generator = EngineerGenerator.new()
		npcID = generator.generate({NpcGen.Temporary: true}).getID()
		getCharacter(npcID).npcName = "Feral "+kind
	addCharacter(npcID)

func resolveCustomCharacterName(_charID):
	if(_charID == "npc"):
		return npcID

func _run():
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc=npcID})
		if(kind == "foreman"):
			saynn("The biggest canine you have ever seen is lounging on a throne of ore crates, wearing half of an engineer's uniform and a crown bent out of copper wire. The badge on his chest still says 'Shift Foreman'.")
			
			saynn("He sniffs the air. Then he grins with far too many teeth.")
			
			saynn("[say=npc]New one. Smells clean. Not for long.[/say]")
			
			saynn("He's blocking the only way down.")
		elif(kind == "engineer"):
			saynn("Somebody in a torn yellow uniform crawls out from under a cart, dragging a wrench behind {npc.himHer}. {npc.His} eyes catch the light like an animal's.")
			
			saynn("[say=npc]You're late for.. shift. Come here. Come HERE.[/say]")
		else:
			saynn("A shape drops from the wooden supports and lands on all fours in front of you. An inmate, panting, barely dressed, with violet light in {npc.his} eyes. {npc.He} {npc.verbS('lick')} {npc.his} lips.")
		
		addButton("Fight", "There's no talking to them", "fight")
		addButton("Give in", "Your head is swimming. Let them have you", "lost")
	
	if(state == "won"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID, npcAction="defeat"})
		if(kind == "foreman"):
			saynn("The Foreman crashes back into his throne and it comes apart under him. He tries to get up twice. Then he just sits there in the splinters, copper crown hanging off one ear.")
			
			saynn("[say=npc]..Tell them.. shift's over..[/say]")
			
			saynn("His eyes close. The way down is open.")
		else:
			saynn("{npc.He} {npc.verbS('slump')} against the rock, too weak to come at you again. {npc.He} still {npc.verbS('look')} at you like you're the best thing that ever walked into this shaft.")
		
		addButton("Move on", "Leave them here", "endthescene")
		if(kind != "foreman"):
			addButtonWithChecks("Use them", "The heat under your skin wants out, and they clearly want the same", "won_sex", [], [[ButtonChecks.CanStartSex]])
	
	if(state == "lost"):
		playAnimation(StageScene.Duo, "defeat", {npc=npcID})
		if(kind == "foreman"):
			saynn("Your legs fold. The Foreman catches you by the collar before you hit the ground, and lifts you up to his face like he's checking the weight of a rock.")
			
			saynn("[say=npc]Mine.[/say]")
		else:
			saynn("You end up on your back, with {npc.himHer} straddling you. {npc.His} skin is burning hot. So is yours. The violet light in {npc.his} eyes is all you can look at, and a part of you has stopped wanting to look away.")
		
		addButton("Continue", "See what happens next", "lost_slot")
	
	if(state == "after_lost"):
		playAnimation(StageScene.Sleeping, "sleep")
		saynn("At some point, you black out.")
		
		saynn("You come to on cold metal, right behind the blast door. Drag marks lead back into the dark. Maybe they lost interest in you, or maybe some small part of them still remembered where the exit was.")
		
		addButton("Continue", "Get up", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "fight"):
		runScene("FightScene", [npcID], "feralfight")
		return
	
	if(_action == "won_sex"):
		runScene("GenericSexScene", ["pc", npcID], "feralsex")
		return
	
	if(_action == "lost_slot"):
		var slotID = "foreman_defeat" if kind == "foreman" else "feral_defeat"
		runScene("CloneAdultSlotScene", [slotID, {"npc": npcID}], "lostslot")
		return
	
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "feralfight"):
		processTime(10 * 60)
		if(_result[0] == "win"):
			setState("won")
			addExperienceToPlayer(80 if kind == "foreman" else 30)
			markCleared()
		else:
			setState("lost")
	
	if(_tag == "feralsex"):
		endScene()
	
	if(_tag == "lostslot"):
		processTime(60 * 60)
		removeCharacter(npcID)
		GM.pc.addPain(-GM.pc.getPain())
		GM.pc.addStamina(30)
		GM.pc.setLocation("cloneshaft_gate")
		aimCameraAndSetLocName("cloneshaft_gate")
		setState("after_lost")

func markCleared():
	if(kind == "foreman"):
		setModuleFlag("CloningModule", "foremanBeaten", true)
		return
	var cleared = getModuleFlag("CloningModule", "clearedRooms", {}).duplicate()
	cleared[roomID] = GM.main.getDays()
	setModuleFlag("CloningModule", "clearedRooms", cleared)

func saveData():
	var data = .saveData()
	data["roomID"] = roomID
	data["kind"] = kind
	data["npcID"] = npcID
	return data

func loadData(data):
	.loadData(data)
	roomID = SAVE.loadVar(data, "roomID", "")
	kind = SAVE.loadVar(data, "kind", "inmate")
	npcID = SAVE.loadVar(data, "npcID", "")
