extends SceneBase

# One day of work on a section of the third wing. Args: [sectionID]

const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")
const STAMINA_COST = 40

var sectionID = ""

func _init():
	sceneID = "AiwRestoreScene"

func _initScene(_args = []):
	sectionID = _args[0]

func _run():
	var section = AiwWingDB.SECTIONS[sectionID]
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("The small eye in the wall panel lights up as you walk in.")
		
		saynn("[say=aiwring]I'm here. Well. I'm everywhere. But I'm paying attention here.[/say]")
		
		if(AiwWingDB.getSteps(sectionID) > 0):
			saynn("You already have everything you need. It just needs more work.")
			addButton("Work", "Spend a few hours on it", "work")
		elif(AiwWingDB.hasMaterials(section["materials"])):
			saynn("Needed materials: "+AiwWingDB.getMaterialsText(section["materials"])+". You have all of it with you.")
			addButton("Work", "Use the materials and spend a few hours on it", "work")
		else:
			saynn("Needed materials: "+AiwWingDB.getMaterialsText(section["materials"])+". You don't have enough. The cybernetics lab's records room and the mines are still good places to look.")
			addDisabledButton("Work", "Not enough materials")
		addButton("Leave", "Not now", "endthescene")
	
	if(state == "worked"):
		saynn(section["work"])
		
		saynn("[say=aiwring]"+section["voice"]+"[/say]")
		
		if(AiwWingDB.isRestored(sectionID)):
			saynn(section["done"])
			addButton("Voice", "Something in the archive has started to play", "log")
		else:
			saynn("It's not finished yet, but you can't see straight anymore. You'll have to come back tomorrow.")
			addButton("Continue", "Enough for today", "endthescene")
	
	if(state == "log"):
		var entry = AiwWingDB.LOGS[section["log"]]
		saynn("With the section powered up, one of the crystals in the archive wakes up as well. The voice is low and warm, and the datapad translates along as well as it can.")
		
		saynn("[b]"+entry["title"]+"[/b]")
		
		saynn("[i]"+entry["text"]+"[/i]")
		
		if(sectionID == "forge"):
			saynn("The lights in the room have gone very dim. Keeper has heard it too.")
			
			saynn("[say=aiwring]..I'd like to stop waiting for a vote now.[/say]")
		
		addButton("Continue", "Think about it", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "work"):
		var section = AiwWingDB.SECTIONS[sectionID]
		var steps = AiwWingDB.getSteps(sectionID)
		if(steps == 0):
			AiwWingDB.takeMaterials(section["materials"])
		var restored = getModuleFlag("AIWingModule", "restoredSections", {}).duplicate()
		restored[sectionID] = steps + 1
		setModuleFlag("AIWingModule", "restoredSections", restored)
		setModuleFlag("AIWingModule", "lastRestoreDay", GM.main.getDays())
		processTime(3 * 60 * 60)
		GM.pc.addStamina(-STAMINA_COST)
		addExperienceToPlayer(20)
		if(AiwWingDB.isRestored(sectionID)):
			AiwWingDB.addLog(section["log"])
			addMessage(section["name"]+" restored")
			if(AiwWingDB.getRestoredAmount() >= AiwWingDB.SECTIONS.size()):
				var module = getModule("AIWingModule")
				module.setStage(module.STAGE_BODY)
		setState("worked")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["sectionID"] = sectionID
	return data

func loadData(data):
	.loadData(data)
	sectionID = SAVE.loadVar(data, "sectionID", "loom")
