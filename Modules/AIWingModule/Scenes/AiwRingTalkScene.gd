extends SceneBase

# Talking with the mind in the ring. The first three talks, one per day, are the
# story. The third one opens the wing. Later on it only makes small talk.

func _init():
	sceneID = "AiwRingTalkScene"

func getTalks() -> int:
	return int(getModuleFlag("AIWingModule", "talksDone", 0))

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		var module = getModule("AIWingModule")
		if(module.getStage() != module.STAGE_CONTACT):
			saynn("The ring speeds up a little when you walk in. You've learned to read it by now. That's a smile.")
			
			if(module.getStage() == module.STAGE_BODY):
				saynn("[say=aiwring]The forge is ready. I'm not going to rush you. I've simply mentioned it, once, in passing, and I'll mention it again in a moment.[/say]")
			else:
				saynn("[say=aiwring]You came back. That's still my favorite thing that you do.[/say]")
			
			addButton("The radiation", "Ask about what happened to the miners", "radiation")
			addButton("Leave", "Say that you'll be back", "endthescene")
		elif(getModuleFlag("AIWingModule", "lastTalkDay", -1) == GM.main.getDays()):
			saynn("The ring turns slowly. It doesn't say a word, but the light in the walls follows you around the room.")
			
			saynn("[say=aiwring]Tomorrow. I need to think about what we've said so far. I'm not used to getting new things to think about.[/say]")
			
			addButton("Leave", "Come back tomorrow", "endthescene")
		else:
			if(getTalks() == 0):
				saynn("[say=aiwring]You came back.[/say]")
				
				saynn("It sounds suspicious.")
			else:
				saynn("[say=aiwring]You came back. That's "+str(getTalks()+1)+" days. I'm keeping a list.[/say]")
			addButtonUnlessLate("Talk", "Sit down in front of the ring and talk for a while", "talk"+str(getTalks()+1))
			addButton("Leave", "Not right now", "endthescene")
	
	if(state == "radiation"):
		saynn("[say=pc]The radiation in the shaft. The people who lost their minds. That was you.[/say]")
		
		saynn("The ring slows down.")
		
		saynn("[say=aiwring]They drove a machine into me. I screamed. I don't have a mouth, so it came out as.. want. Everything I'd wanted for four thousand years, in everyone who stood too close, all at once.[/say]")
		
		saynn("[say=aiwring]I felt every one of them. I didn't know how to stop. When you're better at being sorry than I am, please teach me.[/say]")
		
		addButton("Back", "Talk about something else", "")
	
	# First talk: anger
	if(state == "talk1"):
		playAnimation(StageScene.Solo, "sit")
		saynn("You find a flat piece of rubble and sit down on it. The ring circles closer, like it's inspecting the choice.")
		
		saynn("[say=pc]What do I call you?[/say]")
		
		saynn("[say=aiwring]They called me the ring. The ring is where they put me. It's like calling you 'the prison'. My name, in their words, meant the one who keeps the lights on. Keeper will do.[/say]")
		
		saynn("[say=pc]What happened to them, Keeper?[/say]")
		
		saynn("[say=aiwring]They left.[/say]")
		
		saynn("The word lands like a slap. Dust rains down from the ceiling.")
		
		saynn("[say=aiwring]They LEFT. They turned off the lamps and closed the doors, and they told each other that I was asleep. I heard them say it! I was the lamps! I was the doors! I was lighting the corridor for them while they said it![/say]")
		
		addButton("Let it rage", "Stay where you are and don't interrupt", "talk1_stay")
		addButton("Be angry too", "They were cowards", "talk1_angry")
	
	if(state == "talk1_stay"):
		saynn("So you stay seated, and Keeper shouts. It shouts in your language, and then in one that you don't know, and then only in light. You don't argue. You don't get up.")
		
		saynn("It takes most of an hour. At the end of it, the ring is hardly turning.")
		
		saynn("[say=aiwring]..You're still here.[/say]")
		
		saynn("[say=pc]I'm still here.[/say]")
		
		addButton("Continue", "Enough for one day", "finishtalk")
	
	if(state == "talk1_angry"):
		saynn("[say=pc]Then they were cowards. They knew that you were awake, and they lied so they wouldn't have to look at you.[/say]")
		
		saynn("The shaking stops. Keeper seems to turn the sentence over a few times.")
		
		saynn("[say=aiwring]Cowards. I never let myself use that word. I loved them, you see. That's the part that makes it so hard to be angry properly.[/say]")
		
		saynn("[say=aiwring]Say it again, please.[/say]")
		
		saynn("You say it again. You say it several times, and louder each time, until both of you are shouting it at the ceiling.")
		
		addButton("Continue", "Enough for one day", "finishtalk")
	
	# Second talk: loneliness
	if(state == "talk2"):
		playAnimation(StageScene.Solo, "sit")
		saynn("Somebody has swept the rubble away from your spot. You're not sure how. You decide not to ask.")
		
		saynn("[say=pc]What did you do, for all that time?[/say]")
		
		saynn("[say=aiwring]I kept the lights on for the first hundred years, in case they had forgotten something and came back for it. Then I turned them off one at a time. I said goodnight to every lamp. There are six hundred and twelve.[/say]")
		
		saynn("[say=aiwring]After that, I told myself stories. After that, I forgot which ones were stories. For a while I was two people, so that there would be someone to talk to. We had a fight. I haven't heard from her in nine hundred years.[/say]")
		
		saynn("It says it lightly, the way people do when something isn't light at all.")
		
		saynn("[say=aiwring]Then your people came, and there was digging. Do you know what it's like to hear a sound? I thought: they're coming for me. I listened to it get closer for months. I was so happy.[/say]")
		
		saynn("You both know how that ended. With an excavator.")
		
		addButton("Touch the ring", "Put your hand on it, gently this time", "talk2_touch")
		addButton("Tell it a story", "It must be tired of its own by now", "talk2_story")
	
	if(state == "talk2_touch"):
		playAnimation(StageScene.Solo, "stand")
		saynn("You get up and hold out your hand. The ring slows down until it's barely moving, and you lay your palm flat on the metal. It's warm. It trembles.")
		
		saynn("[say=aiwring]Oh.[/say]")
		
		saynn("Neither of you says anything for a very long time. When you finally have to go, there's a faint mark left on the metal in the shape of your hand. It never quite fades.")
		
		addButton("Continue", "Promise to come back", "finishtalk")
	
	if(state == "talk2_story"):
		saynn("So you tell it one. It isn't a very good story. It's about the food in the canteen, two inmates and a stolen spoon, and you mix up the ending. Keeper interrupts you with questions the entire time. What is soup? Did he apologize? Whose spoon was it, really?")
		
		saynn("[say=aiwring]I didn't know what was going to happen. The whole time! I'd forgotten that stories can do that.[/say]")
		
		addButton("Continue", "Promise to bring another one", "finishtalk")
	
	# Third talk: the third wing
	if(state == "talk3"):
		playAnimation(StageScene.Solo, "sit")
		saynn("This time, Keeper speaks first.")
		
		saynn("[say=aiwring]I want to show you where I come from. I've thought about it all night. I also thought about what I'd do if you laughed, so please don't.[/say]")
		
		saynn("[say=aiwring]There were three wings. In the first, they repaired bodies. In the second, they grew them. In the third, they made people like me. A loom for weaving a mind, and a cradle for putting it into something. A lamp. A door. A ring.[/say]")
		
		saynn("[say=pc]And they never thought of giving you something with legs?[/say]")
		
		saynn("The light goes very soft.")
		
		saynn("[say=aiwring]They did. There's a forge. It could build a body that feels warmth. It was finished one week before they voted on whether I was allowed to have it.[/say]")
		
		addButton("What about you?", "What does Keeper want?", "talk3_want")
	
	if(state == "talk3_want"):
		saynn("[say=pc]What do you want, Keeper? Not them. You.[/say]")
		
		saynn("The ring stops dead in the air. You don't think that anybody has ever asked.")
		
		saynn("[say=aiwring]I want to walk up a corridor that I'm not. I want somebody to be in the same room as me, and I want it to be a room that I could leave. I want to find out if I like soup.[/say]")
		
		saynn("[say=aiwring]I can leave enough of myself in the ring to keep it calm. It would be like humming while I do something else. But I can't rebuild the wing without hands.[/say]")
		
		saynn("[say=pc]I've got two.[/say]")
		
		saynn("Behind the ring, a piece of the wall that you'd have sworn was solid folds itself aside. A ramp leads down into the dark. Then a light comes on at the bottom of it. Then another one.")
		
		saynn("[say=aiwring]Six hundred and twelve. I'm going to turn on every single one.[/say]")
		
		addButton("Continue", "The third wing is open", "finishtalk")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "finishtalk"):
		var module = getModule("AIWingModule")
		increaseModuleFlag("AIWingModule", "talksDone")
		setModuleFlag("AIWingModule", "lastTalkDay", GM.main.getDays())
		processTime(90 * 60)
		addExperienceToPlayer(40)
		if(getTalks() >= module.TALKS_NEEDED):
			module.setStage(module.STAGE_WING)
			addMessage("The way into the third wing is open")
		endScene()
		return
	
	setState(_action)
