extends QuestBase

const CyberMod = preload("res://Modules/CyberneticsModule/Module.gd")

func _init():
	id = "CyberSignalQuest"

func getStage() -> int:
	var stage = GM.main.getModuleFlag("CyberneticsModule", "questStage", 0)
	if(stage == null):
		return 0
	return int(stage)

func getVisibleName():
	return "Signal in the Rock"

func getProgress():
	var result = []
	var stage = getStage()
	
	if(stage >= 1):
		result.append("Ellis, an AlphaTech engineer, has picked up a faint signal coming from somewhere inside the asteroid. The new mineshafts brought it into range.")
	if(stage == 1):
		result.append("I told him I'd think about helping. He's still scanning the walls in the mineshafts.")
	if(stage >= 2):
		var progress = GM.main.getModuleFlag("CyberneticsModule", "signalProgress", 0)
		var percent = int(min(100.0, 100.0 * float(progress) / float(CyberMod.SIGNAL_NEEDED)))
		if(stage == 2):
			result.append("I agreed to help Ellis find the source. Searching the tunnels with him helps the most (once a day), but every normal shift in the mines gets me closer too. Signal triangulated: "+str(percent)+"%")
		else:
			result.append("We triangulated the signal. It's coming from behind a wall at the end of an old side tunnel.")
	if(stage == 3):
		result.append("Ellis is waiting for me in the mineshafts so we can dig through to the source.")
	if(stage >= 4):
		result.append("We broke into a lab that was buried in the asteroid before AlphaTech ever built the prison.")
	if(stage == 4):
		var shaft = GM.main.getModuleFlag("CyberneticsModule", "shaftProgress", 0)
		result.append("The crawl tunnel is too unstable to keep using. Ellis wants to build a proper elevator shaft and entrance. I can help him in the lab's workshop, once a day. Shaft progress: "+str(shaft)+"/"+str(CyberMod.SHAFT_NEEDED))
	if(stage >= 5):
		result.append("The elevator shaft is finished. The old lab is now a stop on the main elevator.")
		result.append("With the lab powered, Ellis and I can build cybernetic implants at the workbench and install them with the implant machine. Materials can be salvaged in the lab's records room or found while mining.")
	
	return result

func isVisible():
	return getStage() >= 1

func isCompleted():
	return getStage() >= 5

func isMainQuest():
	return false
