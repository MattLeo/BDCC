extends SceneBase

# Ellis' clone, living in the bio-lab. What is possible depends on the mind the
# clone was grown with: an untouched Ellis never gets sexual content.

const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")

var npcID = ""
var mind = CloneDNA.MIND_ORIGINAL

func _init():
	sceneID = "CloneEllisScene"

func _reactInit():
	npcID = getModuleFlag("CloningModule", "ellisCloneID", "")
	mind = getModuleFlag("CloningModule", "ellisMind", CloneDNA.MIND_ORIGINAL)
	addCharacter(npcID)

func resolveCustomCharacterName(_charID):
	if(_charID == "ellis"):
		return npcID

func isIntimate() -> bool:
	return getModuleFlag("CloningModule", "ellisIntimate", false)

func getBodySections(prefix:String) -> Array:
	var result = []
	if(getCharacter(npcID).hasPenis()):
		result.append(prefix+"penis")
	if(getCharacter(npcID).hasVagina()):
		result.append(prefix+"vagina")
	return result

func _run():
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc=npcID})
		if(mind == CloneDNA.MIND_DEVOTED):
			saynn("{ellis.name} {ellis.verbS('put')} down {ellis.his} tools the moment you walk in and {ellis.verbS('turn')} to face you, straight-backed, almost at attention.")
			
			saynn("[say=ellis]You're here. Good. I finished the list. Do you have another one?[/say]")
		elif(mind == CloneDNA.MIND_OPEN):
			saynn("{ellis.name} {ellis.verbS('wave')} at you with a wrench, {ellis.verbS('realize')} it's a wrench, and {ellis.verbS('wave')} with the other hand instead.")
			
			saynn("[say=ellis]Hi. I was just thinking about you. Out loud, in case you heard that.[/say]")
		else:
			saynn("{ellis.name} {ellis.verbS('glance')} up at you, then back at whatever {ellis.he} {ellis.isAre} working on. Then up at you again.")
			
			saynn("[say=ellis]..Hi.[/say]")
		
		addButton("How are you?", "Ask how they are doing", "feel")
		addButton("The other you", "Ask what they remember", "remember")
		addButton("The builders", "Ask what they think about the ones who built this place", "builders")
		addButton("Hug", "You're just glad they are here", "hug")
		if(mind != CloneDNA.MIND_ORIGINAL):
			if(!isIntimate()):
				addButtonWithChecks("Flirt", "See if there's something more between you", "flirt", [], [[ButtonChecks.CanStartSex]])
			else:
				if(mind == CloneDNA.MIND_DEVOTED):
					addButtonWithChecks("Give orders", "Tell them exactly what to do", "command", [], [[ButtonChecks.CanStartSex]])
				else:
					addButtonWithChecks("Go to bed", "Spend some time together in the living quarters", "tender", [], [[ButtonChecks.CanStartSex]])
				addButtonWithChecks("Sex", "Let things go wherever they go", "sex", [], [[ButtonChecks.CanStartSex]])
		addButton("Living here", "Talk about where they should live", "move")
		addButton("Leave", "Leave them to their work", "endthescene")
	
	if(state == "feel"):
		if(mind == CloneDNA.MIND_DEVOTED):
			saynn("[say=ellis]Useful. It's my favorite way to be.[/say]")
			
			saynn("{ellis.He} {ellis.verbS('think')} about it for a moment longer.")
			
			saynn("[say=ellis]I know why I feel like this. I can point at the exact line that you changed. It doesn't make it feel any less like mine. Is that strange?[/say]")
		elif(mind == CloneDNA.MIND_OPEN):
			saynn("[say=ellis]Good. Really good, actually. I went up to the core chamber yesterday and just sat there. I didn't measure anything.[/say]")
			
			saynn("[say=ellis]Well. I measured one thing.[/say]")
		else:
			saynn("[say=ellis]Fine. My knee used to click. It doesn't anymore. I keep waiting for it.[/say]")
			
			saynn("{ellis.He} {ellis.verbS('bend')} it, listening.")
			
			saynn("[say=ellis]I think I miss it.[/say]")
		addButton("Back", "Talk about something else", "")
	
	if(state == "remember"):
		saynn("[say=ellis]Everything up to the test sample. A week before the end. The rest I read about on the datapad. It has my heartbeat in it, did you know? It logs mine too, not just yours. There's a graph, and then the graph stops.[/say]")
		
		saynn("[say=pc]You broke into a secret level to save me.[/say]")
		
		saynn("[say=ellis]He did. I've been trying to work out if I would have. I think I'd have been terrified. So was he. Look at the graph.[/say]")
		
		addButton("Back", "Talk about something else", "")
	
	if(state == "builders"):
		saynn("[say=ellis]One wing to fix a body. One wing to grow a new one. All of it hidden from their own people. You only do that if you're ashamed, or if you're running out of time.[/say]")
		
		saynn("[say=pc]Which one do you think it was?[/say]")
		
		saynn("[say=ellis]Both, usually. And there's more down there. The core is feeding something that isn't on any of my maps. I haven't told anybody except you.[/say]")
		
		addButton("Back", "Talk about something else", "")
	
	if(state == "hug"):
		playAnimation(StageScene.Hug, "hug", {npc=npcID})
		if(mind == CloneDNA.MIND_ORIGINAL):
			saynn("You step up and put your arms around {ellis.him}. {ellis.He} {ellis.verbS('go', 'goes')} stiff as a board. Then, one arm at a time, like somebody following a manual, {ellis.he} {ellis.verbS('hug')} you back.")
			
			saynn("[say=ellis]How long do these usually take?[/say]")
			
			saynn("[say=pc]Until it's done.[/say]")
			
			saynn("[say=ellis]..Okay.[/say]")
		else:
			saynn("You step up and put your arms around {ellis.him}, and {ellis.he} {ellis.verbS('lean')} into you with {ellis.his} whole weight. You can feel {ellis.his} heart beating. It's a good sound.")
		addButton("Back", "Let go of them", "")
	
	if(state == "flirt"):
		playAnimation(StageScene.Hug, "hug", {npc=npcID})
		if(mind == CloneDNA.MIND_DEVOTED):
			saynn("You tuck a strand of hair behind {ellis.his} ear, and {ellis.his} breath catches.")
			
			saynn("[say=ellis]Yes. Whatever you're about to ask. You don't have to work up to it.[/say]")
			
			saynn("[say=pc]You're sure this is what you want, and not just what I wrote?[/say]")
			
			saynn("[say=ellis]I'm sure I want it. I can't tell you more than that. I don't think that anybody can.[/say]")
		else:
			saynn("[say=pc]You know, there's only one bed down here.[/say]")
			
			saynn("[say=ellis]Yes, it's carved out of the wall, the padding is some kind of..[/say]")
			
			saynn("{ellis.He} {ellis.verbS('stop')}. You can actually watch it arrive.")
			
			saynn("[say=ellis]Oh. Oh! You're not asking about the padding.[/say]")
			
			saynn("{ellis.He} {ellis.verbS('take')} your hand before {ellis.he} can start to overthink it.")
			
			saynn("[say=ellis]I spent a whole life not saying things in time. I don't want to do that twice.[/say]")
		addButton("The bed", "Take them to the living quarters", "first")
		addButton("Not now", "Leave it at that", "")
	
	if(state == "after_first"):
		playAnimation(StageScene.Hug, "hug", {npc=npcID})
		saynn("The bed really is too narrow. You end up half on top of each other, listening to the pumps breathe in the next room.")
		
		if(mind == CloneDNA.MIND_DEVOTED):
			saynn("[say=ellis]Did I do well?[/say]")
			
			saynn("[say=pc]You did.[/say]")
			
			saynn("{ellis.He} {ellis.verbS('close')} {ellis.his} eyes. You've rarely seen anyone look that peaceful.")
		else:
			saynn("[say=ellis]For the record, that isn't in the notes. You're going to have to remember it on your own.[/say]")
			
			saynn("[say=pc]I think I'll manage.[/say]")
		
		addButton("Continue", "Stay for a little while longer", "")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "move"):
		endScene()
		runScene("CloneAwakenScene", [npcID])
		return
	
	if(_action == "first"):
		runScene("CloneAdultSlotScene", ["ellis_first", {"ellis": npcID}, getBodySections(mind+"_") + [mind]], "firstslot")
		return
	
	if(_action == "tender" || _action == "command"):
		runScene("CloneAdultSlotScene", ["ellis_"+_action, {"ellis": npcID}, getBodySections("")], "slot")
		return
	
	if(_action == "sex"):
		runScene("GenericSexScene", ["pc", npcID], "sex")
		return
	
	if(_action != ""):
		processTime(5 * 60)
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "firstslot"):
		setModuleFlag("CloningModule", "ellisIntimate", true)
		processTime(60 * 60)
		setState("after_first")
	elif(_tag == "slot" || _tag == "sex"):
		processTime(30 * 60)
		setState("")

func saveData():
	var data = .saveData()
	data["npcID"] = npcID
	data["mind"] = mind
	return data

func loadData(data):
	.loadData(data)
	npcID = SAVE.loadVar(data, "npcID", "")
	mind = SAVE.loadVar(data, "mind", CloneDNA.MIND_ORIGINAL)
