extends SceneBase

func _init():
	sceneID = "CyberEllisTalkScene"

func getStage() -> int:
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null):
		return 0
	return int(stage)

func _run():
	if(state == ""):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("Ellis glances up at you, then back at whatever he's working on.")
		
		saynn("[say=cyberengineer]..Hi.[/say]")
		
		addButton("About you", "Ask Ellis about himself", "about")
		if(getStage() <= 3):
			addButton("The signal", "Ask about the signal", "signal")
		else:
			addButton("The lab", "Ask about the lab", "lab")
		addButton("Leave", "Leave him to his work", "endthescene")
	
	if(state == "about"):
		if(!getModuleFlag("CyberneticsModule", "askedAboutEllis", false)):
			saynn("[say=pc]So what's your story? How'd you end up down here?[/say]")
			
			saynn("[say=cyberengineer]Applied for a research post. Got this one instead. AlphaTech said it was a 'lateral move'.[/say]")
			
			saynn("[say=pc]Do you like it?[/say]")
			
			saynn("He thinks about it for an uncomfortably long time.")
			
			saynn("[say=cyberengineer]Machines are honest. People here.. aren't. So I talk to machines.[/say]")
			
			saynn("[say=cyberengineer]You're.. fine. Mostly.[/say]")
		else:
			saynn("[say=pc]How are you doing?[/say]")
			
			saynn("[say=cyberengineer]Busy. Fine. Thanks for asking.[/say]")
			
			saynn("He seems to mean it, which is something.")
		
		addButton("Back", "Ask something else", "")
	
	if(state == "signal"):
		saynn("[say=pc]Any idea what's sending that signal?[/say]")
		
		saynn("[say=cyberengineer]Something with power. Old power, still running. That's either very good engineering or very bad news.[/say]")
		
		saynn("[say=cyberengineer]Keep the clip on when you mine. Every bit of data helps.[/say]")
		
		addButton("Back", "Ask something else", "")
	
	if(state == "lab"):
		saynn("[say=pc]Figured out anything about this place?[/say]")
		
		saynn("Ellis lights up a little, which for him means he looks at you for more than a second.")
		
		saynn("[say=cyberengineer]Whoever built it was working on cybernetics. Implants, limbs, nerve interfaces. The fabricators can still make parts if I can get them running. And that chair in the other room installs them.[/say]")
		
		saynn("[say=pc]Installs them in who?[/say]")
		
		saynn("[say=cyberengineer]..Whoever sits in it, I suppose.[/say]")
		
		addButton("Back", "Ask something else", "")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	# Leaving the "about" state marks the long version as seen
	if(state == "about"):
		setModuleFlag("CyberneticsModule", "askedAboutEllis", true)
	
	setState(_action)
