extends SceneBase

# Listening to the voices in the echo archive.

const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")

var logID = ""

func _init():
	sceneID = "AiwArchiveScene"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You walk along the niches and let your fingers trail over the crystals. Most of them only give you a crackle, or half a breath.")
		
		if(AiwWingDB.getNextSearchLog() == ""):
			addDisabledButton("Ask Index", "Index has found everything that can still be heard")
		elif(!AiwWingDB.hasPersona("index")):
			addDisabledButton("Search", "There are thousands of them. You'd need somebody who knows their way around, and the embedding cradle could wake one")
		else:
			addButtonUnlessLate("Ask Index", "Spend a few hours going through the voices together", "search")
		for id in AiwWingDB.LOGS:
			if(AiwWingDB.hasLog(id)):
				addButton(AiwWingDB.LOGS[id]["title"].split(":")[0], AiwWingDB.LOGS[id]["title"], "read", [id])
		addButton("Leave", "Let them rest", "endthescene")
	
	if(state == "read"):
		var entry = AiwWingDB.LOGS[logID]
		saynn("[b]"+entry["title"]+"[/b]")
		
		saynn("[i]"+entry["text"]+"[/i]")
		
		addButton("Back", "Put the crystal back", "")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "search"):
		logID = AiwWingDB.getNextSearchLog()
		AiwWingDB.addLog(logID)
		processTime(3 * 60 * 60)
		addExperienceToPlayer(15)
		setState("read")
		return
	
	if(_action == "read"):
		logID = _args[0]
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["logID"] = logID
	return data

func loadData(data):
	.loadData(data)
	logID = SAVE.loadVar(data, "logID", "")
