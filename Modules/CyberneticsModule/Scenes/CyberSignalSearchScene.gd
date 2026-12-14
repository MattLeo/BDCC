extends SceneBase

const CyberMod = preload("res://Modules/CyberneticsModule/Module.gd")

func _init():
	sceneID = "CyberSignalSearchScene"

func _run():
	if(state == ""):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("Ellis hands you a headlamp without a word and leads you away from the busy shafts, into the older side tunnels that nobody bothers to mine anymore.")
		
		saynn("You crawl ahead into the tight spots while he follows with the scanner, calling out numbers and asking you to tap on the walls.")
		
		addButton("Search", "Spend a few hours searching", "search")
	
	if(state == "searched"):
		var lines = [
			"Most of the tunnels are dead ends. At one point you squeeze through a gap so tight you lose a few buttons, only for Ellis to shake his head. Wrong direction.",
			"You spend ages tapping on walls while Ellis mutters numbers to himself. When you crawl back out, he's drawn a map on the tunnel wall in chalk, with a circle that's a bit smaller than yesterday's.",
			"A section of the tunnel collapses behind you and you have to dig your way back. Ellis didn't even look up from the scanner. He does say 'good job' afterwards though, which might be the nicest thing he's said so far.",
		]
		var progress = getModuleFlag("CyberneticsModule", "signalProgress", 0)
		saynn(lines[int(progress) % lines.size()])
		
		saynn("[say=cyberengineer]Closer. Same time tomorrow?[/say]")
		
		addButton("Continue", "That was tiring", "endthescene")
	
	if(state == "found"):
		saynn("You're deep in an abandoned side tunnel when the scanner in Ellis's hands starts beeping steadily instead of just blipping.")
		
		saynn("[say=cyberengineer]Stop. Stay there. Don't move.[/say]")
		
		saynn("He crawls up next to you, presses the scanner against the rock right where your hand is, and stares at the screen. For the first time since you met him, he smiles.")
		
		saynn("[say=cyberengineer]There. It's right there. Behind this wall. A few meters of rock, maybe less.[/say]")
		
		saynn("[say=pc]So we dig?[/say]")
		
		saynn("[say=cyberengineer]We dig. Not now, you're exhausted. Meet me back at the mineshafts when you're ready. I'll bring the good pickaxes.[/say]")
		
		addButton("Continue", "That was tiring", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "search"):
		processTime(3 * 60 * 60)
		GM.pc.addStamina(-30)
		setModuleFlag("CyberneticsModule", "lastSearchDay", GM.main.getDays())
		var progress = getModuleFlag("CyberneticsModule", "signalProgress", 0)
		if(progress == null):
			progress = 0
		progress = int(min(CyberMod.SIGNAL_NEEDED, progress + CyberMod.SIGNAL_PER_SEARCH))
		setModuleFlag("CyberneticsModule", "signalProgress", progress)
		addExperienceToPlayer(10)
		if(progress >= CyberMod.SIGNAL_NEEDED):
			setModuleFlag("CyberneticsModule", "questStage", 3)
			setState("found")
			return
		setState("searched")
		return
	
	setState(_action)
