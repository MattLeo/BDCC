extends SceneBase

# A feral inmate breaks out of the sealed shaft. Starts the whole questline.

var npcID = ""

func _init():
	sceneID = "CloneBreachScene"

func _reactInit():
	npcID = InmateGenerator.new().generate({NpcGen.Temporary: true}).getID()
	getCharacter(npcID).npcName = "Feral inmate"

func resolveCustomCharacterName(_charID):
	if(_charID == "npc"):
		return npcID

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You're not even done stepping into the mining level when something slams against metal. Once. Twice. It comes from a side passage you've never paid attention to, one with a blast door and a lot of warning signs.")
		
		saynn("The third hit is followed by the shriek of a hinge giving up.")
		
		saynn("Somebody squeezes through the gap. An inmate, or what's left of one. {npc.His} uniform is in shreds and {npc.his} pupils are blown wide, with a faint violet shine to them. {npc.He} {npc.isAre} breathing like {npc.he} just ran a mile.")
		
		addButton("Hey", "Ask if they're okay", "talk")
		addButton("Get ready", "They don't look okay", "talk")
	
	if(state == "talk"):
		addCharacter(npcID)
		playAnimation(StageScene.Duo, "stand", {npc=npcID})
		saynn("[say=pc]Hey. Are you alright?[/say]")
		
		saynn("{npc.His} head snaps towards you. {npc.He} {npc.doesntDont} say anything. {npc.He} just {npc.verbS('look')} you up and down, slowly, like {npc.he} can't decide between tearing you apart and tearing your clothes off.")
		
		saynn("Then {npc.he} {npc.verbS('decide')} on both.")
		
		addButton("Fight", "Defend yourself!", "fight")
	
	if(state == "won"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID, npcAction="defeat"})
		saynn("{npc.He} {npc.verbS('drop')} to {npc.his} knees and {npc.verbS('stay')} there, shaking. For a second the violet shine fades and {npc.he} {npc.verbS('look')} at you with plain, ordinary fear.")
		
		saynn("[say=npc]It's.. so warm down there..[/say]")
		
		addButton("Continue", "See what happens next", "guards")
	
	if(state == "lost"):
		playAnimation(StageScene.Duo, "defeat", {npc=npcID})
		saynn("{npc.He} {npc.verbS('pin')} you against the wall, {npc.his} breath hot on your neck and {npc.his} fingers already hooked into your collar.")
		
		saynn("Then there's a loud crackle and {npc.he} {npc.verbS('go', 'goes')} limp on top of you.")
		
		addButton("Continue", "See what happens next", "guards")
	
	if(state == "guards"):
		removeCharacter(npcID)
		playAnimation(StageScene.Solo, "stand")
		saynn("Four guards in unmarked armor flood the passage. Two of them drag the inmate back behind the blast door. The other two start welding it shut before anyone has even asked you your name. They have done this before.")
		
		saynn("[say=pc]What was wrong with that inmate?[/say]")
		
		saynn("One of the guards finally notices you, and sighs like you've just doubled the paperwork.")
		
		saynn("[sayOther]Gas leak. Makes people see things. You saw things.[/sayOther]")
		
		saynn("[say=pc]I got jumped by one of the things.[/say]")
		
		saynn("[sayOther]Then you were lucky. Back to work, inmate. If I hear about this in the canteen, I'll know where I heard it from.[/sayOther]")
		
		saynn("The welding torch goes out. Behind the door, something scratches at the metal. Then something else joins in.")
		
		addButton("Continue", "That's not a gas leak", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		setModuleFlag("CloningModule", "questStage", 1)
		setModuleFlag("CloningModule", "breachDay", GM.main.getDays())
		addMessage("New quest: The Sealed Shaft")
		endScene()
		return
	
	if(_action == "fight"):
		runScene("FightScene", [npcID], "breachfight")
		return
	
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "breachfight"):
		processTime(10 * 60)
		if(_result[0] == "win"):
			setState("won")
			addExperienceToPlayer(30)
		else:
			setState("lost")

func saveData():
	var data = .saveData()
	data["npcID"] = npcID
	return data

func loadData(data):
	.loadData(data)
	npcID = SAVE.loadVar(data, "npcID", "")
