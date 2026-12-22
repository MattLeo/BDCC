extends SceneBase

# Shows one adult scene with the android. The text comes from
# AdultText/<slotID>.txt, see AdultText/README.txt for the format. While a file
# is empty, the scene shows its short built-in fade-out instead.
# Args: [slotID]

const CloneAdultText = preload("res://Modules/CloningModule/CloneAdultText.gd")
const AiwAdultSlotDB = preload("res://Modules/AIWingModule/AiwAdultSlotDB.gd")
const FOLDER = "res://Modules/AIWingModule/AdultText/"

var slotID = ""
var page = 0

func _init():
	sceneID = "AiwAdultSlotScene"

func _initScene(_args = []):
	slotID = _args[0]

func _reactInit():
	addCharacter(getAndroidID())

func getAndroidID() -> String:
	return getModule("AIWingModule").getAndroidID()

func resolveCustomCharacterName(_charID):
	if(_charID == "ai"):
		return getAndroidID()

# Section names a text file may use, best match first
func getVariants() -> Array:
	var result = []
	var android = getCharacter(getAndroidID())
	if(android.hasPenis() && android.hasVagina()):
		result.append("ai_both")
	if(android.hasPenis()):
		result.append("ai_penis")
	if(android.hasVagina()):
		result.append("ai_vagina")
	if(GM.pc.hasPenis()):
		result.append("pc_penis")
	if(GM.pc.hasVagina()):
		result.append("pc_vagina")
	result.append("default")
	return result

func getPages() -> Array:
	var file = File.new()
	var path = FOLDER+slotID+".txt"
	if(!file.file_exists(path) || file.open(path, File.READ) != OK):
		return []
	var sections = CloneAdultText.parse(file.get_as_text())
	file.close()
	for variant in getVariants():
		if(sections.has(variant) && !sections[variant].empty()):
			return sections[variant]
	return []

func getDollID(role:String) -> String:
	return getAndroidID() if role == "ai" else role

func playPageAnimation(anim:Array):
	if(anim.size() < 2):
		return
	var args = {"pc": getDollID(anim[2] if anim.size() > 2 else "pc")}
	if(anim.size() > 3):
		args["npc"] = getDollID(anim[3])
	playAnimation(anim[0], anim[1], args)

func _run():
	var slot = AiwAdultSlotDB.getSlot(slotID)
	var pages = getPages()
	
	if(pages.empty()):
		playPageAnimation(slot["anim"])
		saynn(slot["fade"])
		saynn("[i](Scene slot: "+slot["title"]+", AdultText/"+slotID+".txt)[/i]")
		addButton("Continue", "See what happens next", "endthescene")
		return
	
	var current = pages[int(min(page, pages.size() - 1))]
	if(!current["anim"].empty()):
		playPageAnimation(current["anim"])
	elif(page == 0):
		playPageAnimation(slot["anim"])
	saynn(current["text"])
	
	if(page < pages.size() - 1):
		addButton("Continue", "See what happens next", "nextpage")
	else:
		addButton("Continue", "See what happens next", "endthescene")

func _react(_action: String, _args):
	if(_action == "nextpage"):
		page += 1
		processTime(5 * 60)
		return
	
	if(_action == "endthescene"):
		processTime(30 * 60)
		# Counts as sex for both of them, whatever the text describes
		GM.pc.orgasmFrom(getAndroidID())
		getCharacter(getAndroidID()).orgasmFrom("pc")
		GM.pc.addLust(-GM.pc.getLust())
		endScene()
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["slotID"] = slotID
	data["page"] = page
	return data

func loadData(data):
	.loadData(data)
	slotID = SAVE.loadVar(data, "slotID", "")
	page = SAVE.loadVar(data, "page", 0)
