extends Reference

# The adult scenes whose text is written outside of this module.
#   title    = shown to the player while the slot is still empty
#   anim     = [stage scene, action, first doll, second doll] used until a page
#              sets its own with @anim
#   fade     = what the player reads while the slot is empty
#   variants = section names the text file may use, besides "default"

const SLOTS = {
	"feral_defeat": {
		"title": "Overpowered by a feral",
		"anim": ["SexStart", "defeated", "npc", "pc"],
		"fade": "{npc.He} {npc.isAre} on you before you can catch your breath, all heat and teeth and grabbing hands. The radiation does the rest. After that there's only the violet light, and the two of you, and no thoughts at all.",
		"variants": ["npc_penis", "npc_vagina"],
	},
	"foreman_defeat": {
		"title": "The Foreman's prize",
		"anim": ["SexStart", "defeated", "npc", "pc"],
		"fade": "The Foreman carries you back to his throne like something he won. He doesn't hurry. Down here, he has all the time in the world.",
		"variants": ["pc_penis", "pc_vagina"],
	},
	"exposure_collapse": {
		"title": "Lost to the radiation",
		"anim": ["Duo", "stand", "pc", "npc"],
		"fade": "You stop thinking. It's easier than you expected. Hands pull you down into the warm dark, and you pull back just as hard.",
		"variants": ["pc_penis", "pc_vagina"],
	},
	"ellis_first": {
		"title": "First night with Ellis",
		"anim": ["Hug", "hug", "pc", "ellis"],
		"fade": "{ellis.He} {ellis.verbS('reach', 'reaches')} for you first, which surprises both of you. The bed carved into the wall was made for one person. You make it work.",
		"variants": ["open_penis", "open_vagina", "open", "devoted_penis", "devoted_vagina", "devoted"],
	},
	"ellis_tender": {
		"title": "Another night with Ellis",
		"anim": ["Hug", "hug", "pc", "ellis"],
		"fade": "By now the two of you know where to put your hands. {ellis.He} still {ellis.verbS('blush', 'blushes')} every time, and still {ellis.verbS('pretend')} it's the room that's warm.",
		"variants": ["penis", "vagina"],
	},
	"ellis_command": {
		"title": "Giving Ellis orders",
		"anim": ["Duo", "kneel", "pc", "ellis"],
		"fade": "You tell {ellis.him} what to do, one short sentence at a time. {ellis.He} {ellis.verbS('follow')} every one of them to the letter, like an engineer with a very good manual, and {ellis.verbS('glow')} each time you tell {ellis.him} {ellis.he} got it right.",
		"variants": ["penis", "vagina"],
	},
	"clone_obedience": {
		"title": "Testing a devoted clone",
		"anim": ["Duo", "kneel", "pc", "npc"],
		"fade": "You decide to find out how deep the devotion goes. It goes all the way down. {npc.He} {npc.verbS('watch', 'watches')} your face the whole time, looking for the smallest sign that {npc.he} {npc.isAre} doing well.",
		"variants": ["penis", "vagina"],
	},
}

static func getSlot(slotID:String) -> Dictionary:
	return SLOTS.get(slotID, {})
