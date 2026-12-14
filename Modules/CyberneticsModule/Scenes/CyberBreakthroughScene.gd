extends SceneBase

func _init():
	sceneID = "CyberBreakthroughScene"

func _run():
	if(state == ""):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("Ellis is waiting at the mouth of the old side tunnel with two pickaxes, a crowbar and a portable floodlight. He hands you a pickaxe without a word and leads the way.")
		
		saynn("At the end of the tunnel, his chalk circle is still on the wall. He taps it twice.")
		
		saynn("[say=cyberengineer]Here.[/say]")
		
		addButton("Dig", "Start swinging", "dig")
	
	if(state == "dig"):
		saynn("You dig. And dig. The rock is harder here, black and glassy, and every swing jars your arms. Ellis digs too, badly, but he doesn't complain.")
		
		saynn("After what feels like hours, your pickaxe hits something that isn't rock. It rings like a bell.")
		
		saynn("You both freeze. Then you're scraping away the last of the stone with your hands, revealing a smooth, pale panel. Ellis jams the crowbar into a seam and the two of you pull until something gives with a hiss of stale air.")
		
		saynn("Behind it, there's a corridor. Lights flicker on, one by one.")
		
		addButton("Go in", "See what's inside", "enter")
	
	if(state == "enter"):
		aimCameraAndSetLocName("cyberlab_hall")
		saynn("You squeeze through the gap into a long white corridor. Everything is covered in dust, but it's clearly built, not dug. The panels are seamless and the lights are a cold, unfamiliar color.")
		
		saynn("[say=cyberengineer]This isn't ours. AlphaTech didn't build this. Nobody's been here since before the prison existed.[/say]")
		
		saynn("You explore together. One room is full of fabrication benches and racks of artificial limbs, frozen robotic arms hanging over them. Another holds a single reclined chair under a ring of surgical arms. A third is full of dead terminals and printouts in a language neither of you can read. On the wall there's a faded logo, an eye inside a gear.")
		
		saynn("Ellis stops in the middle of the workshop and turns slowly in a circle. He's breathing fast.")
		
		saynn("[say=cyberengineer]Cybernetics. Implants. This is.. decades ahead of anything on this station.[/say]")
		
		addButton("Report it?", "Ask if he's going to tell AlphaTech", "report")
	
	if(state == "report"):
		aimCameraAndSetLocName("cyberlab_workshop")
		saynn("[say=pc]So are you going to report this?[/say]")
		
		saynn("Ellis is quiet for a long time.")
		
		saynn("[say=cyberengineer]If I report it, they'll seal it, strip it and ship it off to some corporate lab. I'll never see it again. Neither will you.[/say]")
		
		saynn("[say=cyberengineer]I logged a signal. I didn't log a lab.[/say]")
		
		saynn("He looks back towards the crawlway you came through. A little gravel trickles down from the ceiling.")
		
		saynn("[say=cyberengineer]That hole won't hold. We need a real way in. There's an old cargo shaft that runs right past here. If we cut through and put in a proper frame, I can tie it into the main elevator and file it as a maintenance stop. Nobody reads maintenance logs.[/say]")
		
		saynn("[say=cyberengineer]I'll need help. Heavy lifting. You.. seem good at that.[/say]")
		
		saynn("[say=pc]Was that a compliment?[/say]")
		
		saynn("[say=cyberengineer]It was an observation.[/say]")
		
		addButton("Continue", "Time to get to work", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "dig"):
		processTime(2 * 60 * 60)
		GM.pc.addStamina(-30)
	
	if(_action == "enter"):
		setModuleFlag("CyberneticsModule", "questStage", 4)
		GM.pc.setLocation("cyberlab_hall")
		addExperienceToPlayer(50)
	
	if(_action == "report"):
		GM.pc.setLocation("cyberlab_workshop")
	
	setState(_action)
