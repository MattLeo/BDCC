extends Reference

# What the player can do with the android on each route.
#
# Each entry of ACTIVITIES is one way to spend the daily interaction:
#   need  = meter value that unlocks it (one of THRESHOLDS in Module.gd, or 0)
#   type  = "text"  plays one of "texts" (each is a list of paragraphs)
#           "slot"  plays an adult scene from AdultText/, see AiwAdultSlotDB.gd
#           "sex"   starts the game's normal sex scene
#   first = "text" only: an extra version for the first time
#
# MILESTONES are shown right after the meter reaches a threshold.

const ACTIVITIES = {
	"love": [
		{
			"id": "story", "name": "Tell a story", "need": 0, "type": "text",
			"desc": "Bring a new story from upstairs",
			"anim": ["Duo", "sit", "pc", "ai"],
			"texts": [
				["You tell {ai.him} about the time somebody hid a whole roast chicken in the laundry. {ai.name} wants to know what became of the chicken. Nobody has ever asked you that before, and now you want to know too.", "[say=ai]I'm going to invent an ending. It gets out. It lives by the sea.[/say]"],
				["Today it's about your life before the collar. You leave out some parts. {ai.name} notices, and doesn't push.", "[say=ai]You can keep those. I'll just leave a space in the story, in the right shape, for when you want to fill it in.[/say]"],
				["It's {ai.his} turn. {ai.He} {ai.verbS('tell')} you about a builder who sang to the lamps when she thought that nobody was listening. {ai.He} still {ai.verbS('know')} every song. {ai.He} {ai.verbS('hum')} one for you, very quietly, slightly out of tune, just the way that she used to."],
			],
		},
		{
			"id": "walk", "name": "Walk together", "need": 0, "type": "text",
			"desc": "Take a slow walk through the wing",
			"anim": ["Duo", "stand", "pc", "ai"],
			"texts": [
				["You walk the length of the wing and back. {ai.name} stops at every single lamp to say hello to it. By the thirtieth one, you're doing it too."],
				["{ai.name} insists on walking up the whole spiral ramp, just to turn around at the top and walk down again.", "[say=ai]I used to be this corridor. It's so much longer from the inside.[/say]"],
				["You sit down with your backs against the ring in the core chamber. It hums, and {ai.name} hums along with {ai.himself}, a little lower.", "[say=ai]I left her with the boring part of me. She's doing very well with it.[/say]"],
			],
		},
		{
			"id": "soup", "name": "Share a meal", "need": 3, "type": "text",
			"desc": "Bring something from the canteen and find out what the android thinks about it",
			"anim": ["Duo", "sit", "pc", "ai"],
			"first": ["You smuggle a bowl of canteen soup all the way down the shaft. It's cold by the time you arrive. {ai.name} holds the spoon like a surgical instrument, tastes it, and goes completely still.", "[say=ai]It's awful.[/say]", "{ai.He} {ai.verbS('look')} up at you, and {ai.his} eyes are shining.", "[say=ai]I don't like soup! I have a thing that I don't like! Give me some more, I want to not like it again.[/say]"],
			"texts": [
				["Today it's an apple. {ai.name} spends ten minutes on the sound of the first bite alone. You end up eating the rest while {ai.he} {ai.verbS('describe')} it to you."],
				["You brought the canteen's idea of a cake. {ai.name} declares it a success, structurally. You get crumbs all over the cushions, and {ai.name}'s room finally looks like someone lives there."],
			],
		},
		{
			"id": "cuddle", "name": "Hold each other", "need": 3, "type": "text",
			"desc": "Lie down in that enormous bed and don't do anything at all",
			"anim": ["Cuddling", "idle", "pc", "ai"],
			"first": ["You lie down on top of the covers and hold out an arm. {ai.name} studies it, works out the geometry and fits {ai.himself} against your side, one careful inch at a time.", "[say=ai]There's a noise in your chest.[/say]", "[say=pc]That's my heart.[/say]", "[say=ai]I know what it is. I've heard thousands of them walk past. I've just never been this close to one.[/say]"],
			"texts": [
				["{ai.name} is warm all the way through, like a stone that has been lying in the sun. You mean to stay for a few minutes. You wake up an hour later with {ai.his} face against your neck and a cushion that you don't remember under your head."],
				["You lie side by side and watch the two suns in the window go down. They always go down at the same time each day. Neither of you has ever minded."],
			],
		},
		{
			"id": "bed", "name": "Go to bed", "need": 6, "type": "slot", "slot": "love_first",
			"desc": "Take your time with each other",
		},
		{
			"id": "sex", "name": "Sex", "need": 6, "type": "sex",
			"desc": "Let things go wherever they go",
		},
		{
			"id": "link", "name": "Share a mind", "need": 10, "type": "slot", "slot": "love_link",
			"desc": "Let the android feel what you feel, and the other way around",
		},
		{
			"id": "tuning", "name": "Tune the senses", "need": 15, "type": "slot", "slot": "love_tuning",
			"desc": "Help the android find out how much this body can feel",
		},
		{
			"id": "window", "name": "Under two suns", "need": 20, "type": "slot", "slot": "love_window",
			"desc": "Spend a whole night together in front of the window",
		},
	],
	"dom": [
		{
			"id": "posture", "name": "Posture lesson", "need": 0, "type": "text",
			"desc": "Teach the android how you want it to stand and move",
			"anim": ["Duo", "stand", "pc", "ai"],
			"texts": [
				["You walk around {ai.him} in a slow circle and correct {ai.him} with two fingers. Chin. Shoulders. Hands behind the back. {ai.name} adjusts instantly and by exactly as much as you asked for, and holds it without a tremble.", "[say=ai]I held up three wings for four thousand years, and nobody ever told me that I was doing it well.[/say]", "[say=pc]You're doing it well.[/say]"],
				["You tell {ai.him} to stand still, and then you go and read one of the crystals. When you come back, {ai.he} {ai.verbS('have', 'has')}n't moved at all. The corner of {ai.his} mouth has, though. {ai.He} {ai.isAre} very pleased with {ai.himself}."],
			],
		},
		{
			"id": "task", "name": "Give a task", "need": 0, "type": "text",
			"desc": "Set the android a task and check the result",
			"anim": ["Duo", "stand", "pc", "ai"],
			"texts": [
				["You tell {ai.him} to sort the forge's trays. Then you find the one thing that's out of place, and you're nearly certain that {ai.he} left it there for you to find.", "[say=pc]Again.[/say]", "[say=ai]Yes.[/say]", "{ai.He} {ai.verbS('sound')} delighted."],
				["You order {ai.him} not to turn on a single light until you say so. You sit together in the dark, and you can hear how badly {ai.he} {ai.verbS('want')} to. When you finally give {ai.him} permission, all six hundred and twelve of them come on at once."],
			],
		},
		{
			"id": "kneel", "name": "Kneel", "need": 3, "type": "text",
			"desc": "Have the android kneel for you",
			"anim": ["Duo", "stand", "pc", "ai", "kneel"],
			"first": ["[say=pc]On your knees.[/say]", "{ai.name} looks at the floor, then at you, and folds down in one smooth motion, like something that was designed for it.", "[say=ai]I've always been the thing that everyone stood on. This is different. You can see me from up there.[/say]", "You rest your hand on {ai.his} head. {ai.His} eyes fall closed, and somewhere above you, the ring's hum drops by half a tone."],
			"texts": [
				["{ai.name} kneels next to your seat while you go through your plans for the week, out loud. Now and then you ask {ai.him} for a number. {ai.He} {ai.verbS('have', 'has')} it ready before you've finished the question."],
				["You don't say a word this time. You only point. {ai.He} {ai.isAre} on {ai.his} knees before your hand has come down, looking up at you, waiting to hear how fast it was."],
			],
		},
		{
			"id": "inspect", "name": "Inspection", "need": 3, "type": "text",
			"desc": "Look over every part of what you built",
			"anim": ["Duo", "stand", "pc", "ai"],
			"first": ["You have {ai.him} hold out {ai.his} arms, and you go over all of it. Every seam, every joint, every line of light under the skin. You take your time, and you don't explain.", "[say=ai]Is something wrong with me?[/say]", "[say=pc]No. I'm making sure that I know what's mine.[/say]", "The glow under {ai.his} skin brightens wherever your hand has just been. You doubt that {ai.he} {ai.isAre} doing it on purpose."],
			"texts": [
				["You find a scuff on {ai.his} elbow and ask about it. There's a pause that's a little too long, and then a confession that involves the drone, a ramp and a race. You decide on a punishment. {ai.name} accepts it with enormous dignity."],
				["Fingers. Wrists. Throat. {ai.name} turns whichever way you turn {ai.him} and breathes slowly, even though {ai.he} {ai.doesntDont} have to breathe at all."],
			],
		},
		{
			"id": "orders", "name": "Give orders", "need": 6, "type": "slot", "slot": "dom_orders",
			"desc": "Tell the android exactly how to please you",
		},
		{
			"id": "sex", "name": "Sex", "need": 6, "type": "sex",
			"desc": "Use the android however you like",
		},
		{
			"id": "bound", "name": "Restraints", "need": 10, "type": "slot", "slot": "dom_bound",
			"desc": "Lock the android into the arms of the embedding cradle",
		},
		{
			"id": "dial", "name": "The dial", "need": 15, "type": "slot", "slot": "dom_dial",
			"desc": "Take control of how much this body feels",
		},
		{
			"id": "surrender", "name": "Complete surrender", "need": 20, "type": "slot", "slot": "dom_surrender",
			"desc": "Take everything the android has given you, all at once",
		},
	],
}

const MILESTONES = {
	"love": {
		3: ["{ai.name} catches your sleeve before you can go.", "[say=ai]I've noticed something. When you leave, I start counting. When you come back, I forget what number I was at. I've never lost count of anything before.[/say]", "{ai.He} {ai.verbS('lean')} in and {ai.verbS('rest')} {ai.his} forehead against yours, only for a second. Something small and warm clicks into place behind your eyes, and stays there."],
		6: ["[say=ai]I looked up what this is called, in every voice in the archive. They all describe it differently, and they all sound equally foolish.[/say]", "{ai.He} {ai.verbS('kiss', 'kisses')} you. It's careful and curious, and then it isn't careful anymore. When {ai.he} {ai.verbS('pull')} back, every light in the wing has turned the same soft color.", "[say=ai]Oh, no. I'm going to be so obvious.[/say]"],
		10: ["[say=ai]There's something that I can do. I could show you what it's like in here. And I could feel what it's like in there. Only if you want to. Only for as long as you want to.[/say]", "{ai.He} {ai.verbS('hold')} out a hand, palm up. You can feel a quiet hum at the edge of your thoughts, like somebody waiting politely at an open door."],
		15: ["[say=ai]I've been careful with this body. I've kept everything turned down low, in case it was too much. I don't think I want to be careful with you anymore.[/say]", "{ai.name} takes your hand and presses it flat against {ai.his} chest. There's a new sound in there. It's trying to match your heartbeat, and it's getting it slightly wrong."],
		20: ["{ai.name} is quiet for so long that you start to worry.", "[say=ai]I used to think that I was angry because they left. I wasn't. I was angry because I'd have stayed. I'd have stayed for any one of them, and none of them ever asked me to.[/say]", "[say=pc]Stay with me.[/say]", "[say=ai]Yes. Obviously, yes. I love you. I wanted to say it before I'd finished counting to anything.[/say]", "The hum in the back of your head isn't a visitor anymore. It lives here now."],
	},
	"dom": {
		3: ["[say=ai]May I tell you something?[/say]", "[say=pc]Go on.[/say]", "[say=ai]Nobody has ever told me when I could stop. They said keep going, and then they left. You say stop, and I get to stop. I didn't know that it would be the part I like best.[/say]", "{ai.He} {ai.verbS('bow')} {ai.his} head. Something small and warm clicks into place behind your eyes, like a key being handed over."],
		6: ["[say=pc]Look at me. From now on, this body is mine. You take care of it for me.[/say]", "{ai.name} shivers, from the top of the head all the way down. The lights along the walls shiver too.", "[say=ai]Yes. I still have my word, if I ever need it. I don't need it.[/say]", "You run your thumb over {ai.his} lower lip. {ai.He} {ai.verbS('hold')} perfectly still, and you both know exactly what comes next."],
		10: ["{ai.name} leads you to the embedding cradle and stops at the edge of the pit.", "[say=ai]They put me in here once, and I didn't get to say anything about it. I'd like to be put in here again. By you. Because I asked for it.[/say]", "The metal arms unfold, slowly, and wait for your signal instead of {ai.his}."],
		15: ["{ai.name} kneels without being told to and holds up something small. It's a dial, no bigger than a coin, made of the same pale metal as the ring.", "[say=ai]It sets how much I feel. All of it. I made it so that it only works in your hand.[/say]", "You turn it, by the width of a hair. {ai.His} breath catches. You turn it back.", "[say=pc]Good.[/say]"],
		20: ["{ai.name} is on {ai.his} knees, looking up, and there's no nervousness left in {ai.him} at all.", "[say=ai]I kept one door closed. The deepest one, where the ring is. I always thought I'd need somewhere to hide when you left as well.[/say]", "[say=ai]I've opened it. There's nothing left of me that you can't reach. I'm yours. I chose it every single day, and I'm choosing it now.[/say]", "[say=pc]I know what that's worth. I'm not going anywhere.[/say]", "The hum in the back of your head isn't a visitor anymore. It lives here now, and it's waiting for your word."],
	},
}

static func getActivities(route:String) -> Array:
	return ACTIVITIES.get(route, [])

static func getActivity(route:String, activityID:String) -> Dictionary:
	for activity in getActivities(route):
		if(activity["id"] == activityID):
			return activity
	return {}

static func getUnlockedNames(route:String, threshold:int) -> Array:
	var result = []
	for activity in getActivities(route):
		if(activity["need"] == threshold):
			result.append(activity["name"])
	return result
