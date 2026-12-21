extends SceneBase

# Turns a biological sample into a DNA profile. Uses up one DNA scanner.

const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")

var scannedName = ""

func _init():
	sceneID = "CloneScanScene"

func _run():
	if(state == ""):
		saynn("You take out a DNA scanner and look for something to feed it. It accepts cum, girlcum and breast milk, at least "+str(CloneDNA.MIN_SAMPLE_ML)+" ml of it.")
		
		var samples = CloneDNA.findSamples()
		if(samples.empty()):
			saynn("You don't have any usable samples. Bottles, condoms and pumps can all hold one, and the scanner can also read whatever somebody left on you or inside you.")
		
		var alreadyShown = {}
		for sample in samples:
			var charID = sample["charID"]
			if(alreadyShown.has(charID)):
				continue
			alreadyShown[charID] = true
			var charName = GlobalRegistry.getCharacter(charID).getName()
			var tooltip = sample["where"]+": "+str(Util.roundF(sample["amount"], 1))+" ml of "+BodilyFluids.getFluidName(sample["fluidType"]).to_lower()
			if(CloneDNA.hasProfileOf(charID)):
				addDisabledButton(charName, "You already have this DNA profile. "+tooltip)
			elif(sample["amount"] < CloneDNA.MIN_SAMPLE_ML):
				addDisabledButton(charName, "This sample is too small. "+tooltip)
			else:
				addButton(charName, tooltip, "scan", [charID, sample["fluidType"]])
		addButton("Leave", "Put the scanner away", "endthescene")
	
	if(state == "scanned"):
		saynn("The scanner drinks up the sample, whirs, gets worryingly hot, and dies with a cheerful chime. A new entry shows up on the datapad.")
		
		saynn("[b]"+scannedName+"[/b]: profile complete.")
		
		saynn("Everything that makes them who they are, down to the last memory, fits into one short line of text.")
		
		addButton("Continue", "Fascinating", "endthescene")

func _react(_action: String, _args):
	if(_action == "endthescene"):
		endScene()
		return
	
	if(_action == "scan"):
		if(!GM.pc.getInventory().hasXOfTotal("CloneDNAScanner", 1)):
			return
		var profileID = CloneDNA.addProfileFrom(_args[0], _args[1])
		if(profileID == ""):
			return
		scannedName = CloneDNA.getProfile(profileID)["name"]
		GM.pc.getInventory().removeXOfOrDestroy("CloneDNAScanner", 1)
		processTime(10 * 60)
		setState("scanned")
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["scannedName"] = scannedName
	return data

func loadData(data):
	.loadData(data)
	scannedName = SAVE.loadVar(data, "scannedName", "")
