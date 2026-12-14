extends SceneBase

func _init():
	sceneID = "CyberEllisIntroScene"

func _initScene(_args = []):
	if(_args.size() > 0 && _args[0] == "return"):
		state = "return"

func _run():
	if(state == ""):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("You walk over to the staff member. He's a human, lean and a bit pale, like someone who hasn't seen a sun lamp in months. His yellow engineer's uniform is clean except for the knees, which are caked with dust from kneeling in the tunnels.")
		
		saynn("He holds a scanner flat against the rock, head tilted, listening to a pair of headphones hooked around his neck. He doesn't notice you at all.")
		
		saynn("His badge reads 'Ellis, Systems Engineer'.")
		
		addButton("Hey", "Get his attention", "hello")
		addButton("Leave", "Leave him to it", "endthescene")
	
	if(state == "hello"):
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("[say=pc]Hey. Lose something?[/say]")
		
		saynn("Ellis jumps a little and nearly drops the scanner. He looks at you, then at your inmate uniform, then quickly back at the scanner screen.")
		
		saynn("[say=cyberengineer]No. Nothing. It's.. calibration.[/say]")
		
		saynn("[say=pc]You've been calibrating that wall for a while.[/say]")
		
		saynn("He's quiet for a long moment. You get the feeling he's deciding whether you're worth the effort of a conversation.")
		
		saynn("[say=cyberengineer]..Fine. There's a signal. In the rock.[/say]")
		
		addButton("Signal?", "Ask what he means", "signal")
	
	if(state == "signal"):
		saynn("He turns the scanner so you can see it. A thin green line crawls across the screen, almost flat, with a tiny blip that repeats every few seconds.")
		
		saynn("[say=cyberengineer]It's weak. Old. Repeating. It's not on any AlphaTech frequency, and it's not natural either.[/say]")
		
		saynn("[say=pc]Where's it coming from?[/say]")
		
		saynn("[say=cyberengineer]Somewhere deeper in the asteroid. Nobody picked it up before because there was too much rock in the way. The new shafts you lot have been digging got close enough.[/say]")
		
		saynn("He pulls the headphones up over one ear, listens, and frowns.")
		
		saynn("[say=cyberengineer]My orders are to log anomalies and move on. I logged it. I'm.. still here.[/say]")
		
		saynn("He glances at you again, a bit longer this time.")
		
		saynn("[say=cyberengineer]You know these tunnels better than I do. I can't scan and crawl at the same time. If you helped, I could triangulate it. If you want. You don't have to.[/say]")
		
		addButton("Help him", "Agree to help find the source of the signal", "accept")
		addButton("Not now", "Maybe some other time", "decline")
	
	if(state == "return"):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("Ellis notices you approaching this time. He gives you a small nod and goes back to his scanner.")
		
		saynn("[say=cyberengineer]Still here. The signal too.[/say]")
		
		addButton("Help him", "Tell him you'll help find the source", "accept")
		addButton("Leave", "Not yet", "endthescene")
	
	if(state == "accept"):
		saynn("[say=pc]Sure, I'll help. Beats hitting rocks all day.[/say]")
		
		saynn("For a second, Ellis looks almost relieved. Then his face goes back to neutral.")
		
		saynn("[say=cyberengineer]Good. Okay. When you're working the shafts, keep the scanner clip I'm giving you on your belt. It'll log readings on its own.[/say]")
		
		saynn("He hands you a small clip-on sensor and a piece of chalk.")
		
		saynn("[say=cyberengineer]And when you have time, come find me here. We'll search the side tunnels together. Once a day is enough. The rock needs to.. settle between readings.[/say]")
		
		saynn("[say=pc]The rock needs to settle?[/say]")
		
		saynn("[say=cyberengineer]..I need to settle. Talking is tiring.[/say]")
		
		addButton("Continue", "See what happens next", "endthescene")
	
	if(state == "decline"):
		saynn("[say=pc]Not right now. Maybe later.[/say]")
		
		saynn("[say=cyberengineer]Okay.[/say]")
		
		saynn("He's already turned back to the wall before you've finished the sentence.")
		
		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "accept"):
		setModuleFlag("CyberneticsModule", "questStage", 2)
		addMessage("New quest: Signal in the Rock")
	
	if(_action == "decline"):
		setModuleFlag("CyberneticsModule", "questStage", 1)
	
	setState(_action)
