extends SceneBase

const CyberImplantDB = preload("res://Modules/CyberneticsModule/CyberImplantDB.gd")

func _init():
	sceneID = "CyberImplantMachineScene"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("The implant machine hums softly, its ring of surgical arms folded up above the reclined chair. The control panel has been set to run on its own once someone sits down.")
		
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
			saynn("You don't have anything to install. You need to build something at the workbench first.")
		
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
				addButton("Remove "+CyberImplantDB.getImplantName(installed[location]), "Have the machine take it out. You get the implant back", "remove", [location])
		
		addButton("Leave", "Step away from the machine", "endthescene")
	
	if(state == "installed"):
		saynn("You lie back in the chair. Padded straps close around your arms, and a countdown ticks away on the control panel.")
		
		saynn("The surgical arms unfold around you. There's a cold spray, a sharp pressure, then a long, deep ache as something settles into place. When the arms finally retract, the panel runs through a list of checks and marks every one of them green. The straps let go. You will be sore for a while, but it's working.")
		
		addButton("Continue", "Get up from the chair", "")
	
	if(state == "removed"):
		saynn("The machine runs the whole procedure in reverse. It's just as unpleasant as going in. Afterwards a small tray slides out of the panel with the implant on it, cleaned and sealed in a pouch.")
		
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
