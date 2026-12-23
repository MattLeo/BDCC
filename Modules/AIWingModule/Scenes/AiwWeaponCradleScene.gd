extends SceneBase

# Making the sentient weapon at the embedding cradle: weave a mind, put it into
# the weapon, swap minds, rename them, or rebuild a weapon that got lost.

const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")
const AiwWeaponDB = preload("res://Modules/AIWingModule/AiwWeaponDB.gd")

var mindID = ""

func _init():
	sceneID = "AiwWeaponCradleScene"

# Keeper talks from the walls until the android body is built
func getKeeperID() -> String:
	var module = getModule("AIWingModule")
	return module.getAndroidID() if module.hasAndroid() else "aiwring"

func sayLines(lines:Array):
	for line in lines:
		if(line.begins_with(">")):
			saynn("[say=aiwweapon]"+line.substr(1)+"[/say]")
		else:
			saynn(line)

func _run():
	var activeID = AiwWeaponDB.getActiveID()
	
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		if(!AiwWeaponDB.hasBody()):
			saynn("There's a drawing pressed into the wall above the pit: a baton with a hollow in the grip, just big enough for a bead of glass. The metal arms could make one, if you brought them the parts. You'd only have to decide who should live in it.")
			
			saynn("[say="+getKeeperID()+"]They used to give minds to doors and lamps. This one was going to be carried. Think about who you pick. You'll be spending a lot of time together.[/say]")
		elif(AiwWeaponDB.isBodyLost()):
			saynn("The weapon is gone, but its mind isn't. A thread of light still runs from the cradle to the bead in the tray, and "+AiwWeaponDB.getName(activeID)+" is at the other end of it, waiting for something to live in.")
		else:
			saynn("The weapon's grip opens under the metal arms like a flower. "+AiwWeaponDB.getName(activeID)+" is in it right now. The beads of any other minds you've woven stay asleep in the tray, and keep their bond with you.")
		
		for id in AiwWeaponDB.MINDS:
			var mind = AiwWeaponDB.MINDS[id]
			var info = mind["desc"]+" "+mind["interaction"]
			if(AiwWeaponDB.hasMind(id)):
				if(id == activeID):
					addDisabledButton(AiwWeaponDB.getName(id), "Already in the weapon")
				else:
					addButton(AiwWeaponDB.getName(id), "Put this mind into the weapon. "+info, "swap", [id])
			else:
				addButton(mind["name"], info, "preview", [id])
		
		if(AiwWeaponDB.isBodyLost()):
			addButton("Rebuild", "Make a new body for it. It doesn't cost anything", "rebuild")
		if(activeID != ""):
			addButton("Rename", "Give "+AiwWeaponDB.getName(activeID)+" another name", "name")
		addButton("Leave", "Step away from the cradle", "endthescene")
	
	if(state == "preview"):
		var mind = AiwWeaponDB.MINDS[mindID]
		var cost = AiwWeaponDB.getCost(mindID)
		saynn("[b]"+mind["name"]+"[/b]")
		saynn(mind["desc"])
		saynn(mind["interaction"])
		saynn("Needs: "+AiwWingDB.getMaterialsText(cost))
		if(AiwWingDB.hasMaterials(cost)):
			addButton("Weave it", "Wake this mind and put it into the weapon", "wake")
		else:
			addDisabledButton("Weave it", "You don't have enough materials")
		addButton("Back", "Think about it some more", "")
	
	if(state == "woken"):
		sayLines(AiwWeaponDB.MINDS[mindID]["woken"])
		saynn("[b]It's in your inventory now. You can use it in fights, and talk to it by picking it in your inventory.[/b]")
		addButton("Name it", "Pick a name for it", "name")
		addButton("Keep the name", "It calls itself "+AiwWeaponDB.getName(mindID), "")
	
	if(state == "swapped"):
		saynn("The metal arms lift one bead out and set another one in. The light in the grip changes its color.")
		saynn("You're holding "+AiwWeaponDB.getName(activeID)+" now.")
		addButton("Continue", "Good to see you again", "")
	
	if(state == "rebuilt"):
		saynn("The metal arms fold a new baton out of scraps from the pit, close it around the bead and hand it to you, grip first.")
		saynn("[say=aiwweapon]..that was unpleasant. Let's not do that again.[/say]")
		addButton("Continue", "Welcome back", "")
	
	if(state == "name"):
		saynn("Enter the new name:")
		addTextbox("aiw_weapon_name")
		addButton("Confirm", "Use this name", "setname")
		addButton("Back", "Keep the current one", "")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "preview"):
		mindID = _args[0]
	
	if(_action == "wake"):
		var hadBody = AiwWeaponDB.hasBody()
		AiwWingDB.takeMaterials(AiwWeaponDB.getCost(mindID))
		AiwWeaponDB.addMind(mindID)
		AiwWeaponDB.setActiveID(mindID)
		if(!hadBody || AiwWeaponDB.isBodyLost()):
			AiwWeaponDB.giveBody()
		processTime(60 * 60)
		addExperienceToPlayer(30)
		setState("woken")
		return
	
	if(_action == "swap"):
		AiwWeaponDB.setActiveID(_args[0])
		processTime(10 * 60)
		setState("swapped")
		return
	
	if(_action == "rebuild"):
		AiwWeaponDB.giveBody()
		processTime(60 * 60)
		setState("rebuilt")
		return
	
	if(_action == "setname"):
		var newName = str(getTextboxData("aiw_weapon_name")).strip_edges()
		for symbol in ["[", "]", "{", "}"]:
			newName = newName.replace(symbol, "")
		if(newName != ""):
			AiwWeaponDB.setValue(AiwWeaponDB.getActiveID(), "name", newName.substr(0, 40))
		setState("")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["mindID"] = mindID
	return data

func loadData(data):
	.loadData(data)
	mindID = SAVE.loadVar(data, "mindID", "")
