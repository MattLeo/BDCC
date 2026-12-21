extends SceneBase

# Shows one adult scene. The text comes from AdultText/<slotID>.txt.
# Args: [slotID, {role: characterID}, [variants, best first]]

const CloneAdultText = preload("res://Modules/CloningModule/CloneAdultText.gd")
const CloneAdultSlotDB = preload("res://Modules/CloningModule/CloneAdultSlotDB.gd")

var slotID = ""
var roles = {}
var variants = []
var page = 0

func _init():
	sceneID = "CloneAdultSlotScene"

func _initScene(_args = []):
	slotID = _args[0]
	roles = _args[1]
	if(_args.size() > 2):
		variants = _args[2]
	else:
		variants = getBodyVariants()
	for role in roles:
		addCharacter(roles[role])

# Section names describing the bodies involved, such as "npc_penis"
func getBodyVariants() -> Array:
	var result = []
	for role in ["npc", "pc"]:
		var character = GM.pc if role == "pc" else getCharacter(roles.get(role, ""))
		if(character == null):
			continue
		if(character.hasPenis()):
			result.append(role+"_penis")
		if(character.hasVagina()):
			result.append(role+"_vagina")
	return result

func resolveCustomCharacterName(_charID):
	if(roles.has(_charID)):
		return roles[_charID]

func getDollID(role:String) -> String:
	return roles.get(role, role)

func playPageAnimation(anim:Array):
	if(anim.size() < 2):
		return
	var args = {"pc": getDollID(anim[2] if anim.size() > 2 else "pc")}
	if(anim.size() > 3):
		args["npc"] = getDollID(anim[3])
	if(anim.size() > 4):
		args["npc2"] = getDollID(anim[4])
	playAnimation(anim[0], anim[1], args)

func _run():
	var slot = CloneAdultSlotDB.getSlot(slotID)
	var pages = CloneAdultText.getPages(slotID, variants)
	
	if(pages.empty()):
		playPageAnimation(slot["anim"])
		saynn(slot["fade"])
		saynn("[i](Scene slot: "+slot["title"]+", AdultText/"+slotID+".txt)[/i]")
		addButton("Continue", "See what happens next", "endthescene")
		return
	
	var current = pages[int(min(page, pages.size() - 1))]
	if(current["anim"].empty()):
		if(page == 0):
			playPageAnimation(slot["anim"])
	else:
		playPageAnimation(current["anim"])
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
		processTime(20 * 60)
		# Counts as sex for everybody involved, whatever the text describes
		var partnerID = roles.values()[0] if !roles.empty() else "pc"
		GM.pc.orgasmFrom(partnerID)
		for role in roles:
			getCharacter(roles[role]).orgasmFrom("pc")
		GM.pc.addLust(-GM.pc.getLust())
		endScene()
		return
	
	setState(_action)

func saveData():
	var data = .saveData()
	data["slotID"] = slotID
	data["roles"] = roles
	data["variants"] = variants
	data["page"] = page
	return data

func loadData(data):
	.loadData(data)
	slotID = SAVE.loadVar(data, "slotID", "")
	roles = SAVE.loadVar(data, "roles", {})
	variants = SAVE.loadVar(data, "variants", [])
	page = SAVE.loadVar(data, "page", 0)
