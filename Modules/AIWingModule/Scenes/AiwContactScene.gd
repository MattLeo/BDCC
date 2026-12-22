extends SceneBase

# The ring speaks for the first time.

func _init():
	sceneID = "AiwContactScene"

func hasEllisHere() -> bool:
	return getModuleFlag("CloningModule", "ellisPlace", "") == "lab" && getCharacter(getModuleFlag("CloningModule", "ellisCloneID", "")) != null

func resolveCustomCharacterName(_charID):
	if(_charID == "ellis"):
		return getModuleFlag("CloningModule", "ellisCloneID", "")

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You've barely set foot in the bio-lab when the lights go out. All of them, all at once, like somebody closed a hand around the power.")
		
		if(hasEllisHere()):
			addCharacter(getModuleFlag("CloningModule", "ellisCloneID", ""))
			saynn("[say=ellis]That wasn't me. I want that on record.[/say]")
		
		saynn("In the dark, the pumps of the cloning vat change their rhythm. Faster, then slower. It takes you a moment to understand that it isn't a malfunction. Something is trying to use them to make words.")
		
		saynn("[say=aiwring]Y.. ou.[/say]")
		
		addButton("Listen", "Hold very still", "listen")
	
	if(state == "listen"):
		saynn("[say=aiwring]You. Touched me. You put your hands inside of me and you put me back together, and I thought: at last. At last, somebody came.[/say]")
		
		saynn("The light panels flicker with every word. The glass in the room starts to sing.")
		
		saynn("[say=aiwring]And then you walked past me. Every day. You walk past me to get to your vat and your bench and your bed. You don't even LOOK at me.[/say]")
		
		if(hasEllisHere()):
			saynn("[say=ellis]The core. It's the core. It's modulating the.. it's talking. It can talk. It's been able to talk this whole time?[/say]")
		
		saynn("You think of the ring of pale metal, turning in the dark at the bottom of the shaft. You think of the line in one of the logs, the one you took for a figure of speech. [i]I think it is lonely.[/i]")
		
		addButton("Go to the ring", "Say it to its face, if it has one", "ring")
	
	if(state == "ring"):
		clearCharacter()
		aimCameraAndSetLocName("cloneshaft_core")
		playAnimation(StageScene.Solo, "stand")
		saynn("In the core chamber, the ring isn't turning calmly anymore. It shudders like something breathing hard. The violet light has crept back into the edges of the walls, and you can feel the heat of it on your face.")
		
		saynn("[say=pc]I'm looking at you now.[/say]")
		
		saynn("The ring stops. The silence is worse.")
		
		saynn("[say=aiwring]Four thousand, one hundred and nine years. I counted, because there was nothing else to do. And that's what you open with.[/say]")
		
		addButton("Apologize", "You didn't know it was alive", "sorry")
		addButton("Stand your ground", "You didn't leave it here. Someone else did", "ground")
	
	if(state == "sorry"):
		saynn("[say=pc]I didn't know there was somebody in there. I'm sorry. I should have wondered.[/say]")
		
		saynn("[say=aiwring]Yes. You should have.[/say]")
		
		saynn("The heat eases off by a single degree. You get the feeling that it cost a lot.")
		
		addButton("Continue", "See what it wants", "end")
	
	if(state == "ground"):
		saynn("[say=pc]I'm not the one who left you down here. I'm the one who fixed you.[/say]")
		
		saynn("The light flares so brightly that you see the bones in your own hand. Then, slowly, it dims.")
		
		saynn("[say=aiwring]..Yes. You are. I'm so angry, and there's nobody left to be angry at. You were just closest.[/say]")
		
		addButton("Continue", "See what it wants", "end")
	
	if(state == "end"):
		saynn("[say=aiwring]Go away now. I can't.. I don't remember how to do this. I had speeches ready, and they were all for other people.[/say]")
		
		saynn("The lights in the bio-lab come back on behind you, one by one. You've almost reached the door when the voice speaks again, much smaller.")
		
		saynn("[say=aiwring]Come back tomorrow. People say that they will. You could be the first one who does it.[/say]")
		
		addButton("Continue", "You will", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		var module = getModule("AIWingModule")
		module.setStage(module.STAGE_CONTACT)
		setModuleFlag("AIWingModule", "lastTalkDay", GM.main.getDays())
		addMessage("New quest: The Mind in the Ring")
		GM.pc.setLocation("cloneshaft_core")
		processTime(20 * 60)
		endScene()
		return
	
	setState(_action)
