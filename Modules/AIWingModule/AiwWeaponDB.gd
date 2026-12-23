extends Reference

# The sentient weapon. There is one weapon body and several minds that can live
# in it, one at a time. Everything about a mind (name, bond, promises) is kept in
# module flags and not on the item, so it survives losing the item.

const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")

const ITEM_ID = "AiwWeapon"
const STASH_ID = "playerstash"

# ---- Balance. Everything that's likely to need tuning is in this block ----

const BODY_MATERIALS = {"CyberScrapAlloy": 3, "CyberPowerCell": 1}   # the weapon itself, paid once
const MIND_MATERIALS = {"CyberCircuitBoard": 2}                       # each new mind

const BOND_LEVELS = [0, 5, 12, 20]   # bond needed for each bond level
const BOND_MAX = 20
const SPECIAL_LEVEL = 1              # bond level that unlocks the special attack
const DAMAGE_PER_LEVEL = 2           # added to both attacks for every bond level
const FIGHT_TALK_BOND = 1            # talking about a fight, once per day

const SPECIAL_STAMINA = 25           # stamina cost of every special attack

# "special" mirrors the normal attack. Compare: the stun baton does 30-40.
const COMBAT = {
	"cruel": {
		"damage": [18, 26], "bleed_chance": 35,
		"hurt_level": 0.5, "hurt_mult": 1.3,      # more damage to enemies above this pain level
		"special_damage": [30, 40], "special_bleed_turns": 5,
	},
	"guardian": {
		"damage": [14, 20], "guard_chance": 30,
		"guard_block": 40,                         # % less physical damage until your next turn
		"special_damage": [10, 16], "special_stun_chance": 60, "special_block": 60,
	},
	"tempter": {
		"damage": [14, 20],                        # lust damage
		"special_damage": [24, 34], "special_weak_chance": 50, "special_weak_turns": 3,
	},
}

# Cruel: "Hold on". Each round costs pain and adds 1 bond to what's at stake.
const HOLD_PAIN = 8
const HOLD_SLIP_CHANCES = [10, 25, 45]   # chance to let go by accident, per round

# Guardian: "Check-in"
const CHECK_HURT = 0.3      # pain level that counts as hurt
const CHECK_LUST = 0.5      # lust level that counts as worked up
const CHECK_TIRED = 0.4     # stamina level that counts as tired
const CHECK_BOND = 1        # for an honest answer
const CHECK_RELIEF = 15     # pain or lust removed, or stamina given
const PROMISE_BOND = 1      # for a promise that was kept

# Tempter: "Flirt". Three rounds, 1 bond for each one you read correctly.
const FLIRT_ROUNDS = 3
const FLIRT_LUST = 5

# ---- End of balance ----

const BOND_LEVEL_NAMES = ["Strangers", "Familiar", "Trusted", "Inseparable"]

const MINDS = {
	"cruel": {
		"name": "Cruel",
		"default_name": "Thorn",
		"chat_color": "#FF6B6B",
		"item_color": Color("#ff8a8a"),
		"desc": "Loves a fight and hates a boring one. Makes enemies bleed, and hits harder once they're hurting.",
		"special_name": "Twist",
		"special_desc": "Drives the current in deep and turns it. Always causes heavy bleeding.",
		"interaction": "Respects nerve. You earn its bond by holding on while it hurts you.",
		"woken": [
			"The threads that you've picked are red and rough, and they snag on your fingers on the way out of the loom.",
			"The metal arms press the bead into the grip. For a moment, nothing happens. Then the weapon bites you, a quick little spark right in the palm.",
			">Ha! You flinched. Oh, we're going to have so much fun. Who are we hitting?",
		],
	},
	"guardian": {
		"name": "Protective",
		"default_name": "Bastion",
		"chat_color": "#7FC8FF",
		"item_color": Color("#8fd0ff"),
		"desc": "Fights to keep you standing. Hits lighter, but can shield you and stun your enemies.",
		"special_name": "Stand back",
		"special_desc": "A wide burst of force that can stun the enemy, and shields you from physical attacks until your next turn.",
		"interaction": "Values honesty. You earn its bond by telling it how you really are and by keeping your promises.",
		"woken": [
			"The threads that you've picked are thick and blue, and warm, like something that has been held for a long time.",
			"The metal arms set the bead into the grip. The weapon hums once, low, and you feel the hum travel up your arm, across your shoulders and back down again.",
			">Two old fractures. One bad shoulder. And you haven't been drinking enough water. Hello. I'm yours. We'll work on it.",
		],
	},
	"tempter": {
		"name": "Seductive",
		"default_name": "Velvet",
		"chat_color": "#FF9BE8",
		"item_color": Color("#ffa6ec"),
		"desc": "Would rather make them weak in the knees than break them. Does lust damage instead of pain.",
		"special_name": "Whisper",
		"special_desc": "Lets it speak straight into the enemy's nerves. Does a lot of lust damage and can leave them weakened.",
		"interaction": "Wants to be read. You earn its bond by noticing the mood it's in and flirting back the right way.",
		"woken": [
			"The threads that you've picked are dark pink and slide through your fingers like water. The label on the spool says that everyone who gave one had lived long and well, and regretted very little.",
			"The metal arms ease the bead into the grip. The weapon shivers, and then its warmth settles into your hand as if it had always belonged there.",
			">Mmm. Good grip. Firm, but you're not strangling me. Somebody has done this before.",
		],
	},
}

static func getFlag(flagID:String, defaultValue):
	return GM.main.getModuleFlag("AIWingModule", flagID, defaultValue)

static func getActiveID() -> String:
	# Items can be created before there is a game, by the registry for example
	if(GM.main == null || !is_instance_valid(GM.main)):
		return ""
	var mindID = getFlag("weaponActive", "")
	return mindID if MINDS.has(mindID) else ""

static func setActiveID(mindID:String):
	GM.main.setModuleFlag("AIWingModule", "weaponActive", mindID)

static func hasMind(mindID:String) -> bool:
	return getFlag("weaponMinds", {}).has(mindID)

static func getValue(mindID:String, key:String, defaultValue):
	return getFlag("weaponMinds", {}).get(mindID, {}).get(key, defaultValue)

static func setValue(mindID:String, key:String, value):
	var minds = getFlag("weaponMinds", {}).duplicate(true)
	if(!minds.has(mindID)):
		minds[mindID] = {}
	minds[mindID][key] = value
	GM.main.setModuleFlag("AIWingModule", "weaponMinds", minds)

static func addMind(mindID:String):
	setValue(mindID, "name", MINDS[mindID]["default_name"])

static func getName(mindID:String) -> String:
	if(!MINDS.has(mindID)):
		return "Empty weapon"
	return getValue(mindID, "name", MINDS[mindID]["default_name"])

static func getBond(mindID:String) -> int:
	return int(getValue(mindID, "bond", 0))

static func getLevelForBond(bond:int) -> int:
	var result = 0
	for i in range(BOND_LEVELS.size()):
		if(bond >= BOND_LEVELS[i]):
			result = i
	return result

static func getBondLevel(mindID:String) -> int:
	return getLevelForBond(getBond(mindID))

static func getBondText(mindID:String) -> String:
	return BOND_LEVEL_NAMES[getBondLevel(mindID)]+" ("+str(getBond(mindID))+"/"+str(BOND_MAX)+")"

# Returns the bond level that was just reached, or 0
static func addBond(mindID:String, amount:int) -> int:
	var oldLevel = getBondLevel(mindID)
	setValue(mindID, "bond", Util.mini(BOND_MAX, getBond(mindID) + amount))
	var newLevel = getBondLevel(mindID)
	return newLevel if newLevel > oldLevel else 0

# "key" is lastBondDay (the mind's own way of bonding) or lastFightTalkDay
static func isDoneToday(mindID:String, key:String) -> bool:
	return int(getValue(mindID, key, -1)) == GM.main.getDays()

static func markDoneToday(mindID:String, key:String):
	setValue(mindID, key, GM.main.getDays())

static func getDamageRange(mindID:String, isSpecial:bool = false) -> Array:
	var damage = COMBAT[mindID]["special_damage" if isSpecial else "damage"]
	var bonus = getBondLevel(mindID) * DAMAGE_PER_LEVEL
	return [damage[0] + bonus, damage[1] + bonus]

static func hasSpecial(mindID:String) -> bool:
	return getBondLevel(mindID) >= SPECIAL_LEVEL

# Remembers the fight, so that the weapon can talk about it later
static func rememberFight(mindID:String, enemyName:String):
	setValue(mindID, "foe", enemyName)

static func hasBody() -> bool:
	return getFlag("weaponBuilt", false)

# True if the weapon was built, but the player doesn't have it anymore
static func isBodyLost() -> bool:
	if(!hasBody() || GM.pc.getInventory().hasItemID(ITEM_ID)):
		return false
	var stash = GlobalRegistry.getCharacter(STASH_ID)
	return stash == null || !stash.getInventory().hasItemID(ITEM_ID)

static func giveBody():
	GM.main.setModuleFlag("AIWingModule", "weaponBuilt", true)
	GM.pc.getInventory().addItem(GlobalRegistry.createItem(ITEM_ID))

# What waking this mind costs right now, with the body if there isn't one yet
static func getCost(mindID:String) -> Dictionary:
	var result = {}
	if(!hasBody()):
		result = BODY_MATERIALS.duplicate()
	if(!hasMind(mindID)):
		for itemID in MIND_MATERIALS:
			result[itemID] = int(result.get(itemID, 0)) + MIND_MATERIALS[itemID]
	return result
