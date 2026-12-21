extends SceneBase

func _init():
	sceneID = "CyberSalvageScene"

func _run():
	if(state == ""):
		saynn("You start digging through the lab's abandoned rooms, prying open cabinets and pulling apart broken machines for anything you could use at the workbench.")
		
		addButton("Salvage", "Spend a couple of hours salvaging", "salvage")
		addButton("Leave", "Maybe later", "endthescene")
	
	if(state == "salvaged"):
		saynn("A couple of hours later, you're covered in dust and have a small pile of parts to show for it.")
		
		addButton("Continue", "Good haul", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "salvage"):
		processTime(2 * 60 * 60)
		GM.pc.addStamina(-20)
		setModuleFlag("CyberneticsModule", "lastSalvageDay", GM.main.getDays())
		var inventory = GM.pc.getInventory()
		var scrap = RNG.randi_range(2, 3)
		var _ok = inventory.addXOfItemID("CyberScrapAlloy", scrap)
		addMessage("Found "+str(scrap)+" scrap alloy")
		if(RNG.chance(60)):
			_ok = inventory.addXOfItemID("CyberCircuitBoard", 1)
			addMessage("Found a circuit board")
		if(RNG.chance(35)):
			_ok = inventory.addXOfItemID("CyberPowerCell", 1)
			addMessage("Found a power cell")
		if(RNG.chance(35)):
			_ok = inventory.addXOfItemID("CyberBioGel", 1)
			addMessage("Found a vial of bio-gel")
		setState("salvaged")
		return
	
	setState(_action)
