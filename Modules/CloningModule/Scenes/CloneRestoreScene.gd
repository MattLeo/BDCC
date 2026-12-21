extends SceneBase

# One day of work on a bio-lab section. Args: [sectionID]

const CloneLabDB = preload("res://Modules/CloningModule/CloneLabDB.gd")
const STAMINA_COST = 40

var sectionID = ""

func _init():
	sceneID = "CloneRestoreScene"

func _initScene(_args = []):
	sectionID = _args[0]

func _run():
	var section = CloneLabDB.SECTIONS[sectionID]
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You flip through Ellis' notes until you find the pages about the "+section["name"].to_lower()+". His handwriting gets smaller the more excited he is. Here it's barely readable.")
		
		if(CloneLabDB.getSteps(sectionID) > 0):
			saynn("You already have everything you need. It just needs more work.")
			addButton("Work", "Spend a few hours on it", "work")
		elif(CloneLabDB.hasMaterials(section["materials"])):
			saynn("Needed materials: "+CloneLabDB.getMaterialsText(section["materials"])+". You have all of it with you.")
			addButton("Work", "Use the materials and spend a few hours on it", "work")
		else:
			saynn("Needed materials: "+CloneLabDB.getMaterialsText(section["materials"])+". You don't have enough. The cybernetics lab's records room and the mines are still good places to look.")
			addDisabledButton("Work", "Not enough materials")
		addButton("Leave", "Not now", "endthescene")
	
	if(state == "worked"):
		saynn(section["work"])
		
		if(CloneLabDB.isRestored(sectionID)):
			saynn(section["done"])
		else:
			saynn("It's not finished yet, but you can't see straight anymore. You'll have to come back tomorrow.")
		
		if(CloneLabDB.isRestored(sectionID)):
			addButton("Data log", "Something shows up on the datapad", "log")
		else:
			addButton("Continue", "Enough for today", "endthescene")
	
	if(state == "log"):
		var entry = CloneLabDB.LOGS[section["log"]]
		saynn("With the section powered up, the datapad picks up a stray piece of data and does its best to translate it.")
		
		saynn("[b]"+entry["title"]+"[/b]")
		
		saynn("[i]"+entry["text"]+"[/i]")
		
		addButton("Continue", "Think about it", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "work"):
		var section = CloneLabDB.SECTIONS[sectionID]
		var steps = CloneLabDB.getSteps(sectionID)
		if(steps == 0):
			CloneLabDB.takeMaterials(section["materials"])
		var restored = getModuleFlag("CloningModule", "restoredSections", {}).duplicate()
		restored[sectionID] = steps + 1
		setModuleFlag("CloningModule", "restoredSections", restored)
		setModuleFlag("CloningModule", "lastRestoreDay", GM.main.getDays())
		processTime(3 * 60 * 60)
		GM.pc.addStamina(-STAMINA_COST)
		addExperienceToPlayer(20)
		if(CloneLabDB.isRestored(sectionID)):
			CloneLabDB.addLog(section["log"])
			addMessage(section["name"]+" restored")
			if(sectionID == "chamber"):
				setModuleFlag("CloningModule", "questStage", 7)
				var _ok = GM.pc.getInventory().addXOfItemID("CloneGrowthMedium", 1)
				addMessage("You found a sealed canister of growth medium")
		setState("worked")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["sectionID"] = sectionID
	return data

func loadData(data):
	.loadData(data)
	sectionID = SAVE.loadVar(data, "sectionID", "power")
