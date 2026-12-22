extends SceneBase

# The body forge: designing Keeper's body, and changing it later on.

const AiwBody = preload("res://Modules/AIWingModule/AiwBody.gd")
const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")

var design = {}
var optionID = ""
var previewID = ""

func _init():
	sceneID = "AiwForgeScene"

func _reactInit():
	design = AiwBody.getDesign()
	rebuildPreview()

func isAwake() -> bool:
	return getModule("AIWingModule").hasAndroid()

func getMaterials() -> Dictionary:
	return AiwBody.CHANGE_MATERIALS if isAwake() else AiwBody.BUILD_MATERIALS

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand", {pc=previewID})
		if(isAwake()):
			saynn("The forge shows you a slowly turning projection of "+getCharacter(getModule("AIWingModule").getAndroidID()).getName()+"'s body. Anything about it can be rebuilt.")
		else:
			saynn("The forge paints a slowly turning projection of a body into the air. The small eye in the wall doesn't blink once.")
			
			saynn("[say=aiwring]I've had four thousand years to think about it, and I still can't decide. I like yours. I like most of them. You choose. I trust your taste, and I can always complain later.[/say]")
		
		sayn("Name: "+design["name"])
		for option in AiwBody.OPTIONS_LIST:
			if(option[0] == "penisSize" && design["penis"] == ""):
				continue
			sayn(option[1]+": "+AiwBody.getValueName(option[0], design))
		sayn("")
		saynn("Needed materials: "+AiwWingDB.getMaterialsText(getMaterials()))
		
		var actionName = "Apply changes" if isAwake() else "Build body"
		if(!AiwWingDB.hasMaterials(getMaterials())):
			addDisabledButton(actionName, "You don't have enough materials")
		elif(isAwake()):
			addButton(actionName, "Rebuild the body this way", "apply")
		else:
			addButtonUnlessLate(actionName, "Build this body and move Keeper into it", "build")
		addButton("Name", "Change the name", "name")
		for option in AiwBody.OPTIONS_LIST:
			if(option[0] == "penisSize" && design["penis"] == ""):
				addDisabledButton(option[1], "There's nothing to resize")
			else:
				addButton(option[1], "Currently: "+AiwBody.getValueName(option[0], design), "option", [option[0]])
		addButton("Reset", "Go back to how it was", "reset")
		addButton("Leave", "Step away from the forge", "endthescene")
	
	if(state == "option"):
		playAnimation(StageScene.Solo, "stand", {pc=previewID})
		saynn(AiwBody.getOptionName(optionID)+". Currently: "+AiwBody.getValueName(optionID, design)+".")
		
		for value in AiwBody.OPTION_VALUES[optionID]:
			addButton(value[1], "Pick this", "setoption", [value[0]])
		addButton("Back", "Don't change anything", "")
	
	if(state == "name"):
		saynn("Enter the new name:")
		addTextbox("aiw_name")
		addButton("Confirm", "Use this name", "setname")
		addButton("Back", "Keep the current one", "")
	
	if(state == "applied"):
		playAnimation(StageScene.Solo, "stand", {pc=getModule("AIWingModule").getAndroidID()})
		saynn("The frame closes, hums for a while and opens again. {ai.name} steps out, looks at both of {ai.his} hands, front and back, and does a small, experimental hop.")
		
		saynn("[say=ai]Still me. That never stops being nice to check.[/say]")
		
		addButton("Continue", "Looking good", "endthescene")

func resolveCustomCharacterName(_charID):
	if(_charID == "ai"):
		return getModule("AIWingModule").getAndroidID()

func rebuildPreview():
	if(previewID == "" || getCharacter(previewID) == null):
		previewID = AiwBody.createAndroid(design, "aiwpreview").getID()
	else:
		AiwBody.applyDesign(getCharacter(previewID), design)

func removePreview():
	if(previewID != "" && getCharacter(previewID) != null):
		GM.main.removeDynamicCharacter(previewID)
	previewID = ""

func _react(_action: String, _args):
	if(_action == "endthescene"):
		removePreview()
		endScene()
		return
	
	if(_action == "option"):
		optionID = _args[0]
	
	if(_action in ["setoption", "setname", "reset"]):
		if(_action == "setoption"):
			design[optionID] = _args[0]
		elif(_action == "reset"):
			design = AiwBody.getDesign()
		else:
			var newName = str(getTextboxData("aiw_name")).strip_edges()
			for symbol in ["[", "]", "{", "}"]:
				newName = newName.replace(symbol, "")
			if(newName != ""):
				design["name"] = newName.substr(0, 40)
		rebuildPreview()
		setState("")
		return
	
	if(_action == "apply"):
		AiwWingDB.takeMaterials(getMaterials())
		AiwBody.saveDesign(design)
		AiwBody.applyDesign(getCharacter(getModule("AIWingModule").getAndroidID()), design)
		processTime(60 * 60)
		removePreview()
		setState("applied")
		return
	
	if(_action == "build"):
		AiwWingDB.takeMaterials(getMaterials())
		AiwBody.saveDesign(design)
		processTime(3 * 60 * 60)
		removePreview()
		endScene()
		runScene("AiwAwakenScene")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["design"] = design
	data["optionID"] = optionID
	data["previewID"] = previewID
	return data

func loadData(data):
	.loadData(data)
	design = SAVE.loadVar(data, "design", {})
	optionID = SAVE.loadVar(data, "optionID", "")
	previewID = SAVE.loadVar(data, "previewID", "")
