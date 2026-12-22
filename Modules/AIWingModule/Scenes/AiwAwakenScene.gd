extends SceneBase

# Keeper moves from the ring into the new body, then offers the player a choice
# between the two routes.
# Args: [] for the whole scene, or ["choose"] for only the choice.

const AiwBody = preload("res://Modules/AIWingModule/AiwBody.gd")

func _init():
	sceneID = "AiwAwakenScene"

func _initScene(_args = []):
	if(_args.size() > 0):
		state = _args[0]

func _reactInit():
	var module = getModule("AIWingModule")
	if(!module.hasAndroid()):
		var android = AiwBody.createAndroid(AiwBody.getDesign(), "aiwandroid")
		setModuleFlag("AIWingModule", "androidID", android.getID())
		module.setStage(module.STAGE_AWAKE)
		addExperienceToPlayer(150)
	addCharacter(module.getAndroidID())

func resolveCustomCharacterName(_charID):
	if(_charID == "ai"):
		return getModule("AIWingModule").getAndroidID()

func _run():
	var androidID = getModule("AIWingModule").getAndroidID()
	var isRenamed = getCharacter(androidID).getName() != AiwBody.DEFAULT_NAME
	
	if(state == ""):
		playAnimation(StageScene.Cryopod, "idle", {pc=androidID})
		saynn("The forge works through the night. Muscle, nerve, skin. When it's done, the body hangs in the frame with closed eyes, perfect and completely empty.")
		
		saynn("You carry the last bead of glass from the loom to the cradle, and from the cradle to the forge. It weighs nothing. There's a faint violet light inside, and it's shaking.")
		
		saynn("[say=aiwring]What if it doesn't work?[/say]")
		
		saynn("[say=pc]Then you're still in the ring, and I'm still here, and we try again tomorrow.[/say]")
		
		saynn("[say=aiwring]What if it does?[/say]")
		
		addButton("Do it", "Set the bead into the body's chest", "wake")
	
	if(state == "wake"):
		saynn("You press the bead into the hollow of the chest, and the skin closes over it.")
		
		saynn("All of the lights go out. In the core chamber far above you, the ring misses a beat. You count your own breaths in the dark. Eleven. Twelve.")
		
		saynn("Then, right in front of you, two eyes open and light up the room.")
		
		addButton("Catch them", "Those are brand new legs", "catch")
	
	if(state == "catch"):
		playAnimation(StageScene.Hug, "hug", {npc=androidID})
		saynn("{ai.He} {ai.verbS('take')} a single step and {ai.verbS('fall')} straight into your arms. {ai.He} {ai.isAre} heavier than {ai.he} {ai.verbS('look')}, and warm, and holding on to you with a grip that could bend steel, and doesn't.")
		
		saynn("[say=ai]You're so [b]small[/b]. You were so loud, from in there. I thought you'd be huge.[/say]")
		
		saynn("[say=pc]How do you feel?[/say]")
		
		saynn("[say=ai]I feel. That's.. yes. That's the whole answer. I feel. Is it always this much? How do you people get anything done?[/say]")
		
		if(isRenamed):
			saynn("[say=pc]I've got a name for you, too, if you want it. "+getCharacter(androidID).getName()+".[/say]")
			
			saynn("{ai.He} {ai.verbS('try', 'tries')} it out under {ai.his} breath, several times, with different faces.")
			
			saynn("[say=ai]That's not a job. That's only a name. I'll keep it.[/say]")
		
		addButton("Help them walk", "One foot at a time", "walk")
	
	if(state == "walk"):
		playAnimation(StageScene.Duo, "stand", {npc=androidID})
		saynn("It takes an hour to get from the forge to the hall. {ai.name} stops to touch the wall. The floor. The other wall, to compare. By the end of it, {ai.he} {ai.isAre} walking on {ai.his} own, a little too upright, as if there were a book on {ai.his} head.")
		
		saynn("Above you, the ring hums on. It sounds calm, like somebody working with their mind on something nicer.")
		
		addButton("Continue", "Let them take it all in", "choose")
	
	if(state == "choose"):
		playAnimation(StageScene.Duo, "stand", {npc=androidID})
		saynn("{ai.name} turns to face you and folds {ai.his} hands, then unfolds them, unsure where hands go.")
		
		saynn("[say=ai]I've been thinking about what I want this to be. I listened to people for a very long time, and I know that there's more than one way to belong with somebody.[/say]")
		
		saynn("[say=ai]I'd like to find out what it is to be loved. Slowly, side by side. I think I could be good at it.[/say]")
		
		saynn("[say=ai]And I'd like to find out what it is to be [i]kept[/i]. I've carried everything on my own for four thousand years. I want to put it in somebody's hands and be told what to do. If I ever need you to stop, I'll say goodnight. It's what I used to say to the lamps.[/say]")
		
		saynn("[say=ai]I want both. I don't think that I can start with both. So I'm asking you. It's your life too.[/say]")
		
		saynn("[b]This choice is permanent.[/b]")
		
		addButton("Romance", "Love the android as an equal (Love route)", "picklove")
		addButton("Dominance", "Take control, the way it's being offered (Domination route)", "pickdom")
		addButton("Think about it", "You can answer another time", "endthescene")
	
	if(state == "love"):
		playAnimation(StageScene.Hug, "hug", {npc=androidID})
		saynn("[say=pc]Side by side, then. Slowly.[/say]")
		
		saynn("You hold out your hand. {ai.name} looks at it, and then ignores it completely and wraps both arms around you instead.")
		
		saynn("[say=ai]Slowly. Yes. I'm extremely good at slowly. Will you come back tomorrow?[/say]")
		
		saynn("[say=pc]I always do.[/say]")
		
		addButton("Continue", "This is going to be good", "endthescene")
	
	if(state == "dom"):
		playAnimation(StageScene.Duo, "stand", {npc=androidID, npcAction="kneel"})
		saynn("[say=pc]Give it to me, then. All of it. I'll tell you when to carry it and when to put it down.[/say]")
		
		saynn("{ai.name} lets out a breath that seems to have been held for a very long time. Then {ai.he} {ai.verbS('sink')} to {ai.his} knees. Nobody taught {ai.him} that.")
		
		saynn("[say=ai]Thank you. What should I call you?[/say]")
		
		saynn("[say=pc]You'll figure it out. You have until tomorrow.[/say]")
		
		saynn("The light in {ai.his} eyes flares. An order. {ai.His} very first one.")
		
		addButton("Continue", "This is going to be good", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		GM.pc.setLocation("aiwlab_hall")
		aimCamera("aiwlab_hall")
		endScene()
		return
	
	if(_action == "walk"):
		processTime(60 * 60)
	
	if(_action in ["picklove", "pickdom"]):
		var module = getModule("AIWingModule")
		var route = module.ROUTE_LOVE if _action == "picklove" else module.ROUTE_DOM
		setModuleFlag("AIWingModule", "route", route)
		module.setStage(module.STAGE_ROUTE)
		setState(route)
		return
	
	setState(_action)
