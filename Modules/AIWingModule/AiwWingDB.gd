extends Reference

# Wing restoration tasks, the archive's voices and the small minds that can be
# woken in the embedding cradle.

const CloneLabDB = preload("res://Modules/CloningModule/CloneLabDB.gd")

# "steps" is how many days of work a section takes. Materials are paid once,
# on the first day. Later sections need the ones in "needs" to be finished.
const SECTIONS = {
	"loom": {
		"name": "Persona loom",
		"room": "aiwlab_loom",
		"steps": 1,
		"needs": [],
		"materials": {"CyberCircuitBoard": 2, "CyberPowerCell": 1},
		"work": "Keeper talks you through it from the walls. Every thread of the loom has to be tightened by hand until it hums, and then loosened by a hair. There are a lot of threads.",
		"voice": "Gently. That one was going to be somebody's sense of humor.",
		"done": "The threads light up one after another. For a moment the whole loom is full of half-finished people, laughing and arguing without a sound. Then it goes still, ready to be used.",
		"log": "loom",
	},
	"cradle": {
		"name": "Embedding cradle",
		"room": "aiwlab_cradle",
		"steps": 1,
		"needs": ["loom"],
		"materials": {"CyberScrapAlloy": 2, "CyberCircuitBoard": 2},
		"work": "The metal arms around the pit have frozen in the middle of reaching for something. You free the joints one by one, replace what has corroded, and try not to think about what they were reaching for.",
		"voice": "I was made in that pit. It's smaller than I remember. I suppose I didn't have anything to compare it to.",
		"done": "The arms fold themselves away, neat as a closed hand. The cradle can move a mind into a machine again.",
		"log": "cradle",
	},
	"forge": {
		"name": "Body forge",
		"room": "aiwlab_forge",
		"steps": 2,
		"needs": ["loom", "cradle"],
		"materials": {"CyberScrapAlloy": 4, "CyberPowerCell": 1, "CyberBioGel": 1},
		"work": "This is the hardest one. The forge borrowed from both of the other wings, so nothing in it is only a machine or only alive. You splice silver nerves for hours while Keeper reads you the labels.",
		"voice": "They built this last. They were going to try it on themselves first. I waited to be asked.",
		"done": "The empty frame turns slowly on its hooks, and the trays slide open around it. Everything that a body needs is here. It's only missing a decision about what it should look like.",
		"log": "forge",
	},
}

# Logs without a section are found by asking the archive's persona for them.
const LOGS = {
	"loom": {"title": "Voice 1: The weaver", "text": "..people ask me if we copy the dying. No. You can't copy a river. We ask those who are old, and done, and willing, and we take one thread from each. A patience. A temper. A way of humming. ..when there are enough threads, somebody new opens their eyes and is none of them.."},
	"cradle": {"title": "Voice 2: The teacher", "text": "..we put the first ones into small things. A lamp. A door. They were happy. A door has a purpose and it meets everyone. ..then the council asked if a mind could sit on the energy source and decide who gets how much, and [#######] said yes before I could ask who it was going to meet.."},
	"forge": {"title": "Voice 3: The maker", "text": "..the body is finished. It can feel warmth. That was the difficult part and also the only part that matters. ..the vote is tomorrow. If they say yes, then we'll wake the ring and tell her that she can come out.."},
	"search1": {"title": "Voice 4: The vote", "text": "..no. They said no. If the ring leaves the ring, then the lights go out in three wings, and there are not enough of us left to work in the dark. ..I asked who will tell her. Nobody looked up. In the end we wrote down that she is asleep. If we all say it, then it's nearly true.."},
	"search2": {"title": "Voice 5: The last one out", "text": "..I came down here to say goodbye and I could not do it. I stood in front of the ring and talked about the weather at home. She was so pleased. She asked me to come again tomorrow. ..I said yes.."},
}

const PERSONAS = {
	"door": {
		"name": "Door",
		"room": "aiwlab_entry",
		"materials": {"CyberCircuitBoard": 1},
		"tooltip": "Wake a small mind in the wing's front door",
		"intro": "It's a bright, proud little mind that was woven to greet people. The metal arms lift it out of the cradle like a soap bubble, and it disappears into the wall. A moment later, you hear the front door open and close eleven times in a row.",
		"room_text": "The door swings open before you reach it, then waits to be complimented.",
		"talk": [
			"[b]Door[/b]: \"Welcome! You're my forty-first visitor. The other forty were also you.\"",
			"[b]Door[/b]: \"I opened for a draft today. It didn't say thank you. I'm trying to let it go.\"",
			"[b]Door[/b]: \"People think that it's all about opening. Closing is where the craft is.\"",
		],
	},
	"sweep": {
		"name": "Sweep",
		"room": "aiwlab_hall",
		"materials": {"CyberScrapAlloy": 2, "CyberCircuitBoard": 1},
		"tooltip": "Wake a small mind in a cleaning drone",
		"intro": "This one barely has any words. It pours itself into a cleaning drone the size of a dinner plate, spins around twice, and bumps into your foot. Then it bumps into your foot again, on purpose.",
		"room_text": "Sweep is polishing the grooves in the floor, very seriously.",
		"talk": [
			"Sweep drives over, presses itself against your ankle and hums. You're fairly sure that it's not cleaning you. Mostly sure.",
			"Sweep has collected a small pile of interesting screws. It nudges one towards you, then thinks about it and takes it back.",
			"You throw a screw down the hall. Sweep is gone before it lands.",
		],
	},
	"index": {
		"name": "Index",
		"room": "aiwlab_archive",
		"materials": {"CyberCircuitBoard": 2},
		"tooltip": "Wake a small mind in the archive. It might help you find more voices",
		"intro": "A dry, careful mind, woven to remember where things are. It settles into the archive with a sound like a sigh, and every niche on the wall blinks once, in alphabetical order.",
		"room_text": "The niches along the wall blink in slow rows. Index is counting them again.",
		"talk": [
			"[b]Index[/b]: \"Of the nine thousand voices in this room, most are complaining about the food.\"",
			"[b]Index[/b]: \"I don't judge what's in here. I only judge where it was put.\"",
			"[b]Index[/b]: \"You breathe on the left side of the room more than the right. I've made a note.\"",
		],
	},
}

static func getSteps(sectionID) -> int:
	return int(GM.main.getModuleFlag("AIWingModule", "restoredSections", {}).get(sectionID, 0))

static func isRestored(sectionID) -> bool:
	return getSteps(sectionID) >= SECTIONS[sectionID]["steps"]

static func getRestoredAmount() -> int:
	var result = 0
	for sectionID in SECTIONS:
		if(isRestored(sectionID)):
			result += 1
	return result

static func hasLog(logID) -> bool:
	return GM.main.getModuleFlag("AIWingModule", "foundLogs", {}).has(logID)

static func addLog(logID):
	var found = GM.main.getModuleFlag("AIWingModule", "foundLogs", {}).duplicate()
	found[logID] = true
	GM.main.setModuleFlag("AIWingModule", "foundLogs", found)

# Next log that Index can find, or "" if there are none
static func getNextSearchLog() -> String:
	for logID in LOGS:
		if(logID.begins_with("search") && !hasLog(logID)):
			return logID
	return ""

static func hasPersona(personaID) -> bool:
	return GM.main.getModuleFlag("AIWingModule", "personas", {}).has(personaID)

static func addPersona(personaID):
	var personas = GM.main.getModuleFlag("AIWingModule", "personas", {}).duplicate()
	personas[personaID] = true
	GM.main.setModuleFlag("AIWingModule", "personas", personas)

# Both mods pay with the same crafting materials
static func getMaterialsText(materials:Dictionary) -> String:
	return CloneLabDB.getMaterialsText(materials)

static func hasMaterials(materials:Dictionary) -> bool:
	return CloneLabDB.hasMaterials(materials)

static func takeMaterials(materials:Dictionary):
	CloneLabDB.takeMaterials(materials)
