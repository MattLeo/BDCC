extends SceneBase

# Plays on the first visit after the meter is full. The android found the DNA of
# one of the builders. This is where the final part of the story will start from
# (flag "precursorRecord").

func _init():
	sceneID = "AiwRecordScene"

func _reactInit():
	addCharacter(getModule("AIWingModule").getAndroidID())

func resolveCustomCharacterName(_charID):
	if(_charID == "ai"):
		return getModule("AIWingModule").getAndroidID()

func isDom() -> bool:
	var module = getModule("AIWingModule")
	return module.getRoute() == module.ROUTE_DOM

func _run():
	var androidID = getModule("AIWingModule").getAndroidID()
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc=androidID})
		saynn("{ai.name} is waiting for you right behind the door. {ai.He} {ai.isAre} holding a crystal in both hands, very carefully, like it might wake up.")
		
		if(isDom()):
			saynn("[say=ai]I did something without asking you first. I looked for something. I think you'll forgive me when you see it.[/say]")
		else:
			saynn("[say=ai]You're here. Good. I found something, and I've been pacing. I've never paced before. It doesn't help at all.[/say]")
		
		addButton("What is it?", "Look at the crystal", "record")
	
	if(state == "record"):
		saynn("[say=ai]It was behind the voices, in a niche that isn't on any list. It isn't a voice. It's one of them. One of the builders. Her whole sequence, from the first line to the last, without a single gap.[/say]")
		
		saynn("You look at the crystal. Then you think of the vat in the bio-lab, and you don't have to ask why {ai.he} {ai.isAre} whispering.")
		
		saynn("[say=ai]We could bring one of them back. Not a copy of a voice. A person. She could tell us what happened at home, and why nobody answered. She could..[/say]")
		
		saynn("{ai.He} {ai.verbS('stop')}.")
		
		saynn("[say=ai]I could ask her why they said that I was asleep.[/say]")
		
		addButton("Can we change it?", "The vat lets you edit a profile", "edit")
	
	if(state == "edit"):
		saynn("[say=pc]The cloning chamber lets me change things. Could we do that here?[/say]")
		
		saynn("{ai.name} shakes {ai.his} head at once.")
		
		saynn("[say=ai]No. With everybody else, we know what each line does. With her, I recognize maybe one in ten. They rebuilt themselves so many times that it all leans on everything else. Change the color of her eyes, and her heart might not start. If we do this, then it's exactly as written, or not at all.[/say]")
		
		saynn("[say=pc]What did they look like?[/say]")
		
		saynn("For the first time in a while, {ai.he} {ai.verbS('look')} almost mischievous.")
		
		saynn("[say=ai]You've been walking on their floors for months, and you've never once wondered about the stairs. I'm not going to spoil it.[/say]")
		
		addButton("Continue", "This changes everything", "end")
	
	if(state == "end"):
		playAnimation(StageScene.Hug, "hug", {npc=androidID})
		saynn("[say=ai]It isn't ready yet. The vat was never meant to grow one of them, and I want to be sure. Give me some time to work it out.[/say]")
		
		if(isDom()):
			saynn("[say=pc]Take the time that you need. That's an order.[/say]")
			
			saynn("[say=ai]Yes. My favorite kind.[/say]")
		else:
			saynn("[say=pc]However this goes, you won't be standing in front of her alone.[/say]")
			
			saynn("[say=ai]I know. That's the only reason that I dare to.[/say]")
		
		saynn("{ai.He} {ai.verbS('set')} the crystal down in the light. For just a moment, something long and slow seems to turn over inside of it.")
		
		saynn("[i](To be continued. This is the end of the story for now, but you can still visit {ai.name} every day.)[/i]")
		
		addButton("Continue", "One more person to wake up", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		var module = getModule("AIWingModule")
		module.setStage(module.STAGE_RECORD)
		setModuleFlag("AIWingModule", "precursorRecord", true)
		addExperienceToPlayer(150)
		processTime(20 * 60)
		endScene()
		return
	
	setState(_action)
