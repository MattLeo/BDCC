extends SceneBase

# Reading and searching the alien archive.

const CloneLabDB = preload("res://Modules/CloningModule/CloneLabDB.gd")

var logID = ""

func _init():
	sceneID = "CloneArchiveScene"

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		saynn("You sit down at the oversized reading desk and hook up the datapad. The translator marks everything it can't recover with a row of symbols. There are a lot of rows.")
		
		if(CloneLabDB.getNextSearchLog() == ""):
			addDisabledButton("Search", "The rest of the plates are too damaged to read")
		elif(GM.pc.getStamina() < 20):
			addDisabledButton("Search", "You're too tired to stare at glowing plates right now")
		else:
			addButtonUnlessLate("Search", "Spend a few hours looking for another readable plate", "search")
		for id in CloneLabDB.LOGS:
			if(CloneLabDB.hasLog(id)):
				addButton(CloneLabDB.LOGS[id]["title"].split(":")[0], CloneLabDB.LOGS[id]["title"], "read", [id])
		addButton("Leave", "Enough reading", "endthescene")
	
	if(state == "read"):
		var entry = CloneLabDB.LOGS[logID]
		saynn("[b]"+entry["title"]+"[/b]")
		
		saynn("[i]"+entry["text"]+"[/i]")
		
		addButton("Back", "Put the plate back", "")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "search"):
		logID = CloneLabDB.getNextSearchLog()
		CloneLabDB.addLog(logID)
		processTime(3 * 60 * 60)
		GM.pc.addStamina(-20)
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
