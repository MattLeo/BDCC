extends SceneBase

const CyberImplantDB = preload("res://Modules/CyberneticsModule/CyberImplantDB.gd")

func _init():
	sceneID = "CyberImplantMachineScene"

func _run():
	if(state == ""):
		addCharacter("cyberengineer")
		playAnimation(StageScene.Duo, "stand", {npc="cyberengineer"})
		saynn("The implant machine hums softly, its ring of surgical arms folded up above the reclined chair. Ellis is at the control panel, pretending he isn't nervous.")
		
		var installed = CyberImplantDB.getInstalled()
		var lines = []
		for location in CyberImplantDB.LOCATIONS:
			var text = "nothing"
			if(installed.has(location)):
				text = CyberImplantDB.getImplantName(installed[location])
			lines.append(CyberImplantDB.getLocationName(location)+": "+text)
		saynn("Installed:\n"+Util.join(lines, "\n"))
		
		var implantItems = GM.pc.getInventory().getAllOf("CyberImplant")
		if(implantItems.empty()):
			saynn("[say=cyberengineer]You don't have anything to install. Build something at the workbench first.[/say]")
		
		for item in implantItems:
			var implant = CyberImplantDB.getImplant(item.implantID)
			if(implant.empty()):
				continue
			var location = implant["location"]
			var tooltip = CyberImplantDB.getEffectsText(item.implantID)+". Location: "+CyberImplantDB.getLocationName(location)
			if(installed.has(location)):
				tooltip += ". Replaces your "+CyberImplantDB.getImplantName(installed[location])
			addButton("Install "+implant["name"], tooltip, "install", [item.uniqueID])
		
		for location in CyberImplantDB.LOCATIONS:
			if(installed.has(location)):
				addButton("Remove "+CyberImplantDB.getImplantName(installed[location]), "Have Ellis take it out. You get the implant back", "remove", [location])
		
		addButton("Leave", "Step away from the machine", "endthescene")
	
	if(state == "installed"):
		saynn("You lie back in the chair. Ellis straps your arms down, mutters an apology, and presses a button.")
		
		saynn("The surgical arms unfold around you. There's a cold spray, a sharp pressure, then a long, deep ache as something settles into place. When the arms finally retract, Ellis checks a readout, then checks it again.")
		
		saynn("[say=cyberengineer]Readings are good. It's.. working. You might feel sore for a while.[/say]")
		
		addButton("Continue", "Get up from the chair", "")
	
	if(state == "removed"):
		saynn("Ellis runs the machine in reverse. It's just as unpleasant as going in. Afterwards he hands you the implant, cleaned and sealed in a pouch.")
		
		saynn("[say=cyberengineer]Keep it somewhere safe. Or don't. Your call.[/say]")
		
		addButton("Continue", "Get up from the chair", "")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "install"):
		var item = GM.pc.getInventory().getItemByUniqueID(_args[0])
		if(item == null):
			return
		var implantID = item.implantID
		var implant = CyberImplantDB.getImplant(implantID)
		if(implant.empty()):
			return
		var installed = CyberImplantDB.getInstalled().duplicate()
		var location = implant["location"]
		if(installed.has(location)):
			giveImplantItem(installed[location])
		item.removeXOrDestroy(1)
		installed[location] = implantID
		CyberImplantDB.setInstalled(installed)
		processTime(60 * 60)
		GM.pc.addPain(20)
		addMessage("Installed: "+implant["name"])
		setState("installed")
		return
	
	if(_action == "remove"):
		var installed = CyberImplantDB.getInstalled().duplicate()
		var location = _args[0]
		if(!installed.has(location)):
			return
		giveImplantItem(installed[location])
		addMessage("Removed: "+CyberImplantDB.getImplantName(installed[location]))
		var _ok = installed.erase(location)
		CyberImplantDB.setInstalled(installed)
		processTime(60 * 60)
		GM.pc.addPain(10)
		setState("removed")
		return
	
	setState(_action)

func giveImplantItem(implantID):
	var newItem = GlobalRegistry.createItem("CyberImplant")
	newItem.setImplantID(implantID)
	GM.pc.getInventory().addItem(newItem)
