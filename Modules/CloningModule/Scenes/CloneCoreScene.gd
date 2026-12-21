extends SceneBase

# The damaged core at the bottom of the shaft: finding it, then repairing it.
# Args: ["find"] or ["repair"]

func _init():
	sceneID = "CloneCoreScene"

func _initScene(_args = []):
	state = _args[0]

func _run():
	if(state == "find"):
		playAnimation(StageScene.Solo, "stand")
		saynn("The tunnel simply stops being a tunnel. You step out of rough, sweating rock and into a perfectly round chamber with walls you've seen before. Pale. Seamless. The same as in the lab you dug out with Ellis.")
		
		saynn("In the middle of the room, a ring of pale metal as wide as you are tall hangs in the air. It should be spinning, you think. Instead it twitches, and each twitch sends a wave of violet light through the walls and through you. There's an ugly gouge on one side of it, and three empty sockets where something has been knocked loose.")
		
		saynn("The excavator. They ran an excavator into it.")
		
		if(GM.pc.getInventory().getXOfTotal("CloneCoreCoupling") > 0):
			saynn("The power couplings you found on your way down start to hum in your pocket. They seem to know where they belong.")
		else:
			saynn("Whatever fell out of those sockets must have been carried off by the ferals. It could be anywhere between here and the blast door.")
		
		saynn("At the far side of the chamber there's a tall door, sealed tight. An eye inside a gear is engraved on it.")
		
		addButton("Continue", "You need all three missing pieces", "endthescene")
	
	if(state == "repair"):
		playAnimation(StageScene.Solo, "kneel")
		saynn("You kneel next to the ring and push the first coupling into its socket. It clicks into place on its own, like it's been waiting. So does the second one.")
		
		saynn("As your fingers push in the third, the ring grabs hold of it. And, for a moment, of you.")
		
		saynn("You see a sky with two suns. You see a tall shape standing at a desk, writing the same line again and again. You feel how badly it doesn't want to be alone.")
		
		addButton("Hold on", "Don't let go of the coupling", "repaired")
	
	if(state == "repaired"):
		playAnimation(StageScene.Solo, "stand")
		saynn("Then the ring begins to turn. Slowly at first, and then smoothly, without any sound at all. The violet light drains out of the walls and is replaced by a soft white.")
		
		saynn("The heat leaves you so quickly that you shiver. Somewhere up the shaft, a howl breaks off in the middle and turns into someone confused asking where their pants are.")
		
		saynn("On the other side of the chamber, the tall door slides open.")
		
		addButton("The door", "See what's behind it", "door")
	
	if(state == "door"):
		saynn("You only get as far as the threshold. Beyond it, you can make out a round hall, dead vines hanging from the walls, and a single glass vat, big enough for a person, glowing faintly in the dark.")
		
		saynn("[say=pc]..Another lab.[/say]")
		
		saynn("[sayOther]Target confirms visual on the site.[/sayOther]")
		
		saynn("The voice is right behind you. It isn't talking to you.")
		
		addButton("Turn around", "Who's there?", "ambush")
	
	if(state == "ambush"):
		addCharacter("cloneoperative")
		playAnimation(StageScene.Duo, "stand", {npc="cloneoperative"})
		saynn("Four of them, in unmarked black armor and masks, already spread out in a half circle. They must have been following you since the blast door, letting you clear the way. The one in front is a wolf the size of a vending machine.")
		
		saynn("[say=cloneoperative]Radiation is down to zero. Good work.[/say]")
		
		saynn("[say=pc]You're the help Harrow promised?[/say]")
		
		saynn("[say=cloneoperative]Yes.[/say]")
		
		saynn("There's a soft hiss of air. You look down at the dart in your chest. By the time you look up again, there are eight of them.")
		
		addButton("Fall", "The floor is coming up fast", "knockout")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		setModuleFlag("CloningModule", "questStage", 4)
		endScene()
		return
	
	if(_action == "repaired"):
		GM.pc.getInventory().removeXOfOrDestroy("CloneCoreCoupling", 3)
		setModuleFlag("CloningModule", "exposure", 0)
		addExperienceToPlayer(100)
		processTime(10 * 60)
	
	if(_action == "knockout"):
		endScene()
		runScene("CloneBetrayalScene")
		return
	
	setState(_action)
