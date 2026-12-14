extends SceneBase

const CyberMod = preload("res://Modules/CyberneticsModule/Module.gd")

func _init():
	sceneID = "CyberShaftWorkScene"

func _run():
	if(state == ""):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("Ellis hands you a pair of work gloves and points at a pile of steel beams he has somehow smuggled down here.")
		
		saynn("[say=cyberengineer]Those go up. I'll weld.[/say]")
		
		addButton("Work", "Spend a few hours working on the shaft", "work")
	
	if(state == "worked"):
		var shaft = getModuleFlag("CyberneticsModule", "shaftProgress", 0)
		if(shaft <= 1):
			saynn("You spend hours hauling beams and holding them in place while Ellis welds. Sparks rain down on you. By the end, the bottom of the shaft has a proper frame.")
		else:
			saynn("You climb higher today, clipped to a safety line that you hope Ellis tested. The frame now reaches halfway up the old cargo shaft.")
		
		saynn("[say=cyberengineer]Good work. Tomorrow, if you're free.[/say]")
		
		addButton("Continue", "That was hard work", "endthescene")
	
	if(state == "done"):
		saynn("You bolt the last beam in place at the top of the shaft, right behind a wall panel on the mining level. Ellis finishes wiring a freight elevator car that he says 'fell off an inventory list'.")
		
		saynn("He rides it down with you, the car rattling but holding. At the bottom, the doors open straight into the lab.")
		
		saynn("[say=cyberengineer]It's tied into the main elevator now. The lab shows up as a maintenance stop. Only on panels that have your inmate access, and mine.[/say]")
		
		saynn("He hesitates, then holds out his hand. You shake it. His grip is weak and a little sweaty.")
		
		saynn("[say=cyberengineer]Thank you. Really. And now there's a proper power line down here too.[/say]")
		
		saynn("As if on cue, the workshop behind you comes alive. Fabricator screens flicker on, robotic arms twitch and reset, and somewhere in the next room the implant machine starts to hum.")
		
		saynn("[say=cyberengineer]If you bring me materials, scrap, circuit boards, power cells, anything that looks useful, I think we can build what they were building. And that chair can put it in you. If you want.[/say]")
		
		addButton("Continue", "Nice", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "work"):
		processTime(3 * 60 * 60)
		GM.pc.addStamina(-40)
		setModuleFlag("CyberneticsModule", "lastShaftWorkDay", GM.main.getDays())
		var shaft = getModuleFlag("CyberneticsModule", "shaftProgress", 0)
		if(shaft == null):
			shaft = 0
		shaft += 1
		setModuleFlag("CyberneticsModule", "shaftProgress", shaft)
		addExperienceToPlayer(15)
		if(shaft >= CyberMod.SHAFT_NEEDED):
			setModuleFlag("CyberneticsModule", "questStage", 5)
			addExperienceToPlayer(50)
			addMessage("The hidden lab is now a stop on the main elevator")
			setState("done")
			return
		setState("worked")
		return
	
	setState(_action)
