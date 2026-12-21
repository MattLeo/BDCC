extends SceneBase

# Crafting at the genetics bench.

const CloneLabDB = preload("res://Modules/CloningModule/CloneLabDB.gd")

func _init():
	sceneID = "CloneBenchScene"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("The tiny robotic arms perk up when you step closer. Ellis' instructions are taped to the counter: which tray, which vial, and a small drawing of a sad face next to the step he got wrong the first time.")
		
		var inventory = GM.pc.getInventory()
		var lines = []
		for itemID in CloneLabDB.MATERIAL_NAMES:
			lines.append(CloneLabDB.MATERIAL_NAMES[itemID].capitalize()+": "+str(inventory.getXOfTotal(itemID)))
		for itemID in CloneLabDB.RECIPES:
			lines.append(CloneLabDB.RECIPES[itemID]["name"]+": "+str(inventory.getXOfTotal(itemID)))
		saynn("You have:\n"+Util.join(lines, "\n"))
		
		for itemID in CloneLabDB.RECIPES:
			var recipe = CloneLabDB.RECIPES[itemID]
			var needs = "Needs: "+CloneLabDB.getMaterialsText(recipe["materials"])
			if(CloneLabDB.hasMaterials(recipe["materials"])):
				addButton(recipe["name"], needs, "craft", [itemID])
			else:
				addDisabledButton(recipe["name"], "Not enough materials. "+needs)
		
		if(GM.pc.getInventory().hasXOfTotal("CloneDNAScanner", 1)):
			addButton("Scan a sample", "Use a DNA scanner on one of your samples", "scan")
		else:
			addDisabledButton("Scan a sample", "You need a DNA scanner for this")
		addButton("Leave", "Step away from the bench", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "scan"):
		runScene("CloneScanScene")
		return
	
	if(_action == "craft"):
		var recipe = CloneLabDB.RECIPES[_args[0]]
		if(!CloneLabDB.hasMaterials(recipe["materials"])):
			return
		CloneLabDB.takeMaterials(recipe["materials"])
		var _ok = GM.pc.getInventory().addXOfItemID(_args[0], 1)
		processTime(30 * 60)
		addMessage("You made: "+recipe["name"])
		return
	
	setState(_action)
