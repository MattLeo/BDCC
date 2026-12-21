extends SceneBase

# The cloning chamber: pick a profile, edit it, start the vat, open the vat.

const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")
const CloningMod = preload("res://Modules/CloningModule/Module.gd")
const EDIT_IDS = ["penis", "penisSize", "vagina", "breasts", "thickness", "femininity", "hair", "mind"]

var profileID = ""
var edits = {}
var editID = ""
var previewID = ""

func _init():
	sceneID = "CloneChamberScene"

func resolveCustomCharacterName(_charID):
	if(_charID == "npc"):
		return previewID

func hasPenis() -> bool:
	return getCharacter(previewID).hasPenis()

func _run():
	if(state == ""):
		playAnimation(StageScene.Solo, "stand")
		var vat = CloneDNA.getVat()
		if(!vat.empty()):
			var cloneName = vat["edits"].get("name", vat["profile"]["name"])
			var daysLeft = CloneDNA.getVatDaysLeft(CloningMod.GROW_DAYS)
			if(daysLeft > 0):
				var grown = CloningMod.GROW_DAYS - daysLeft
				if(grown <= 1):
					saynn("The vat is cloudy. Inside, a tangle of pale threads is weaving itself around something, layer by layer, like a photograph slowly being developed.")
				elif(grown <= 3):
					saynn("There's a full-sized adult body in the vat now, still translucent in places. Every now and then, a finger twitches.")
				else:
					saynn("The body in the vat looks finished. The chest rises and falls. The readout says that the memories are still settling in.")
				saynn("Growing: [b]"+cloneName+"[/b]. Days left: "+str(daysLeft))
				addDisabledButton("Open the vat", "It's not ready yet")
			else:
				saynn("The control pillar is glowing green. Behind the glass floats [b]"+cloneName+"[/b], fully grown, eyes moving behind closed lids.")
				addButton("Open the vat", "It's time", "openvat")
		else:
			saynn("The vat is empty and clean. The control pillar is waiting for a DNA profile.")
			
			if(GM.pc.getInventory().hasXOfTotal("CloneGrowthMedium", 1)):
				saynn("You have the growth medium that is needed for one clone.")
			else:
				saynn("You can prepare a profile, but you will need a canister of growth medium from the genetics bench to start growing it.")
			
			var profiles = CloneDNA.getProfiles()
			for id in profiles:
				if(profiles[id]["isEllis"] && GM.main.getCharacter(getModuleFlag("CloningModule", "ellisCloneID", "")) != null):
					addDisabledButton(profiles[id]["name"], "Ellis is already back. One of them is enough")
					continue
				addButton(profiles[id]["name"], "Use this DNA profile (from: "+getSampleName(profiles[id])+")", "pick", [id])
		addButton("Leave", "Step away from the vat", "endthescene")
	
	if(state == "edit"):
		var profile = CloneDNA.getProfile(profileID)
		playAnimation(StageScene.Solo, "stand", {pc=previewID})
		if(profile["isEllis"]):
			saynn("Ellis' profile. He left a note in it, dated a week before he died: 'In case somebody reads this and it's me: hi. In case it's not: the defaults are fine. You can change things on the next pages. I would ask first, but I understand if you can't.'")
		else:
			saynn("The control pillar shows a projection of "+profile["name"]+" as an adult, slowly turning around. Every line of the profile can be left as it was, or changed.")
		
		sayn("Name: "+str(edits.get("name", profile["name"])))
		sayn("Will be: "+NpcGender.getVisibleName(getCharacter(previewID).npcGeneratedGender))
		for id in EDIT_IDS:
			sayn(CloneDNA.EDIT_NAMES[id]+": "+CloneDNA.getEditValueName(id, edits))
		sayn("")
		
		if(GM.pc.getInventory().hasXOfTotal("CloneGrowthMedium", 1)):
			addButton("Start growing", "Use the growth medium and fill the vat. This takes "+str(CloningMod.GROW_DAYS)+" days", "startvat")
		else:
			addDisabledButton("Start growing", "You need growth medium. You can make some at the genetics bench")
		addButton("Name", "Change the name", "name")
		for id in EDIT_IDS:
			if(id == "penisSize" && !hasPenis()):
				addDisabledButton(CloneDNA.EDIT_NAMES[id], "There's nothing to resize")
			else:
				addButton(CloneDNA.EDIT_NAMES[id], "Currently: "+CloneDNA.getEditValueName(id, edits), "option", [id])
		if(edits.empty()):
			addDisabledButton("Reset", "Nothing has been changed")
		else:
			addButton("Reset", "Undo every change", "reset")
		if(!profile["isEllis"]):
			addButton("Delete profile", "Remove this profile from the datapad forever", "askdelete")
		addButton("Back", "Pick something else", "back")
	
	if(state == "option"):
		playAnimation(StageScene.Solo, "stand", {pc=previewID})
		saynn(CloneDNA.EDIT_NAMES[editID]+". Currently: "+CloneDNA.getEditValueName(editID, edits)+".")
		
		if(editID == "mind"):
			saynn("This one is on the very last page. There's a warning above it, and the translator is quite sure about every single word: 'They will not know that you did this unless you tell them. You will.'")
		
		for option in CloneDNA.getEditOptions(editID):
			addButton(option[1], option[2] if option.size() > 2 else "Pick this", "setedit", [option[0]])
		addButton("Original", "Leave it as it was", "clearedit")
		addButton("Back", "Don't change anything", "edit")
	
	if(state == "name"):
		saynn("Enter the new name:")
		addTextbox("clone_name")
		addButton("Confirm", "Use this name", "setname")
		addButton("Back", "Keep the current one", "edit")
	
	if(state == "askdelete"):
		saynn("Delete the DNA profile of "+CloneDNA.getProfile(profileID)["name"]+"? You will need a new sample to get it back.")
		addButton("Delete", "Remove it", "delete")
		addButton("Back", "Keep it", "edit")
	
	if(state == "started"):
		playAnimation(StageScene.Solo, "stand")
		saynn("You lock the canister into the pillar. The vat fills up with thick, glowing gel, and the pumps change their rhythm, like something that has just noticed it's not alone.")
		
		saynn("At first there's nothing. Then, right in the center, a speck.")
		
		saynn("The readout switches to a countdown. "+str(CloningMod.GROW_DAYS)+" days.")
		
		if(CloneDNA.getVat()["profile"]["isEllis"]):
			saynn("[say=pc]See you soon, Ellis.[/say]")
		
		addButton("Continue", "Now you wait", "endthescene")

func getSampleName(profile:Dictionary) -> String:
	if(profile["sampleType"] == "datapad"):
		return "the datapad"
	return BodilyFluids.getFluidName(profile["sampleType"]).to_lower()

func rebuildPreview():
	removePreview()
	var preview = CloneDNA.createClone(CloneDNA.getProfile(profileID), edits, "clonepreview")
	CloneDNA.dressAs(preview, InmateType.General)
	previewID = preview.getID()

func removePreview():
	if(previewID != "" && getCharacter(previewID) != null):
		GM.main.removeDynamicCharacter(previewID)
	previewID = ""

func _react(_action: String, _args):
	if(_action == "endthescene"):
		removePreview()
		endScene()
		return
	
	if(_action == "openvat"):
		endScene()
		runScene("CloneAwakenScene")
		return
	
	if(_action == "pick"):
		profileID = _args[0]
		edits = {}
		rebuildPreview()
		setState("edit")
		return
	
	if(_action == "option"):
		editID = _args[0]
	
	if(_action in ["setedit", "clearedit", "reset", "setname"]):
		if(_action == "setedit"):
			edits[editID] = _args[0]
		elif(_action == "clearedit"):
			var _ok = edits.erase(editID)
		elif(_action == "reset"):
			edits = {}
		else:
			var newName = str(getTextboxData("clone_name")).strip_edges().replace("[", "").replace("]", "").replace("{", "").replace("}", "")
			if(newName != ""):
				edits["name"] = newName.substr(0, 40)
		rebuildPreview()
		setState("edit")
		return
	
	if(_action == "back" || _action == "delete"):
		if(_action == "delete"):
			CloneDNA.deleteProfile(profileID)
		removePreview()
		setState("")
		return
	
	if(_action == "startvat"):
		removePreview()
		GM.pc.getInventory().removeXOfOrDestroy("CloneGrowthMedium", 1)
		CloneDNA.startVat(profileID, edits)
		processTime(30 * 60)
		setState("started")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["profileID"] = profileID
	data["edits"] = edits
	data["editID"] = editID
	data["previewID"] = previewID
	return data

func loadData(data):
	.loadData(data)
	profileID = SAVE.loadVar(data, "profileID", "")
	edits = SAVE.loadVar(data, "edits", {})
	editID = SAVE.loadVar(data, "editID", "")
	previewID = SAVE.loadVar(data, "previewID", "")
