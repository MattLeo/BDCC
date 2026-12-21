extends SceneBase

# The operating table on the private level: Harrow's goodbye, the nurse,
# Ellis' rescue and death. Ends with the player free on the private level.

const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")

func _init():
	sceneID = "CloneBetrayalScene"

func _reactInit():
	startNewDay()
	GM.pc.setLocation("cloneprivate_ops")
	GM.pc.addPain(-GM.pc.getPain())
	GM.pc.addLust(-GM.pc.getLust())

func _run():
	if(state == ""):
		aimCameraAndSetLocName("cloneprivate_ops")
		playAnimation(StageScene.Sleeping, "sleep")
		saynn("Light. Too much of it. You try to cover your eyes and your arm doesn't move.")
		
		saynn("You're lying on a steel table. There are straps on your wrists, your ankles, your chest and your forehead. The ceiling is spotless. Nothing in your part of the prison is this clean.")
		
		saynn("[say=cloneexecutive]Ah. Good morning.[/say]")
		
		addButton("Harrow", "You know that voice", "exec")
	
	if(state == "exec"):
		addCharacter("cloneexecutive")
		saynn("Harrow steps into the light and looks down at you with what might even be real warmth.")
		
		saynn("[say=cloneexecutive]I wanted to thank you in person. The readings are at zero. Forty-one people will get to go back to their lives because of you. They won't know it, of course, but I do.[/say]")
		
		saynn("[say=pc]Then get me off this table.[/say]")
		
		saynn("[say=cloneexecutive]I'm afraid you saw the door open.[/say]")
		
		addButton("The lab", "Ask what it is", "lab")
		addButton("The deal", "He made you a promise", "lab")
	
	if(state == "lab"):
		saynn("[say=cloneexecutive]Did you ever ask yourself why anyone would build a prison inside of an asteroid? The fuel costs alone. The shareholders ask me every year, and every year I show them a very boring chart.[/say]")
		
		saynn("He straightens one of your straps, the way you'd straighten somebody's tie.")
		
		saynn("[say=cloneexecutive]There was a rumor. Somebody lived here, long before us. Somebody who could do things we can't. But you can't bring ten thousand workers to the edge of nowhere and tell them to dig without anybody asking questions. Unless they are prisoners. Nobody asks what prisoners dig for.[/say]")
		
		saynn("[say=pc]All of this. The whole prison..[/say]")
		
		saynn("[say=cloneexecutive]Is a shovel. A very profitable shovel. And you have just struck gold with it.[/say]")
		
		addButton("Let me go", "You won't tell anyone", "sacrifice")
		addButton("Fuck you", "Tell him what you think of him", "sacrifice")
	
	if(state == "sacrifice"):
		saynn("[say=cloneexecutive]I believe you mean that. I also believe that you talk in your sleep, or will get drunk one day, or fall in love. So there has been a terrible accident. A cave-in, brave inmate, severe brain damage. The station will be very moved. Someone will feed you, and you'll be perfectly happy, as far as anybody can tell.[/say]")
		
		saynn("He pats your shoulder.")
		
		saynn("[say=cloneexecutive]Your sacrifice won't be in vain. I promise you that, and this one I'm going to keep.[/say]")
		
		saynn("His footsteps cross the room without any hurry. A door opens and closes. You're left alone with the light.")
		
		addButton("Struggle", "Test the straps", "nurse")
	
	if(state == "nurse"):
		removeCharacter("cloneexecutive")
		addCharacter("clonenurse")
		saynn("You pull until your wrists burn. The straps don't even creak.")
		
		saynn("The door opens again. A grey feline in a nurse's uniform wheels in a tray covered with a cloth, puts on a fresh pair of gloves and checks your name against a form. When she takes the cloth off, you see a small steel hammer, and next to it, something long and thin.")
		
		saynn("[say=clonenurse]Any allergies?[/say]")
		
		addButton("Plead", "Beg her not to do this", "plead")
		addButton("Intimidate", "Tell her what you'll do to her", "threaten")
	
	if(state == "plead"):
		saynn("[say=pc]Please. Please don't do this. You don't have to. I haven't done anything, he just doesn't want me to talk. I won't talk. Please.[/say]")
		
		saynn("She writes something down on the form.")
		
		saynn("[say=clonenurse]No allergies.[/say]")
		
		addButton("Continue", "She's not listening", "procedure")
	
	if(state == "threaten"):
		saynn("[say=pc]The second I get off this table I'm going to find you. You'll hear me coming for days. There isn't a room on this station you'll be able to sleep in.[/say]")
		
		saynn("She adjusts the lamp above your face until it stops throwing a shadow.")
		
		saynn("[say=clonenurse]They all say something like that. You should know that none of you have ever remembered it afterwards.[/say]")
		
		addButton("Continue", "She's not listening", "procedure")
	
	if(state == "procedure"):
		saynn("She tightens the strap on your forehead by one more notch. A cold gloved thumb lifts your eyelid.")
		
		saynn("[say=clonenurse]Look up, please.[/say]")
		
		saynn("The tip of the instrument fills your vision, and then it's too close to be anything but a blur. You can hear her reach for the hammer.")
		
		saynn("The door slams open.")
		
		addButton("!!!", "Who is it?!", "ellis")
	
	if(state == "ellis"):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "shove", {pc="cyberengineer", npc="clonenurse", npcAction="hurt"})
		saynn("[say=cyberengineer]Get away from {pc.himHer}![/say]")
		
		saynn("You've never heard Ellis shout before. By the sound of it, neither has he. He crosses the room at a dead run and crashes into the nurse with his whole body. The tray goes flying. Steel rains down on the tiles.")
		
		saynn("You can't turn your head. You see it in pieces, at the edge of the light. His yellow sleeve. Her claws. The two of them hitting the cabinet, the wall, the floor. A short, wet sound that you don't want to understand.")
		
		saynn("Then one last dull thud, and it's quiet.")
		
		addButton("Ellis?", "Call out to him", "freed")
	
	if(state == "freed"):
		removeCharacter("clonenurse")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer", npcAction="hurt"})
		saynn("[say=pc]Ellis? Ellis![/say]")
		
		saynn("[say=cyberengineer]..Here. I'm here. Hold still.[/say]")
		
		saynn("His hands find the buckles. They're shaking, and they slip, and it takes you a moment to see why everything he touches is turning red. The strap on your forehead comes loose. Then the one on your chest. One wrist.")
		
		saynn("[say=cyberengineer]You can do the rest. I think I need to sit down.[/say]")
		
		saynn("He doesn't sit. He drops. You rip off the last of the straps and catch him just before his head hits the tiles. The long thin instrument is still in his side, almost all the way in.")
		
		addButton("Stay with me", "Hold him", "datapad")
	
	if(state == "datapad"):
		playAnimation(StageScene.Duo, "kneel", {npc="cyberengineer", npcAction="defeat"})
		saynn("[say=pc]Don't move. There are bandages in here somewhere, I'll..[/say]")
		
		saynn("[say=cyberengineer]No. Listen. I've done the math. Please listen, I practiced this in the elevator.[/say]")
		
		saynn("He pushes his datapad into your hands. The screen is cracked and smeared, but it's on.")
		
		saynn("[say=cyberengineer]Your scanner clip. The one I gave you. You never turned it off. I saw where you went, and then I saw you stop. So I followed the signal, and I found their files. That lab you opened.. it's not for machines. It's for growing people. My notes are all in there. How to restore it. How to use it.[/say]")
		
		saynn("[say=cyberengineer]It also recorded Harrow. All of it, through the door. He can't touch you, as long as he knows that you have it.[/say]")
		
		addButton("Why?", "Why did he come here?", "goodbye")
	
	if(state == "goodbye"):
		saynn("[say=pc]Why did you come alone, you idiot?[/say]")
		
		saynn("[say=cyberengineer]Didn't know who to ask. You're the only one I.. talk to.[/say]")
		
		saynn("He looks at you. Not at the scanner, not at the wall. At you, for longer than he ever has.")
		
		saynn("[say=cyberengineer]There's a profile saved in there. Mine. I needed a test sample and I was the only one around. So. It isn't very likely to work.[/say]")
		
		saynn("[say=pc]But it could.[/say]")
		
		saynn("[say=cyberengineer]It could. That's.. not a bad number to go out on..[/say]")
		
		saynn("He breathes out. You wait for him to breathe in again. You wait for quite a while.")
		
		addButton("Get up", "He didn't do this so you could get caught here", "ending")
	
	if(state == "ending"):
		removeCharacter("cyberengineer")
		playAnimation(StageScene.Solo, "stand")
		saynn("You fold a sheet, put it under his head and close his eyes. The nurse is lying in the corner, out cold, still breathing. You take her keycard.")
		
		saynn("Your things are in a plastic bag by the door, already labelled 'Incinerate'. You get dressed, slide the datapad under your clothes and listen at the door. Somewhere down the corridor, two guards are laughing about something.")
		
		saynn("They won't be laughing for long.")
		
		addButton("Continue", "Find a way out", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "ending"):
		CloneDNA.addEllisProfile()
		setModuleFlag("CyberneticsModule", "ellisGone", true)
		setModuleFlag("CloningModule", "questStage", 5)
		GM.pc.addStamina(GM.pc.getMaxStamina())
		addMessage("You received Ellis' datapad")
	
	processTime(2 * 60)
	setState(_action)
