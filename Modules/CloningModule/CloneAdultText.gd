extends Reference

# Loads the text for adult scenes from the .txt files in AdultText/.
# See AdultText/README.txt for the format. Until a file has text in it, the
# scene shows its short built-in fade-out instead, so the mod stays playable.

const FOLDER = "res://Modules/CloningModule/AdultText/"

# Returns an array of pages: [{text, anim}]. The first section from "variants" that has text
# wins, then the section called "default". Empty array = nothing written yet.
static func getPages(slotID:String, variants:Array = []) -> Array:
	var sections = loadSections(slotID)
	for variant in variants + ["default"]:
		if(sections.has(variant) && !sections[variant].empty()):
			return sections[variant]
	return []

static func loadSections(slotID:String) -> Dictionary:
	var file = File.new()
	var path = FOLDER+slotID+".txt"
	if(!file.file_exists(path) || file.open(path, File.READ) != OK):
		return {}
	var text = file.get_as_text()
	file.close()
	return parse(text)

static func parse(text:String) -> Dictionary:
	var sections = {}
	var current = "default"
	var page = ""
	for rawLine in text.split("\n"):
		var line = rawLine.strip_edges()
		if(line.begins_with("#")):
			continue
		if(line.begins_with("==") && line.ends_with("==") && line.length() > 4):
			addPage(sections, current, page)
			page = ""
			current = line.replace("=", "").strip_edges()
		elif(line == "---"):
			addPage(sections, current, page)
			page = ""
		else:
			page += line+"\n"
	addPage(sections, current, page)
	return sections

static func addPage(sections:Dictionary, sectionID:String, page:String):
	var anim = []
	var text = ""
	for line in page.split("\n"):
		if(line.begins_with("@anim ")):
			anim = Array(line.substr(6).strip_edges().split(" ", false))
		else:
			text += line+"\n"
	text = text.strip_edges()
	if(text == ""):
		return
	if(!sections.has(sectionID)):
		sections[sectionID] = []
	sections[sectionID].append({"text": text, "anim": anim})
