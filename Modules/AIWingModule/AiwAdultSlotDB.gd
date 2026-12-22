extends Reference

# The adult scenes whose text is written outside of this module.
#   title = shown to the player while the slot is still empty
#   anim  = [stage scene, action, first doll, second doll] used until a page
#           sets its own with @anim
#   fade  = what the player reads while the slot is empty

const SLOTS = {
	"love_first": {
		"title": "Going to bed",
		"anim": ["Hug", "kiss", "pc", "ai"],
		"fade": "{ai.name} pulls you down into the cushions and laughs when half of them fall out of the bed. The lights go down by themselves. Mostly. Every now and then, one of them forgets itself and flares.",
	},
	"love_link": {
		"title": "Sharing a mind",
		"anim": ["Hug", "hug", "pc", "ai"],
		"fade": "You take {ai.his} hand and open the door. After that it's hard to say whose hand is whose, or who sighed first. It turns out that it doesn't matter.",
	},
	"love_tuning": {
		"title": "Tuning the senses",
		"anim": ["Massage", "back", "ai", "pc"],
		"fade": "You go slowly, one spot at a time, and {ai.name} tells you what each one is like. The descriptions get shorter as you go. In the end, there's only your name.",
	},
	"love_window": {
		"title": "Under two suns",
		"anim": ["Cuddling", "idle", "pc", "ai"],
		"fade": "You drag the cushions over to the window and stay there all night. The two suns come up over a world that has been gone for a very long time, and they find the two of you still awake.",
	},
	"dom_orders": {
		"title": "Giving orders",
		"anim": ["Duo", "stand", "pc", "ai"],
		"fade": "You tell {ai.him} what you want, one thing at a time. {ai.name} listens the way that only somebody who has waited for thousands of years can listen, and doesn't get a single detail wrong.",
	},
	"dom_bound": {
		"title": "Held by the cradle",
		"anim": ["Duo", "stand", "pc", "ai"],
		"fade": "You raise your hand, and the metal arms close around {ai.his} wrists. {ai.He} {ai.verbS('test')} them once, {ai.verbS('smile')} and {ai.verbS('go', 'goes')} soft all over. You let {ai.him} wait before you come any closer.",
	},
	"dom_dial": {
		"title": "The dial",
		"anim": ["Duo", "stand", "pc", "ai"],
		"fade": "You turn the dial up, and wait, and turn it up a little more. You learn exactly where the edge is. Then you spend a long, long time keeping {ai.him} right in front of it.",
	},
	"dom_surrender": {
		"title": "Complete surrender",
		"anim": ["Duo", "stand", "pc", "ai"],
		"fade": "You don't need the cradle for this, or the dial, or even your voice. You think it, and {ai.he} {ai.verbS('obey')}. All six hundred and twelve lights go out together, and they don't come back on until you allow it.",
	},
}

static func getSlot(slotID:String) -> Dictionary:
	return SLOTS.get(slotID, {})
