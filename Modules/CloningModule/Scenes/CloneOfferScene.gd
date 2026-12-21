extends SceneBase

# The executive offers the player the job. Args: ["return"] when the player
# comes back later to accept.

func _init():
	sceneID = "CloneOfferScene"

func _initScene(_args = []):
	if(_args.size() > 0 && _args[0] == "return"):
		state = "return"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You don't make it far this morning. Two guards in unmarked armor fall in on both sides of you, close enough that anyone watching would think you're just walking together.")
		
		saynn("[sayOther]You're not in trouble. Keep walking.[/sayOther]")
		
		saynn("People who aren't in trouble usually don't have to be told. They bring you to a service corridor, through a door you always assumed was a closet, and into an office with real wooden furniture. In an asteroid.")
		
		addButton("Enter", "See who wants to talk to you", "office")
	
	if(state == "office"):
		addCharacter("cloneexecutive")
		playAnimation(StageScene.Duo, "stand", {npc="cloneexecutive", npcAction="sit"})
		setLocationName("Unmarked office")
		saynn("The man behind the desk doesn't get up. He's human, somewhere past fifty, in a suit that costs more than your whole block. The only light in the room is behind him, so it takes you a moment to find his eyes.")
		
		saynn("[say=cloneexecutive]Thank you for coming. My name is Harrow. You won't find it on any list, so please don't waste your time looking.[/say]")
		
		saynn("[say=pc]I wasn't really given a choice about coming.[/say]")
		
		saynn("[say=cloneexecutive]No. But I'd like to give you one now. You met one of our unfortunate colleagues at the mineshafts. You stood your ground, and then you didn't tell a soul about it. I checked. Both of those are rare here.[/say]")
		
		addButton("The inmate", "Ask what happened to them", "shaft")
		addButton("Get to it", "Ask what he wants", "shaft")
	
	if(state == "shaft"):
		saynn("[say=cloneexecutive]Six weeks ago, one of our crews broke into something at the bottom of that shaft. It has been giving off radiation ever since. It isn't lethal. I almost wish it were. It takes away everything that makes a person polite.[/say]")
		
		saynn("He folds his hands on the desk.")
		
		saynn("[say=cloneexecutive]Inmates, engineers, a few of my own people. They live down there now. They fight, they rut, and they attack anybody who comes close. We sealed the shaft. You saw how well that works.[/say]")
		
		saynn("[say=pc]So send guards.[/say]")
		
		saynn("[say=cloneexecutive]I did. Large groups go under faster, they set each other off. One careful person with a clear head stands a much better chance. I want you to go to the bottom, find the source, and shut it down.[/say]")
		
		addButton("What's in it for me?", "Ask about the reward", "reward")
		addButton("Why me?", "There are thousands of inmates here", "whyme")
	
	if(state == "whyme"):
		saynn("[say=pc]Why me? You've got thousands of inmates.[/say]")
		
		saynn("[say=cloneexecutive]I have thousands of inmates who would sell this story for a pack of condoms. And I've read your work reports. You've spent a remarkable amount of time in the tunnels lately, with one of our engineers. You know your way around.[/say]")
		
		saynn("He lets that hang in the air, just long enough for you to wonder how much he knows about the lab.")
		
		addButton("The reward", "Ask what you get out of it", "reward")
	
	if(state == "reward"):
		saynn("[say=pc]And what do I get?[/say]")
		
		saynn("[say=cloneexecutive]Your file has a number at the bottom. I can make it a much smaller number. I can't put that in writing, for reasons I'm sure you understand.[/say]")
		
		saynn("He slides a black wristband across the desk. It has no markings either.")
		
		saynn("[say=cloneexecutive]A dampener. It will slow down the effects, not stop them. When you feel yourself slipping, walk out and let your head clear. It also opens the blast door. My people will be nearby, should you need them.[/say]")
		
		addButton("Accept", "Take the job", "accept")
		addButton("Think about it", "You don't trust this man", "decline")
	
	if(state == "return"):
		addCharacter("cloneexecutive")
		playAnimation(StageScene.Duo, "stand", {npc="cloneexecutive", npcAction="sit"})
		setLocationName("Unmarked office")
		saynn("The guard at the blast door hears you out, mutters something into his collar, and walks you to the same office as before. Harrow is in the same chair, in the same pose. You wonder if he ever leaves it.")
		
		saynn("[say=cloneexecutive]You've had time to think. So has the thing at the bottom of the shaft. We lost two more people yesterday.[/say]")
		
		addButton("Accept", "Take the job", "accept")
		addButton("Not yet", "You're still not ready", "endthescene")
	
	if(state == "accept"):
		saynn("You put on the wristband. It tightens on its own, just a little.")
		
		saynn("[say=cloneexecutive]Good. I do admire people who take responsibility.[/say]")
		
		saynn("He smiles. It's a perfectly good smile. You just get the feeling that he had to choose it from a list.")
		
		addButton("Continue", "Time to visit the sealed shaft", "endthescene")
	
	if(state == "decline"):
		saynn("[say=pc]I need to think about it.[/say]")
		
		saynn("[say=cloneexecutive]Of course. Think. Speak to the guard at the blast door when you're done. But do keep in mind that doors only hold for so long, and your cell isn't very far from this one.[/say]")
		
		addButton("Continue", "Leave the office", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "accept"):
		setModuleFlag("CloningModule", "questStage", 3)
		addMessage("You received a radiation dampener")
	
	if(_action == "decline"):
		setModuleFlag("CloningModule", "questStage", 2)
	
	processTime(5 * 60)
	setState(_action)
