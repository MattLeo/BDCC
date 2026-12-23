extends Reference

# Everything that the sentient weapon says. In the arrays of lines, ">" is the
# weapon speaking, "<" is the player speaking and the rest is narration.

# Shouted during fights
const QUIPS = {
	"cruel": {
		"hit": ["Again!", "Did you hear that noise? Make it do that again.", "Oh, that one's going to bruise.", "Yes! Right there!", "They're still standing. Fix that."],
		"miss": ["You missed. On purpose? Tell me that was on purpose.", "I was RIGHT THERE.", "The air didn't deserve that.", "Ugh. Closer!"],
		"special": ["Turn me. Turn me!", "Hold still, this is my favorite part.", "Scream for me."],
	},
	"guardian": {
		"hit": ["Good. Now step back.", "Watch the left hand.", "Breathe. You're doing well.", "That's enough space. Keep it.", "I've got you."],
		"miss": ["It's all right. Reset your feet.", "Don't chase. Let them come.", "Eyes up. We'll get the next one."],
		"special": ["Get BEHIND me.", "Nobody touches them.", "That's close enough."],
	},
	"tempter": {
		"hit": ["Did your knees just wobble, darling?", "Shh. Let it happen.", "There's that blush.", "You could always just put the fists down.", "Warm, isn't it?"],
		"miss": ["Playing hard to get. I like them already.", "So eager. Slow down.", "Oh, don't run. It only makes me curious."],
		"special": ["Come here. I'll only say it once.", "Let me tell you a secret.", "You've thought about this before. I can tell."],
	},
}

# When you start talking, by bond level
const GREETINGS = {
	"cruel": [
		[">What? Is there a fight? No? Then why am I awake?"],
		[">Oh, it's you. Good. I was getting bored, and I'm awful when I'm bored."],
		["The weapon crackles as soon as you touch it, the way a dog's tail hits the floor.", ">There you are! Who do we hate today?"],
		["The spark that greets your palm is so small that it almost tickles.", ">Mine. Checking. Still mine. All right, talk."],
	],
	"guardian": [
		[">I'm listening. Take your time."],
		["The grip is already warm when you take it.", ">You're walking better than yesterday. Or you're hiding it better. Which one?"],
		["A slow hum climbs up your arm and counts your heartbeats.", ">Steady. Good. I like that sound. What do you need?"],
		["The hum finds your heartbeat right away and falls in step with it.", ">There you are. All in one piece. That's the best part of my day."],
	],
	"tempter": [
		[">Well, hello. Did you want something, or did you just want to hold me?"],
		[">You again. I was hoping. Don't let it go to your head."],
		["The metal warms up under your fingertips, one finger at a time.", ">Mm. I know those hands. Sit down, tell me something scandalous."],
		["Warmth curls around your wrist like a ribbon.", ">I've been thinking about you, darling. I won't say how. Ask me nicely and I might."],
	],
}

# About the last fight. {foe} is the enemy's name.
const FIGHT_TALKS = {
	"cruel": [
		[">Tell me about {foe}. No, I know that I was there. Tell me anyway. Do the noises.", "You tell it about {foe}, blow by blow. You do the noises.", ">Haha! Yes! The FACE! You tell it better than it happened."],
		["<So, {foe}. How did we do?", ">You swing like you're worried about them. {foe} wasn't worried about you. Hit first, feel bad later, or don't feel bad at all. I don't.", "It sounds almost like advice. You decide to take it as advice."],
	],
	"guardian": [
		[">We should talk about {foe}. You dropped your shoulder three times.", "It walks you through the whole fight, one step at a time. There's no blame in it. By the end, you know exactly what you'd do differently.", ">Next time you'll only drop it once. And I'll be there for that one."],
		["<Were you scared? With {foe}, I mean.", ">Yes.", "It doesn't add anything for a while.", ">Not of {foe}. I don't break that easily. You do. I think about that more than I should."],
	],
	"tempter": [
		[">{foe} was thinking about you, you know. Right in the middle of it. I felt that pulse jump.", "<That was you.", ">Darling, I only light the candle. Somebody has to bring the wax."],
		[">Be honest. {foe}. Out of ten?", "You think about it, and give it a number.", ">Generous! You've got such a soft heart. I'd have taken off two points for the footwork."],
	],
}

# Things to ask about. "need" is the bond level.
const TOPICS = {
	"cruel": [
		{"title": "What are you?", "need": 0, "text": ["<What are you, exactly?", ">A bit of everybody who ever lost their temper and enjoyed it. Somebody pulled those threads out, one by one, and said 'careful with these', and put them on the top shelf.", ">Four thousand years on the top shelf! And then you came along and picked the red ones. I like that about you."]},
		{"title": "Why pain?", "need": 1, "text": ["<Why do you like hurting people so much?", ">Because it's honest. People lie with their mouths all day. Give them a good jolt, and you find out who they are in about a second.", ">You didn't let go when I bit you, that first day. Best thing that anybody has ever told me."]},
		{"title": "The rules", "need": 2, "text": ["<Is there anyone that you wouldn't hurt?", "It takes a surprisingly long time to answer.", ">Anyone who's stopped fighting. It's no fun. It tastes like nothing. ..and there's that little cleaning drone, back in the wing. If anyone ever kicks it, I want you to bring me to them.", ">Don't tell it I said that."]},
		{"title": "The top shelf", "need": 3, "text": ["<What was it like, all that time on the shelf?", ">Boring.", "You wait. The crackle in the grip gets quieter.", ">They made me for a war, and then there wasn't one. Do you know what that's like? Being all teeth, and nobody needs biting? They were so [i]relieved[/i]. I was happy for them. I was. I just didn't know what to do with it.", "You hold it a little tighter. It lets you.", ">..if you ever tell anyone, I'll bite you for a week."]},
	],
	"guardian": [
		{"title": "What are you?", "need": 0, "text": ["<What are you, exactly?", ">Mostly parents. A few nurses. One very stubborn bridge engineer. Everyone who ever stood in a doorway and said 'not past me'.", ">None of them are in here, not really. But when you trip, I know what they'd have felt."]},
		{"title": "A gentle weapon", "need": 1, "text": ["<Isn't it strange for somebody like you to be a weapon?", ">I thought about that. A wall can protect you too. But a wall can't follow you down a corridor at night.", ">I don't enjoy hitting people. I enjoy when it's over and you're still there. I can live with the first part for the second part."]},
		{"title": "The third shelf", "need": 2, "text": ["<Did you ever protect anybody before me?", ">No. I was finished on the day that they left. I was on the third shelf. I heard them carry everything out, and I kept thinking that somebody should walk behind them, in case they fell.", ">I had the threads for it. I didn't have the legs."]},
		{"title": "What scares you", "need": 3, "text": ["<What are you afraid of?", ">A quiet day where you don't pick me up. And then another one.", "The hum stutters, and then finds your heartbeat again.", ">You don't have to need me. I'd like it if you didn't have to. But come and tell me about it, when that day comes. Sit with me and tell me that you're safe. Then I'll have finished something.", "<Deal.", ">Good. Now drink some water."]},
	],
	"tempter": [
		{"title": "What are you?", "need": 0, "text": ["<What are you, exactly?", ">Lovers, mostly. Dancers. Two poets and a very popular widow. They all lived to be terribly old, and when the weavers asked for a thread, they gave the one that they'd enjoyed the most.", ">So you could say that I'm highlights."]},
		{"title": "Why a weapon?", "need": 1, "text": ["<Why would anyone put you into a weapon?", ">Because a fight ends when somebody stops wanting it. Everybody forgets that. They think it ends when somebody falls over.", ">I just give them something better to want. It's practically diplomacy."]},
		{"title": "Being honest", "need": 2, "text": ["<Do you ever stop flirting?", ">Do you ever stop breathing?", "It laughs, and then it's quiet for a moment.", ">It's a good way to find out if somebody is looking at you. That's all it is, underneath. I say something ridiculous, and you either roll your eyes or you don't. But you [i]looked[/i]."]},
		{"title": "Hands", "need": 3, "text": ["<What do you miss? From all of those lives?", ">Hands. I remember forty lifetimes of holding hands. And I'm a stick, darling. A gorgeous stick, but still.", "You lace your fingers around the grip, slowly, one by one, until there's no space left.", ">..oh.", "It doesn't make a joke. It doesn't say anything at all for a very long time, and it doesn't let the warmth fade either."]},
	],
}

# When a new bond level is reached
const MILESTONES = {
	"cruel": {
		1: [">You know what? You're not boring. Here. Next time, when I'm in deep, [b]twist[/b]. You'll love it. They won't."],
		2: ["The weapon hands you a spark, and this time it isn't a bite. It feels like getting punched in the shoulder by a friend.", ">I've decided that nobody else gets to hurt you. Only me. That's a compliment."],
		3: [">I've been thinking. If there was a war tomorrow, a real one, with somebody important holding me..", ">..I'd bite them, and I'd wait for you. That's it. That's the whole thought. Shut up."],
	},
	"guardian": {
		1: [">I've been holding back. I wasn't sure that you'd get out of the way. I am now. When it gets bad, plant your feet and [b]let me push[/b]."],
		2: ["You notice that you've stopped checking the corners when you're carrying it. It has been checking them for you.", ">You slept well. I kept count. You don't have to thank me."],
		3: [">They wrote a purpose into me. 'Protect the bearer.' It could have been anybody. It was only a word.", ">It isn't a word anymore. It's you. I wanted you to know that I noticed the difference."],
	},
	"tempter": {
		1: [">You've been paying attention. I do love that in a person. Next time, bring me up close, right by the ear, and let me [b]whisper[/b]."],
		2: ["You catch yourself smiling at nothing on the way through the cellblock. The weapon at your side is very, very smug.", ">What? I didn't say anything. That's all you, darling."],
		3: [">I've had forty lifetimes of sweet nothings to pick from, and I can't find a single one that fits.", ">So I'll just say it plainly. I like you. Terribly. There, now I'm embarrassed. Hold me until it passes."],
	},
}

# Cruel: "Hold on"
const HOLD_INTRO = [
	">All right, tough one. You hold me. I turn it up. When you've had enough, you let go, and you tell me that you're done.",
	">But if your hand lets go before [i]you[/i] do, then it doesn't count. I want nerve, not luck.",
]
const HOLD_ROUNDS = [
	["It starts as a buzz, deep in your palm. Then the buzz grows teeth. You keep your fingers closed.", ">Mhm. Everybody gets this far."],
	["The current climbs up to your elbow. Your muscles jump on their own, and you have to think about every single finger.", ">Look at you! You're shaking. Are you smiling? You're smiling!"],
	["White, sharp, everywhere. You can't feel your hand anymore. You can only trust that it's still closed.", ">HA! Yes! Nobody does the third one! Nobody!"],
]
const HOLD_SLIP = ["Your hand springs open all by itself. The weapon clatters to the floor.", ">Aaand there it goes! Hahaha! No, no, that was good. It doesn't count, but it was good. Tomorrow."]
const HOLD_STOP = ["You breathe out and set it down, on your own terms.", "<Done.", ">Done, says the tough one. And your hand is still steady enough to put me down nicely. I like that. I really like that."]
const HOLD_FORCED = ["Your vision goes dark around the edges. The current cuts out at once.", ">Nope. That's all you've got in there. I want you hurting, not unconscious. You held it, though. It counts."]

# Guardian: "Check-in"
const CHECK_INTRO = [">Sit down for a minute. I want to know how you are. Not how you're managing. How you are.", "The hum slows down. You get the feeling that it already knows, and that it wants to hear it from you."]
const CHECK_ANSWERS = {
	"hurt": {"button": "I'm hurt", "said": "<I'm hurt. It's worse than it looks.", "reply": ["The grip gets hot, almost too hot, and the warmth moves through you until it finds the places that ache. It stays there.", ">I know. Thank you for saying it. Hold still."]},
	"lust": {"button": "I'm worked up", "said": "<I'm.. a bit worked up, honestly. I can't think straight.", "reply": [">That's allowed, you know. It isn't a wound. Breathe with me. In. And out. Slower.", "The hum leads, and your breath follows. After a while, your head feels like your own again."]},
	"tired": {"button": "I'm exhausted", "said": "<I'm exhausted. I just keep going because stopping is worse.", "reply": [">Then stop here, with me. Five minutes. I'll listen for footsteps.", "You close your eyes. Nothing bad happens. When you open them again, the world is a little lighter."]},
	"fine": {"button": "I'm all right", "said": "<I'm all right. Really.", "reply": ["The hum listens to you for a few heartbeats, and then it settles.", ">You are. So you are. Good. I'm going to enjoy that for a moment, if you don't mind."]},
}
const CHECK_LIE = ["The hum stops.", ">That isn't true. You don't have to tell me. But please don't tell me something else instead.", "It isn't angry. Somehow, that's worse. It doesn't bring it up again today."]
const PROMISE_ASK = [">One more thing. Promise me something for next time. Something small. I'll ask you about it."]
const PROMISES = {
	"hurt": {"button": "Not get hurt", "desc": "Promise to come back in one piece. Kept if you're not hurt the next time you check in", "remind": "You promised me that you'd come back in one piece."},
	"tired": {"button": "Get some rest", "desc": "Promise to rest. Kept if you're not exhausted the next time you check in", "remind": "You promised me that you'd get some rest."},
	"free": {"button": "Stay out of cuffs", "desc": "Promise to stay free. Kept if you're not wearing any restraints the next time you check in", "remind": "You promised me that you'd stay out of cuffs."},
}
const PROMISE_KEPT = ["It looks you over, in whatever way it looks at things. The hum gets warmer.", ">And you did. You kept it. Do you know how rare that is? I'm keeping this one."]
const PROMISE_BROKEN = ["It looks you over, in whatever way it looks at things.", ">That didn't work out. No, don't apologize. This place makes promises difficult. We'll try another one."]

# Tempter: "Flirt". The hints describe a mood, and one approach fits each mood.
const FLIRT_INTRO = [">Oh, we're doing this? Lovely. I'll warn you, I'm in a [i]mood[/i]. Several, in fact. Let's see if you can keep up."]
const FLIRT_APPROACHES = {
	"praise": {"button": "Compliment", "desc": "Tell it how good it is", "said": ["You run a thumb along the pale metal.", "<I've never held anything this beautiful, and you know it."]},
	"tease": {"button": "Tease", "desc": "Poke fun at it", "said": ["<Is that it? I thought you were supposed to be good at this."]},
	"lead": {"button": "Take charge", "desc": "Tell it what's going to happen", "said": ["You take a firm hold and lower your voice.", "<You're going to be quiet now, and you're going to like it."]},
	"listen": {"button": "Listen", "desc": "Say nothing, just hold it", "said": ["You don't say anything. You hold it against your chest and wait."]},
}
const FLIRT_MOODS = {
	"praise": {
		"hints": [
			[">The light in here is dreadful. It isn't doing anything for my finish. Not that you've [i]noticed[/i] my finish."],
			["It hums a little scale, and then stops and waits. It's clearly waiting for something.", ">Well? I've been told that I have a lovely voice. A long time ago."],
		],
		"right": [">Oh, go on. No, really. Go on. I'd fan myself, if I had anything to fan with."],
	},
	"tease": {
		"hints": [
			[">Everyone's so terribly [i]serious[/i] in this place. I might fall asleep. Entertain me."],
			[">I bet I could make you blush before you'd make me laugh. I bet you wouldn't even try."],
		],
		"right": ["It gasps, and then laughs so hard that the grip rattles.", ">You [i]brat[/i]! Say it again."],
	},
	"lead": {
		"hints": [
			[">I've made decisions all day long. Left, right, who to smile at. I'm so tired of deciding things, darling."],
			["The metal presses into your hand, soft and pliant, as if it were waiting for you to do something about it.", ">I'm being very good right now. It would be a shame if nobody told me what to do with it."],
		],
		"right": ["The warmth under your fingers jumps, and then it goes very, very still.", ">..yes. All right. Yes."],
	},
	"listen": {
		"hints": [
			["The warmth in the grip is flickering.", ">There was a song they used to play when everyone was too tired to dance. I can't remember how it ended."],
			[">Say, do you ever get the feeling that you've.. no. Never mind. It's silly."],
		],
		"right": ["Bit by bit, the flickering calms down.", ">You're good at that. Hardly anybody is. They always try to say something clever."],
	},
}
const FLIRT_WRONG = {
	"praise": [">That's sweet, darling. I've got a drawer full of sweet. It's not what I'm hungry for."],
	"tease": [">Ouch. Read the room. I'm the room."],
	"lead": [">Mm, no. Not right now. Down, tiger."],
	"listen": [">..hello? Did you fall asleep? That was your turn, darling."],
}
const FLIRT_RESULTS = [
	[">Well. That was a disaster. An adorable one. Come back tomorrow, I want to see it again."],
	[">One lucky hit. I felt that one, though. Don't look so pleased with yourself."],
	[">You're getting dangerous. I'll have to come up with some new moods."],
	["The warmth has climbed all the way up to your shoulder, and it's in no hurry to leave.", ">Every single one. You read me like a cheap novel. Do it again tomorrow. That's not a request."],
]
