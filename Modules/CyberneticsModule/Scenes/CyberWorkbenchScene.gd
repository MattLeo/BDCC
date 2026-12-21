extends SceneBase

const CyberImplantDB = preload("res://Modules/CyberneticsModule/CyberImplantDB.gd")

func _init():
	sceneID = "CyberWorkbenchScene"

func hasMaterials(recipe:Dictionary) -> bool:
	var inventory = GM.pc.getInventory()
	for itemID in recipe:
		if(inventory.getXOfTotal(itemID) < recipe[itemID]):
			return false
	return true

func takeMaterials(recipe:Dictionary):
	var inventory = GM.pc.getInventory()
	for itemID in recipe:
		var need:int = recipe[itemID]
		while(need > 0):
			var item = inventory.getFirstOf(itemID)
			if(item == null):
				break
			var take:int = Util.mini(item.amount, need)
			item.removeXOrDestroy(take)
			need -= take

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You step up to one of the fabrication benches and tap its screen awake. It brings up a list of translated schematics, each with neat handwritten notes taped next to it explaining which button does what.")
		
		var inventory = GM.pc.getInventory()
		var lines = []
		for itemID in CyberImplantDB.MATERIAL_NAMES:
			lines.append(CyberImplantDB.MATERIAL_NAMES[itemID].capitalize()+": "+str(inventory.getXOfTotal(itemID)))
		saynn("Your materials:\n"+Util.join(lines, "\n"))
		
		saynn("The robotic arms over the bench twitch and unfold, waiting for you to pick something. They handle the fine work. You just have to feed them parts and hold things still.")
		
		for implantID in CyberImplantDB.getImplantIDs():
			var implant = CyberImplantDB.getImplant(implantID)
			var tooltip = CyberImplantDB.getEffectsText(implantID)+". Needs: "+CyberImplantDB.getRecipeText(implantID)
			if(hasMaterials(implant["recipe"])):
				addButton(implant["name"], tooltip, "craft", [implantID])
			else:
				addDisabledButton(implant["name"], "Not enough materials. "+tooltip)
		
		addButton("Leave", "Step away from the bench", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "craft"):
		var implantID = _args[0]
		var implant = CyberImplantDB.getImplant(implantID)
		if(implant.empty() || !hasMaterials(implant["recipe"])):
			return
		takeMaterials(implant["recipe"])
		var newItem = GlobalRegistry.createItem("CyberImplant")
		newItem.setImplantID(implantID)
		GM.pc.getInventory().addItem(newItem)
		processTime(60 * 60)
		addMessage("You built: "+implant["name"]+". It's in your inventory, ready to be installed.")
		return
	
	setState(_action)
