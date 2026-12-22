extends QuestBase

const AIWingMod = preload("res://Modules/AIWingModule/Module.gd")
const AiwWingDB = preload("res://Modules/AIWingModule/AiwWingDB.gd")
const AiwBody = preload("res://Modules/AIWingModule/AiwBody.gd")

func _init():
	id = "AiwQuest"

func getModule():
	return GlobalRegistry.getModule("AIWingModule")

func getVisibleName():
	return "The Mind in the Ring"

func getProgress():
	var result = []
	var module = getModule()
	var stage = module.getStage()
	var androidName = module.getAndroidName()
	
	result.append("The energy source at the bottom of the sealed shaft is alive. It has been alone for thousands of years, and it's furious about it.")
	if(stage == AIWingMod.STAGE_CONTACT):
		result.append("I should go back to the core chamber and talk to it, once a day. Talks: "+str(GM.main.getModuleFlag("AIWingModule", "talksDone", 0))+"/"+str(AIWingMod.TALKS_NEEDED))
	if(stage >= AIWingMod.STAGE_WING):
		result.append("Its name is Keeper. It let me into the third wing, where the builders made minds and gave them machines to live in.")
	if(stage == AIWingMod.STAGE_WING):
		result.append("I can restore the wing, one day of work at a time. Sections restored: "+str(AiwWingDB.getRestoredAmount())+"/"+str(AiwWingDB.SECTIONS.size()))
	if(stage == AIWingMod.STAGE_BODY):
		result.append("The body forge works. I can design a body for Keeper there. Materials needed: "+AiwWingDB.getMaterialsText(AiwBody.BUILD_MATERIALS))
	if(stage >= AIWingMod.STAGE_AWAKE):
		result.append("Keeper left the ring and has a body now.")
	if(stage == AIWingMod.STAGE_AWAKE):
		result.append("I still owe "+androidName+" an answer about what we're going to be to each other.")
	if(stage >= AIWingMod.STAGE_ROUTE):
		result.append(module.getMeterName()+": "+str(module.getMeter())+"/"+str(AIWingMod.METER_MAX))
	if(stage == AIWingMod.STAGE_ROUTE):
		result.append("I can spend time with "+androidName+" in the third wing once a day.")
	if(stage == AIWingMod.STAGE_CAP):
		result.append(androidName+" seemed to be thinking about something. I should leave the third wing and come back another time.")
	if(stage >= AIWingMod.STAGE_RECORD):
		result.append(androidName+" found the complete DNA of one of the builders. It can be cloned, but not changed. (To be continued)")
	return result

func isVisible():
	return getModule().getStage() >= AIWingMod.STAGE_CONTACT

func isCompleted():
	return getModule().getStage() >= AIWingMod.STAGE_RECORD

func isMainQuest():
	return false
