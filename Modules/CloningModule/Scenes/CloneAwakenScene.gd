extends SceneBase

# A finished clone leaves the vat and the player decides where they go.
# Args: [] to open the vat, or [characterID] to change Ellis' living place.

const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")

var npcID = ""
var isEllis = false
var mind = CloneDNA.MIND_ORIGINAL
var isMoving = false

func _init():
	sceneID = "CloneAwakenScene"

func _initScene(_args = []):
	if(_args.size() > 0):
		npcID = _args[0]
		isEllis = true
		isMoving = true
		mind = getModuleFlag("CloningModule", "ellisMind", CloneDNA.MIND_ORIGINAL)
		state = "choose"

func _reactInit():
	if(!isMoving):
		var vat = CloneDNA.getVat()
		isEllis = vat["profile"]["isEllis"]
		mind = vat["edits"].get("mind", CloneDNA.MIND_ORIGINAL)
		npcID = CloneDNA.createClone(vat["profile"], vat["edits"]).getID()
		CloneDNA.clearVat()
		increaseModuleFlag("CloningModule", "clonesGrown")
		if(isEllis):
			setModuleFlag("CloningModule", "ellisCloneID", npcID)
			setModuleFlag("CloningModule", "ellisMind", mind)
			setModuleFlag("CloningModule", "ellisPlace", "lab")
			setModuleFlag("CloningModule", "ellisIntimate", false)
			keepInLab()
			if(getModuleFlag("CloningModule", "questStage", 0) < 8):
				setModuleFlag("CloningModule", "questStage", 8)
				addExperienceToPlayer(150)
	addCharacter(npcID)

func resolveCustomCharacterName(_charID):
	if(_charID == "npc" || _charID == "ellis"):
		return npcID

func _run():
	if(state == ""):
		playAnimation(StageScene.Cryopod, "idle", {pc=npcID})
		saynn("You press your palm against the control pillar. The gel drains away with a long sigh, and the glass folds back like petals.")
		
		saynn("{npc.name} {npc.verbS('take')} a breath. It's a deep, greedy one, the kind you take after a very long dive.")
		
		addButton("Catch them", "Help them out", "wake")
	
	if(state == "wake"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID, npcAction="kneel"})
		if(isEllis):
			saynn("You catch {npc.him} before {npc.he} {npc.verbS('hit')} the floor, for the second time. This time, {npc.he} {npc.verbS('grab')} hold of your arm. {npc.He} {npc.verbS('stare')} at {npc.his} hand on your sleeve. Then at {npc.his} side, where there isn't even a scar.")
			
			saynn("[say=npc]..It worked. Statistically, that's very annoying. I had already made peace with the other number.[/say]")
			
			saynn("[say=pc]Welcome back, Ellis.[/say]")
			
			if(mind == CloneDNA.MIND_DEVOTED):
				saynn("{npc.He} {npc.verbS('look')} up at you and {npc.doesntDont} look away again. Whatever {npc.he} used to be so afraid of when it came to people, you aren't a part of it anymore.")
				
				saynn("[say=npc]You turned to the last page. I can tell. It's.. quiet in here. I used to have an argument with myself about every sentence.[/say]")
				
				saynn("[say=npc]Tell me what you need me to do. Please. I think I'd like that very much.[/say]")
			elif(mind == CloneDNA.MIND_OPEN):
				saynn("{npc.He} {npc.verbS('laugh')}. It's a rusty, surprised little sound, and you realize that you've never heard it before.")
				
				saynn("[say=npc]You changed something. The part that made me count the exits. I wondered who I'd be without that.[/say]")
				
				saynn("[say=npc]I remember the floor. I remember you not leaving. I'd like to say something normal now, but I'm going to hug you instead, if that's alright.[/say]")
				
				saynn("It's alright.")
			else:
				saynn("[say=npc]You.. you can let go now. I'm fine. I'm just wet.[/say]")
				
				saynn("{npc.He} {npc.doesntDont} let go either.")
				
				saynn("[say=npc]Thank you. For not changing anything.[/say]")
			
			if(getModuleFlag("CloningModule", "clonesGrown", 1) <= 1):
				saynn("Once {npc.he} {npc.isAre} dry, {npc.he} {npc.verbS('scroll')} through {npc.his} own notes and {npc.verbS('correct')} two typos.")
				
				saynn("[say=npc]This will work on anybody. You'd need a scanner from the bench, and a sample. Biological. Cum, or.. the other ones. Please don't make me list them. Then you pick a profile, change what you want to, and wait for five days.[/say]")
		else:
			saynn("You catch {npc.him} as {npc.he} {npc.verbS('stumble')} out of the vat. {npc.He} {npc.verbS('blink')} at the light, at the dead vines, and at you.")
			
			if(mind == CloneDNA.MIND_DEVOTED):
				saynn("[say=npc]I know who I am. I remember everything. It's just that you're in the middle of it now, and I don't think you used to be.[/say]")
				
				saynn("{npc.He} {npc.verbS('sink')} to {npc.his} knees, like it's the most natural thing in the world, and {npc.verbS('wait')}.")
			elif(mind == CloneDNA.MIND_OPEN):
				saynn("[say=npc]Hey. I had the strangest dream. I was two people, and then I was just the one who's here.[/say]")
				
				saynn("{npc.He} {npc.verbS('stretch', 'stretches')} and {npc.verbS('smile')} at you. {npc.He} {npc.verbS('seem')} to be taking it very well.")
			else:
				saynn("[say=npc]Where the hell am I? I was.. no. I wasn't, was I? What did you do?[/say]")
				
				saynn("It takes a while to explain. {npc.He} {npc.verbS('listen')} to all of it, and then {npc.verbS('ask')} you to explain it again.")
		
		addButton("Continue", "What now?", "choose")
	
	if(state == "choose"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID})
		if(isEllis):
			saynn("[say=npc]Officially, I'm dead. So I need to be somewhere. Or someone.[/say]")
		else:
			saynn("There are now two of {npc.name} in the world, and only one of them has a file. It's not hard to add a line to the inmate registry with Ellis' datapad. The question is what it's going to say.")
		
		if(isEllis):
			addButton("Stay in the lab", "They can live here and keep the place running", "stay")
			if(mind == CloneDNA.MIND_ORIGINAL):
				addDisabledButton("Slave", "This is still the same Ellis who died for you. You can't do that to them")
			else:
				addSlaveButton()
		else:
			addSlaveButton()
		addButton("General inmate", "Release them with an orange uniform", "release", [InmateType.General])
		addButton("High security", "Release them with a red uniform", "release", [InmateType.HighSec])
		addButton("Lilac", "Release them with a lilac uniform", "release", [InmateType.SexDeviant])
	
	if(state == "slavetype"):
		saynn("What kind of slave do you want {npc.him} to be?")
		
		for slaveTypeID in GlobalRegistry.getSlaveTypes():
			var theSlaveType = GlobalRegistry.getSlaveType(slaveTypeID)
			if(!theSlaveType.canEnslaveAs()):
				continue
			if(!theSlaveType.canTeach(getCharacter(npcID))):
				addDisabledButton(theSlaveType.getVisibleName(), "Incompatible with this slave")
				continue
			addButton(theSlaveType.getVisibleName(), theSlaveType.getVisibleDesc(), "enslave", [slaveTypeID])
		addButton("Back", "Choose something else", "choose")
	
	if(state == "stay"):
		saynn("[say=npc]Good. I was hoping you'd say that. The filters in here are a disgrace.[/say]")
		
		saynn("By the time you've turned around, {npc.he} {npc.verbS('has', 'have')} already found a screwdriver.")
		
		addButton("Continue", "Leave them to it", "endthescene")
	
	if(state == "released"):
		saynn("You find {npc.him} a uniform and a collar, and walk {npc.him} up through the shaft while going over the story: transferred last night, lost paperwork, doesn't want to talk about it. In this prison, nobody is going to ask twice.")
		
		saynn("At the main hall {npc.he} {npc.verbS('look')} around, {npc.verbS('take')} a deep breath and {npc.verbS('walk')} off into the crowd. You will probably run into {npc.him} again.")
		
		addButton("Continue", "One more face in the crowd", "endthescene")
	
	if(state == "enslaved"):
		playAnimation(StageScene.Duo, "stand", {npc=npcID, npcAction="kneel"})
		if(mind == CloneDNA.MIND_DEVOTED):
			saynn("You close a collar around {npc.his} neck. {npc.He} {npc.verbS('lift')} {npc.his} chin to make it easier for you.")
			
			saynn("[say=npc]I'm yours. I think I was yours before I was awake.[/say]")
			
			addButton("Take them home", "Bring them to your cell", "endthescene")
			if(!isEllis):
				addButtonWithChecks("Test them", "Find out how far this goes", "slot", [], [[ButtonChecks.CanStartSex]])
		else:
			saynn("You close a collar around {npc.his} neck. {npc.He} {npc.verbS('reach', 'reaches')} up to touch it, and you can watch {npc.him} go through everything that {npc.he} {npc.verbS('remember')}, looking for the part where {npc.he} agreed to this.")
			
			saynn("[say=npc]You made me for this?[/say]")
			
			addButton("Take them home", "Bring them to your cell", "endthescene")

func addSlaveButton():
	if(CloneDNA.canEnslave()):
		addButton("Slave", "Keep them in your cell as your slave", "slavetype")
	else:
		addDisabledButton("Slave", "You don't have enough space for a slave in your cell")

# Ellis' clone lives in the lab, so nobody should run into them elsewhere
func keepInLab():
	var clone = getCharacter(npcID)
	clone.npcDefaultEquipment = ["EngineerClothes"]
	clone.resetEquipment()
	setHidden(true)

func setHidden(hidden:bool):
	var clone = getCharacter(npcID)
	clone.extraSettings.excludeEncounters = hidden
	clone.extraSettings.disableMeet = hidden

func setPlace(place:String):
	setHidden(place == "lab")
	if(isEllis):
		setModuleFlag("CloningModule", "ellisPlace", place)

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "stay"):
		setPlace("lab")
	
	if(_action == "release"):
		setPlace("inmate")
		CloneDNA.releaseAsInmate(getCharacter(npcID), _args[0])
		processTime(30 * 60)
		setState("released")
		return
	
	if(_action == "enslave"):
		if(!CloneDNA.canEnslave()):
			setState("choose")
			return
		setPlace("slave")
		CloneDNA.enslave(getCharacter(npcID), _args[0], mind)
		setState("enslaved")
		return
	
	if(_action == "slot"):
		var clone = getCharacter(npcID)
		var variants = []
		if(clone.hasPenis()):
			variants.append("penis")
		if(clone.hasVagina()):
			variants.append("vagina")
		runScene("CloneAdultSlotScene", ["clone_obedience", {"npc": npcID}, variants], "cloneslot")
		return
	
	setState(_action)

func _react_scene_end(_tag, _result):
	if(_tag == "cloneslot"):
		endScene()

func saveData():
	var data = .saveData()
	data["npcID"] = npcID
	data["isEllis"] = isEllis
	data["mind"] = mind
	data["isMoving"] = isMoving
	return data

func loadData(data):
	.loadData(data)
	npcID = SAVE.loadVar(data, "npcID", "")
	isEllis = SAVE.loadVar(data, "isEllis", false)
	mind = SAVE.loadVar(data, "mind", CloneDNA.MIND_ORIGINAL)
	isMoving = SAVE.loadVar(data, "isMoving", false)
