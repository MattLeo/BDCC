extends SceneBase

# Talking with the sentient weapon, started from the inventory. Talking is free.
# Each mind has its own way of bonding that can be done once per day:
#   cruel    = "Hold on": keep holding while it hurts, let go before you slip
#   guardian = "Check-in": say honestly how you are, keep yesterday's promise
#   tempter  = "Flirt": read its mood from a hint and answer the right way
# The texts are in AiwWeaponTalkDB.gd, the numbers in AiwWeaponDB.gd.

const AiwWeaponDB = preload("res://Modules/AIWingModule/AiwWeaponDB.gd")
const AiwWeaponTalkDB = preload("res://Modules/AIWingModule/AiwWeaponTalkDB.gd")

const BOND_ACTIONS = {
	"cruel": {"name": "Hold on", "desc": "A game of nerve. It hurts more each round, and the bond at stake grows. Let go in time, or your hand slips and you get nothing", "start": "hold_start"},
	"guardian": {"name": "Check-in", "desc": "It wants to know how you are. Look at your pain, lust and stamina, and be honest", "start": "check_start"},
	"tempter": {"name": "Flirt", "desc": "Work out what mood it's in and answer in a way that fits. Three rounds", "start": "flirt_start"},
}

var lines = []          # what the "lines" state shows
var nextState = ""      # where its Continue button leads
var rounds = 0
var pot = 0             # bond earned so far in the current interaction
var mood = ""

func _init():
	sceneID = "AiwWeaponTalkScene"

func _initScene(_args = []):
	lines = AiwWeaponTalkDB.GREETINGS[getMindID()][AiwWeaponDB.getBondLevel(getMindID())]

func getMindID() -> String:
	return AiwWeaponDB.getActiveID()

func sayLines(theLines:Array):
	for line in theLines:
		var text = line.replace("{foe}", AiwWeaponDB.getValue(getMindID(), "foe", "them"))
		if(text.begins_with(">")):
			saynn("[say=aiwweapon]"+text.substr(1)+"[/say]")
		elif(text.begins_with("<")):
			saynn("[say=pc]"+text.substr(1)+"[/say]")
		else:
			saynn(text)

func showLines(theLines:Array, theNextState:String):
	lines = theLines
	nextState = theNextState
	setState("lines")

func _run():
	var mindID = getMindID()
	
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		sayLines(lines)
		saynn("Bond: [b]"+AiwWeaponDB.getBondText(mindID)+"[/b]")
		
		var bondAction = BOND_ACTIONS[mindID]
		if(AiwWeaponDB.isDoneToday(mindID, "lastBondDay")):
			addDisabledButton(bondAction["name"], "You've already done this today. Come back tomorrow")
		elif(mindID == "cruel" && GM.pc.getPainLevel() >= 0.6):
			addDisabledButton(bondAction["name"], "You're in too much pain for this right now")
		else:
			addButton(bondAction["name"], bondAction["desc"], bondAction["start"])
		
		if(AiwWeaponDB.getValue(mindID, "foe", "") == ""):
			addDisabledButton("Last fight", "Use it in a fight first")
		elif(AiwWeaponDB.isDoneToday(mindID, "lastFightTalkDay")):
			addDisabledButton("Last fight", "You've already talked about fighting today")
		else:
			addButton("Last fight", "Talk about the last fight that you had together", "fighttalk")
		addButton("Ask", "Ask it about something", "topics")
		addButton("Leave", "Put it away", "endthescene")
	
	if(state == "topics"):
		saynn("What do you want to ask about?")
		var topics = AiwWeaponTalkDB.TOPICS[mindID]
		for i in range(topics.size()):
			if(AiwWeaponDB.getBondLevel(mindID) >= topics[i]["need"]):
				addButton(topics[i]["title"], "Ask about this", "topic", [i])
			else:
				addDisabledButton("???", "Unlocks at bond level: "+AiwWeaponDB.BOND_LEVEL_NAMES[topics[i]["need"]])
		addButton("Back", "Talk about something else", "")
	
	if(state == "lines"):
		sayLines(lines)
		addButton("Continue", "See what happens next", nextState)
	
	if(state == "hold"):
		sayLines(lines)
		if(rounds > 0):
			saynn("Bond at stake: [b]"+str(pot)+"[/b]")
		if(rounds < AiwWeaponDB.HOLD_SLIP_CHANCES.size()):
			addButton("Hold on", "Costs "+str(AiwWeaponDB.HOLD_PAIN)+" pain. Chance that your hand slips: "+str(AiwWeaponDB.HOLD_SLIP_CHANCES[rounds])+"%", "hold_round")
		addButton("Let go", "Stop here and keep what you've earned" if rounds > 0 else "You'd rather not. You can try again later today", "hold_stop")
	
	if(state == "check"):
		sayLines(lines)
		for answerID in AiwWeaponTalkDB.CHECK_ANSWERS:
			addButton(AiwWeaponTalkDB.CHECK_ANSWERS[answerID]["button"], "Tell it this", "check_answer", [answerID])
	
	if(state == "promise"):
		sayLines(AiwWeaponTalkDB.PROMISE_ASK)
		for promiseID in AiwWeaponTalkDB.PROMISES:
			var promise = AiwWeaponTalkDB.PROMISES[promiseID]
			addButton(promise["button"], promise["desc"], "promise_make", [promiseID])
		addButton("No promises", "You can't promise anything right now", "promise_make", [""])
	
	if(state == "flirt"):
		sayLines(lines)
		for approachID in AiwWeaponTalkDB.FLIRT_APPROACHES:
			var approach = AiwWeaponTalkDB.FLIRT_APPROACHES[approachID]
			addButton(approach["button"], approach["desc"], "flirt_answer", [approachID])

# Ends the daily interaction and pays out the bond
func finishBonding(theLines:Array, amount:int, dayKey:String = "lastBondDay"):
	AiwWeaponDB.markDoneToday(getMindID(), dayKey)
	processTime(15 * 60)
	giveBond(theLines, amount, "")

func giveBond(theLines:Array, amount:int, theNextState:String):
	var mindID = getMindID()
	var result = theLines.duplicate()
	var oldBond = AiwWeaponDB.getBond(mindID)
	var newLevel = AiwWeaponDB.addBond(mindID, amount)
	var gained = AiwWeaponDB.getBond(mindID) - oldBond
	if(newLevel > 0):
		result.append_array(AiwWeaponTalkDB.MILESTONES[mindID][newLevel])
	if(gained > 0):
		result.append("[b]Your bond went up by "+str(gained)+". "+AiwWeaponDB.getBondText(mindID)+"[/b]")
	if(newLevel > 0):
		result.append("[b]It does more damage now, and there's something new to ask about.[/b]")
		if(newLevel == AiwWeaponDB.SPECIAL_LEVEL):
			result.append("[b]New attack: "+AiwWeaponDB.MINDS[mindID]["special_name"]+"[/b]")
	showLines(result, theNextState)

# Everything that would be an honest answer right now
func getHonestAnswers() -> Array:
	var result = []
	if(GM.pc.getPainLevel() >= AiwWeaponDB.CHECK_HURT):
		result.append("hurt")
	if(GM.pc.getLustLevel() >= AiwWeaponDB.CHECK_LUST):
		result.append("lust")
	if(GM.pc.getStaminaLevel() <= AiwWeaponDB.CHECK_TIRED):
		result.append("tired")
	if(result.empty()):
		result.append("fine")
	return result

func isPromiseKept(promiseID:String) -> bool:
	if(promiseID == "free"):
		return GM.pc.getInventory().getEquppedRestraints().empty()
	return !(promiseID in getHonestAnswers())

func relieve(answerID:String):
	if(answerID == "hurt"):
		GM.pc.addPain(-AiwWeaponDB.CHECK_RELIEF)
	if(answerID == "lust"):
		GM.pc.addLust(-AiwWeaponDB.CHECK_RELIEF)
	if(answerID == "tired"):
		GM.pc.addStamina(AiwWeaponDB.CHECK_RELIEF)

# A new mood every round, never the same one twice in a row
func getFlirtHint() -> Array:
	var moods = AiwWeaponTalkDB.FLIRT_MOODS.keys()
	moods.erase(mood)
	mood = RNG.pick(moods)
	return RNG.pick(AiwWeaponTalkDB.FLIRT_MOODS[mood]["hints"])

func _react(_action: String, _args):
	var mindID = getMindID()
	
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == ""):
		lines = ["It waits for you to say something."]
	
	if(_action == "topic"):
		processTime(5 * 60)
		showLines(AiwWeaponTalkDB.TOPICS[mindID][_args[0]]["text"], "topics")
		return
	
	if(_action == "fighttalk"):
		finishBonding(RNG.pick(AiwWeaponTalkDB.FIGHT_TALKS[mindID]), AiwWeaponDB.FIGHT_TALK_BOND, "lastFightTalkDay")
		return
	
	if(_action == "hold_start"):
		rounds = 0
		pot = 0
		lines = AiwWeaponTalkDB.HOLD_INTRO
		setState("hold")
		return
	
	if(_action == "hold_round"):
		GM.pc.addPain(AiwWeaponDB.HOLD_PAIN)
		if(RNG.chance(AiwWeaponDB.HOLD_SLIP_CHANCES[rounds])):
			finishBonding(AiwWeaponTalkDB.HOLD_SLIP, 0)
			return
		lines = AiwWeaponTalkDB.HOLD_ROUNDS[rounds]
		rounds += 1
		pot += 1
		if(GM.pc.getPainLevel() >= 0.85):
			finishBonding(lines + AiwWeaponTalkDB.HOLD_FORCED, pot)
		return
	
	if(_action == "hold_stop"):
		if(rounds == 0):
			lines = [">Pff. Fine. I'll be here."]
			setState("")
			return
		finishBonding(AiwWeaponTalkDB.HOLD_STOP, pot)
		return
	
	if(_action == "check_start"):
		var promiseID = AiwWeaponDB.getValue(mindID, "promise", "")
		lines = AiwWeaponTalkDB.CHECK_INTRO
		if(promiseID != ""):
			AiwWeaponDB.setValue(mindID, "promise", "")
			var kept = isPromiseKept(promiseID)
			var promiseLines = [">"+AiwWeaponTalkDB.PROMISES[promiseID]["remind"]]
			promiseLines.append_array(AiwWeaponTalkDB.PROMISE_KEPT if kept else AiwWeaponTalkDB.PROMISE_BROKEN)
			giveBond(promiseLines, AiwWeaponDB.PROMISE_BOND if kept else 0, "check")
			return
		setState("check")
		return
	
	if(_action == "check"):
		lines = AiwWeaponTalkDB.CHECK_INTRO
	
	if(_action == "check_answer"):
		var answer = AiwWeaponTalkDB.CHECK_ANSWERS[_args[0]]
		AiwWeaponDB.markDoneToday(mindID, "lastBondDay")
		processTime(15 * 60)
		if(_args[0] in getHonestAnswers()):
			relieve(_args[0])
			giveBond([answer["said"]] + answer["reply"], AiwWeaponDB.CHECK_BOND, "promise")
		else:
			showLines([answer["said"]] + AiwWeaponTalkDB.CHECK_LIE, "")
		return
	
	if(_action == "promise_make"):
		AiwWeaponDB.setValue(mindID, "promise", _args[0])
		lines = [">Thank you. I'll hold you to it. Gently."] if _args[0] != "" else [">That's honest too. All right. Next time, maybe."]
		setState("")
		return
	
	if(_action == "flirt_start"):
		rounds = 0
		pot = 0
		mood = ""
		lines = AiwWeaponTalkDB.FLIRT_INTRO + getFlirtHint()
		setState("flirt")
		return
	
	if(_action == "flirt_answer"):
		var approachID = _args[0]
		var result = AiwWeaponTalkDB.FLIRT_APPROACHES[approachID]["said"].duplicate()
		if(approachID == mood):
			pot += 1
			GM.pc.addLust(AiwWeaponDB.FLIRT_LUST)
			result.append_array(AiwWeaponTalkDB.FLIRT_MOODS[mood]["right"])
		else:
			result.append_array(AiwWeaponTalkDB.FLIRT_WRONG[approachID])
		rounds += 1
		if(rounds >= AiwWeaponDB.FLIRT_ROUNDS):
			finishBonding(result + AiwWeaponTalkDB.FLIRT_RESULTS[pot], pot)
			return
		lines = result + getFlirtHint()
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["lines"] = lines
	data["nextState"] = nextState
	data["rounds"] = rounds
	data["pot"] = pot
	data["mood"] = mood
	return data

func loadData(data):
	.loadData(data)
	lines = SAVE.loadVar(data, "lines", [])
	nextState = SAVE.loadVar(data, "nextState", "")
	rounds = SAVE.loadVar(data, "rounds", 0)
	pot = SAVE.loadVar(data, "pot", 0)
	mood = SAVE.loadVar(data, "mood", "")
