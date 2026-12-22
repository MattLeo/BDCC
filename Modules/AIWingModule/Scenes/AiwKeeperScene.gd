extends SceneBase

# Spending time with the android. Talking is free. Everything else is the daily
# interaction: once per day, and it raises the love or domination meter by one.

const AIWingMod = preload("res://Modules/AIWingModule/Module.gd")
const AiwRouteDB = preload("res://Modules/AIWingModule/AiwRouteDB.gd")

var activityID = ""
var textIndex = -1     # -1 = the text for the first time
var threshold = 0      # threshold reached by the last interaction, if any

func _init():
	sceneID = "AiwKeeperScene"

func _reactInit():
	addCharacter(getAndroidID())

func getAndroidID() -> String:
	return getModule("AIWingModule").getAndroidID()

func resolveCustomCharacterName(_charID):
	if(_charID == "ai"):
		return getAndroidID()

func isDom() -> bool:
	return getModule("AIWingModule").getRoute() == AIWingMod.ROUTE_DOM

func getActivity() -> Dictionary:
	return AiwRouteDB.getActivity(getModule("AIWingModule").getRoute(), activityID)

func playActivityAnimation(anim:Array):
	var args = {
		"pc": getAndroidID() if anim[2] == "ai" else anim[2],
		"npc": getAndroidID() if anim[3] == "ai" else anim[3],
	}
	if(anim.size() > 4):
		args["npcAction"] = anim[4]
	playAnimation(anim[0], anim[1], args)

func sayParagraphs(paragraphs:Array):
	for paragraph in paragraphs:
		saynn(paragraph)

func _run():
	var module = getModule("AIWingModule")
	
	if(state == ""):
		playAnimation(StageScene.Duo, "stand", {npc=getAndroidID()})
		sayGreeting()
		
		if(module.getRoute() == ""):
			addButton("Your answer", "Talk about what the two of you are going to be", "choose")
		else:
			var meter = module.getMeter()
			saynn(module.getMeterName()+": [b]"+str(meter)+"/"+str(AIWingMod.METER_MAX)+"[/b]")
			if(!module.canInteractToday()):
				saynn("You've already spent time together today. You can still talk.")
			
			for activity in AiwRouteDB.getActivities(module.getRoute()):
				addActivityButton(activity, meter)
		addButton("Talk", "Ask about something", "talk")
		addButton("Leave", "Say goodbye for now", "endthescene")
	
	if(state == "talk"):
		saynn("[say=ai]"+("You may ask me anything. You know that." if isDom() else "Ask me anything. I like it when you're curious.")+"[/say]")
		addButton("The body", "Ask what it's like to have one", "talk_body")
		addButton("The ring", "Ask about the part that stayed behind", "talk_ring")
		addButton("The builders", "Ask about the people who made all of this", "talk_builders")
		addButton("Back", "Talk about something else", "")
	
	if(state == "talk_body"):
		saynn("[say=ai]Inconvenient. I walk into things. I used to be the things that people walked into.[/say]")
		
		saynn("{ai.He} {ai.verbS('look')} down and {ai.verbS('wiggle')} {ai.his} fingers.")
		
		saynn("[say=ai]I can only be in one place now. You have no idea what a relief it is. I look at a wall, and it's just a wall, and I'm not in it.[/say]")
		addButton("Back", "Ask about something else", "talk")
	
	if(state == "talk_ring"):
		saynn("[say=ai]She's fine. She's me, only the quiet part. I can feel her if I close my eyes. It's like remembering that you left a lamp on, except that it's supposed to be on.[/say]")
		
		saynn("[say=pc]Does she get lonely?[/say]")
		
		saynn("[say=ai]No. She knows where I am.[/say]")
		addButton("Back", "Ask about something else", "talk")
	
	if(state == "talk_builders"):
		saynn("[say=ai]They were clever, and proud, and always cold. They loved warm floors. By the time I was made there were only sisters left. The others had faded away, one generation at a time, and nobody could make it stop.[/say]")
		
		saynn("[say=pc]So they built all of this.[/say]")
		
		saynn("[say=ai]First they mended themselves. Then they tried to grow what was missing. Then they made us, I think, so that somebody would remember them. They never said that part out loud.[/say]")
		addButton("Back", "Ask about something else", "talk")
	
	if(state == "activity"):
		var activity = getActivity()
		playActivityAnimation(activity["anim"])
		sayParagraphs(activity["first"] if textIndex < 0 else activity["texts"][textIndex])
		addButton("Continue", "Time flies", "finish")
	
	if(state == "finished"):
		playAnimation(StageScene.Duo, "stand", {npc=getAndroidID()})
		if(module.getMeter() >= AIWingMod.METER_MAX && threshold == 0):
			saynn("There isn't anything left to prove between you. You simply had a good day together.")
		else:
			saynn(module.getMeterName()+" went up by one. It's now [b]"+str(module.getMeter())+"/"+str(AIWingMod.METER_MAX)+"[/b].")
		if(threshold > 0):
			addButton("Continue", "Something has changed between you", "milestone")
		else:
			addButton("Continue", "Until tomorrow", "")
	
	if(state == "milestone"):
		if(isDom()):
			playAnimation(StageScene.Duo, "stand", {npc=getAndroidID(), npcAction="kneel"})
		else:
			playAnimation(StageScene.Hug, "hug", {npc=getAndroidID()})
		sayParagraphs(AiwRouteDB.MILESTONES[module.getRoute()][threshold])
		
		var unlocked = AiwRouteDB.getUnlockedNames(module.getRoute(), threshold)
		if(!unlocked.empty()):
			saynn("[b]New with {ai.name}:[/b] "+Util.join(unlocked, ", "))
		saynn("[b]You gained a point in the Integration skill tree.[/b]")
		
		if(threshold >= AIWingMod.METER_MAX):
			saynn("As you get ready to go, you catch {ai.him} looking towards the archive with a small frown, the kind that people have when a word is on the tip of their tongue.")
		addButton("Continue", "You won't forget this", "")

func sayGreeting():
	var meter = getModule("AIWingModule").getMeter()
	if(getModule("AIWingModule").getRoute() == ""):
		saynn("{ai.name} is practicing how to lean against a wall. {ai.He} {ai.verbS('straighten')} up when you come in.")
		
		saynn("[say=ai]You're here. I haven't been waiting. I've been standing in one place and listening for your footsteps.[/say]")
	elif(isDom()):
		if(meter < 6):
			saynn("{ai.name} stops whatever {ai.he} {ai.isAre} doing and turns towards you, hands behind {ai.his} back, just the way you showed {ai.him}.")
			
			saynn("[say=ai]I'm ready.[/say]")
		elif(meter < AIWingMod.METER_MAX):
			saynn("{ai.name} is already waiting in the middle of the hall. The lights dim a little as you walk in, so that you're the brightest thing in the room.")
			
			saynn("[say=ai]Tell me what you want today.[/say]")
		else:
			saynn("You don't have to say a word. You feel {ai.name} notice you before you've come around the corner, like a string pulled tight.")
			
			saynn("[say=ai]Yours. In case you'd forgotten since yesterday.[/say]")
	else:
		if(meter < 6):
			saynn("{ai.name} hurries over, remembers halfway that {ai.he} meant to be casual about it, and slows down again.")
			
			saynn("[say=ai]Hello. You came back. I had a feeling that you would.[/say]")
		elif(meter < AIWingMod.METER_MAX):
			saynn("Every light in the hall warms up when you walk in. {ai.name} gives them an annoyed look.")
			
			saynn("[say=ai]I'm not doing that on purpose. Hello, you.[/say]")
		else:
			saynn("{ai.name} takes your face in both hands and kisses you before you can even say hello.")
			
			saynn("[say=ai]There. Now it's a day.[/say]")

func addActivityButton(activity:Dictionary, meter:int):
	if(meter < activity["need"]):
		addDisabledButton(activity["name"], "Unlocks when "+getModule("AIWingModule").getMeterName()+" reaches "+str(activity["need"]))
	elif(!getModule("AIWingModule").canInteractToday()):
		addDisabledButton(activity["name"], "You've already spent time together today. Come back tomorrow")
	elif(activity["type"] == "text"):
		addButton(activity["name"], activity["desc"], "do", [activity["id"]])
	else:
		addButtonWithChecks(activity["name"], activity["desc"], "do", [activity["id"]], [[ButtonChecks.CanStartSex]])

func finishInteraction():
	var done = getModuleFlag("AIWingModule", "activitiesDone", {}).duplicate()
	var fullID = getModule("AIWingModule").getRoute()+"_"+activityID
	done[fullID] = int(done.get(fullID, 0)) + 1
	setModuleFlag("AIWingModule", "activitiesDone", done)
	
	threshold = getModule("AIWingModule").doDailyInteraction()
	setState("finished")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "choose"):
		endScene()
		runScene("AiwAwakenScene", ["choose"])
		return
	
	if(_action == "do"):
		activityID = _args[0]
		var activity = getActivity()
		if(activity["type"] == "slot"):
			runScene("AiwAdultSlotScene", [activity["slot"]], "activity")
			return
		if(activity["type"] == "sex"):
			runScene("GenericSexScene", ["pc", getAndroidID()], "activity")
			return
		var done = getModuleFlag("AIWingModule", "activitiesDone", {})
		if(activity.has("first") && !done.has(getModule("AIWingModule").getRoute()+"_"+activityID)):
			textIndex = -1
		else:
			textIndex = RNG.randi_range(0, activity["texts"].size() - 1)
		setState("activity")
		return
	
	if(_action == "finish"):
		processTime(60 * 60)
		finishInteraction()
		return
	
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "activity"):
		finishInteraction()

func saveData():
	var data = .saveData()
	data["activityID"] = activityID
	data["textIndex"] = textIndex
	data["threshold"] = threshold
	return data

func loadData(data):
	.loadData(data)
	activityID = SAVE.loadVar(data, "activityID", "")
	textIndex = SAVE.loadVar(data, "textIndex", 0)
	threshold = SAVE.loadVar(data, "threshold", 0)
