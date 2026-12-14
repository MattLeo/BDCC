extends EventBase

# Adds Ellis and the signal hunt to the mineshaft room where the player works.

func _init():
	id = "CyberMineshaftEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.EnteringRoom, "mining_shafts_entering")

func getStage() -> int:
	var stage = getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null):
		return 0
	return int(stage)

func run(_triggerID, _args):
	# Only after the player has been introduced to mining by Alex
	if(!getFlag("Mining_IntroducedToMinning", false)):
		return
	
	var stage = getStage()
	
	if(stage == 0):
		saynn("Further along the wall, a staff member in an engineer's uniform is slowly sweeping a handheld scanner over the bare rock.")
		addButtonUnlessLate("Engineer", "See what they're scanning for", "intro")
	elif(stage == 1):
		saynn("Ellis is still here, frowning at his scanner and pressing it against the rock.")
		addButtonUnlessLate("Ellis", "Offer to help him find the signal after all", "intro_return")
	elif(stage == 2):
		saynn("Ellis is here, scanner in hand, marking spots on the tunnel walls with chalk.")
		addButtonUnlessLate("Ellis", "Talk with the engineer", "talk")
		if(getModuleFlag("CyberneticsModule", "lastSearchDay", -1) == GM.main.getDays()):
			addDisabledButton("Search signal", "You already searched with Ellis today. Come back tomorrow")
		elif(GM.pc.getStamina() < 30):
			addDisabledButton("Search signal", "You're too tired to crawl through tunnels right now")
		else:
			addButtonWithChecks("Search signal", "Spend a few hours searching the tunnels with Ellis", "search", [], [ButtonChecks.NotLate, ButtonChecks.NotHandsBlocked])
	elif(stage == 3):
		saynn("Ellis is waiting by the old side tunnel with two pickaxes and a nervous look.")
		addButtonWithChecks("Dig through", "Break through to the source of the signal", "dig", [], [ButtonChecks.NotLate, ButtonChecks.NotHandsBlocked])
	else:
		addButton("Crawlway", "Crawl down the tunnel to the hidden lab", "crawl")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "intro"):
		runScene("CyberEllisIntroScene")
	if(_method == "intro_return"):
		runScene("CyberEllisIntroScene", ["return"])
	if(_method == "talk"):
		runScene("CyberEllisTalkScene")
	if(_method == "search"):
		runScene("CyberSignalSearchScene")
	if(_method == "dig"):
		runScene("CyberBreakthroughScene")
	if(_method == "crawl"):
		runScene("CyberCrawlTunnelScene")
