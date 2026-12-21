extends Reference

# Bio-lab restoration tasks, bench recipes and the archive's data logs.

const MATERIAL_NAMES = {
	"CyberScrapAlloy": "scrap alloy",
	"CyberCircuitBoard": "circuit board",
	"CyberPowerCell": "power cell",
	"CyberBioGel": "bio-gel",
}

# "steps" is how many days of work a section takes. Materials are paid once,
# on the first day. Later sections need the ones in "needs" to be finished.
const SECTIONS = {
	"power": {
		"name": "Power pillar",
		"room": "clonelab_hall",
		"steps": 1,
		"needs": [],
		"materials": {"CyberScrapAlloy": 3, "CyberPowerCell": 1},
		"work": "You cut the dead vines off the central pillar and find proper cables underneath. Ellis' notes have a drawing of the connector, with 'NOT the blue one' underlined twice. You splice, tape and swear for hours.",
		"done": "The pillar lights up from the bottom to the top, and a soft glow spreads over the dome like a sunrise. For the first time in who knows how long, the bio-lab is awake.",
		"log": "power",
	},
	"bench": {
		"name": "Genetics bench",
		"room": "clonelab_bench",
		"steps": 1,
		"needs": ["power"],
		"materials": {"CyberScrapAlloy": 2, "CyberCircuitBoard": 1},
		"work": "You sweep up broken glass, scrub something unspeakable out of the sample trays and swap out the burned boards one at a time. The tiny robotic arms start to follow your hands around like curious birds.",
		"done": "The bench runs through its self-test and lays out a neat row of clean, empty vials. You can build DNA scanners and growth medium here now.",
		"log": "bench",
	},
	"archive": {
		"name": "Archive",
		"room": "clonelab_archive",
		"steps": 1,
		"needs": ["power"],
		"materials": {"CyberCircuitBoard": 2},
		"work": "You sort crystal plates into three piles: cracked, very cracked, and maybe. The reading desk needs new boards and a lot of patience. You hook up the datapad, and Ellis' half-finished translator starts chewing on the first one.",
		"done": "Lines of text begin to crawl across the datapad. Most of it is noise, but some of it isn't.",
		"log": "archive",
	},
	"chamber": {
		"name": "Cloning chamber",
		"room": "clonelab_chamber",
		"steps": 2,
		"needs": ["power", "bench", "archive"],
		"materials": {"CyberScrapAlloy": 4, "CyberCircuitBoard": 1, "CyberPowerCell": 1, "CyberBioGel": 1},
		"work": "You drain the vat, patch a hairline crack with bio-gel, and crawl under the floor to replace the pumps. It's slow work. Several pages of the notes only say 'be careful here'.",
		"done": "The pumps cough, and then settle into a slow rhythm, almost like breathing. The control pillar next to the vat unfolds. It's asking for a profile. There is exactly one on the datapad.",
		"log": "chamber",
	},
}

const RECIPES = {
	"CloneDNAScanner": {"name": "DNA scanner", "materials": {"CyberCircuitBoard": 1, "CyberScrapAlloy": 1}},
	"CloneGrowthMedium": {"name": "Growth medium", "materials": {"CyberBioGel": 1, "CyberPowerCell": 1}},
}

# Logs without a section are found by searching the archive, in this order.
const LOGS = {
	"power": {"title": "Fragment 1: Notice", "text": "..to all who are assigned to the [#####]. You do not have an assignment. You are not here. This rock does not have a name and you will not give it one. Messages home will be written for you. ..[#########].. what we make here is for everyone. This is why no one can know that we are making it."},
	"bench": {"title": "Fragment 2: Work order", "text": "..the other wing has replaced the hand, the eye and the [####]. The subjects say that the new ones are better. After some time they also say that they are not theirs. ..we are asked to begin from the other end. If the body cannot be repaired, then [#######] a body that was never broken.."},
	"archive": {"title": "Fragment 3: Census", "text": "..born this cycle: 212. Born last cycle: 340. Born when I was young: we did not count, there was no need to. ..[########].. the council calls it a delay. A delay is something that ends."},
	"chamber": {"title": "Fragment 4: First success", "text": "..it opened its eyes and asked for its sister. We did not teach it that word. It remembers all of it, the river, the [#####], the fall. ..I told it that it has been asleep. This is what we have agreed to say.."},
	"search1": {"title": "Fragment 5: The ring", "text": "..the ring is not a machine. The builders of the ring keep telling us so, and then they do not tell us what it is. It gives as much power as we ask for. When it is hurt, it [########] and everybody near it feels the same thing: want. Any want. It does not know the difference between them. I think it is lonely.."},
	"search2": {"title": "Fragment 6: Complaint", "text": "..again, a subject has been changed on request. Calmer. Kinder. More [######]. The one who requested it says they are happier now, and I have asked both, and both agree. I don't know why I cannot sleep. ..I have moved the control for this to the last page, so that at least they have to read everything else first."},
	"search3": {"title": "Fragment 7: Inspection", "text": "..three wings now. The first one mends. The second one grows. We are not told what the third is for, only that it is deeper, and that it takes in whatever the first two [#########]. ..the inspector asked how many of us would come willingly. I thought he meant to visit."},
	"search4": {"title": "Fragment 8: Last entry", "text": "..they have stopped answering from home. Not the council, not anyone. ..we voted. We are closing the doors and leaving the ring asleep. If somebody opens this place after us, then they dug a long way to do it, and I hope they had a good reason. Please be [######] with what you grow here. They will remember it."},
}

static func getMaterialsText(materials:Dictionary) -> String:
	var result = []
	for itemID in materials:
		result.append(str(materials[itemID])+" "+MATERIAL_NAMES.get(itemID, itemID))
	return Util.join(result, ", ")

static func hasMaterials(materials:Dictionary) -> bool:
	for itemID in materials:
		if(!GM.pc.getInventory().hasXOfTotal(itemID, materials[itemID])):
			return false
	return true

static func takeMaterials(materials:Dictionary):
	var inventory = GM.pc.getInventory()
	for itemID in materials:
		var need = int(materials[itemID])
		while(need > 0):
			var item = inventory.getFirstOf(itemID)
			if(item == null):
				break
			var take = Util.mini(item.amount, need)
			item.removeXOrDestroy(take)
			need -= take

static func getSteps(sectionID) -> int:
	var restored = GM.main.getModuleFlag("CloningModule", "restoredSections", {})
	return int(restored.get(sectionID, 0))

static func isRestored(sectionID) -> bool:
	return getSteps(sectionID) >= SECTIONS[sectionID]["steps"]

static func getRestoredAmount() -> int:
	var result = 0
	for sectionID in SECTIONS:
		if(isRestored(sectionID)):
			result += 1
	return result

static func hasLog(logID) -> bool:
	return GM.main.getModuleFlag("CloningModule", "foundLogs", {}).has(logID)

static func addLog(logID):
	var found = GM.main.getModuleFlag("CloningModule", "foundLogs", {}).duplicate()
	found[logID] = true
	GM.main.setModuleFlag("CloningModule", "foundLogs", found)

# Next log that can be found by searching the archive, or "" if there are none
static func getNextSearchLog() -> String:
	for logID in LOGS:
		if(logID.begins_with("search") && !hasLog(logID)):
			return logID
	return ""
