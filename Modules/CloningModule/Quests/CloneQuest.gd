extends QuestBase

const CloningMod = preload("res://Modules/CloningModule/Module.gd")
const CloneLabDB = preload("res://Modules/CloningModule/CloneLabDB.gd")
const CloneDNA = preload("res://Modules/CloningModule/CloneDNA.gd")

func _init():
	id = "CloneQuest"

func getStage() -> int:
	return GlobalRegistry.getModule("CloningModule").getStage()

func getVisibleName():
	return "The Sealed Shaft"

func getProgress():
	var result = []
	var stage = getStage()
	
	if(stage >= CloningMod.STAGE_BREACH):
		result.append("A crazed inmate broke out of a sealed shaft in the mines. The guards claim it's a gas leak. It isn't.")
	if(stage == CloningMod.STAGE_BREACH):
		result.append("Someone is going to notice that I saw it. I should get some sleep and see what tomorrow brings.")
	if(stage == CloningMod.STAGE_OFFER):
		result.append("An AlphaTech executive called Harrow wants me to go down there and stop the source of the radiation. If I change my mind, I can talk to the guard at the blast door in the mineshafts.")
	if(stage >= CloningMod.STAGE_DESCENT):
		result.append("I agreed to go down the shaft for Harrow and shut down the source of the radiation.")
	if(stage == CloningMod.STAGE_DESCENT):
		result.append("The blast door is in the mineshafts. The radiation builds up the longer I stay, so I should leave when it gets too strong. The ferals I beat stay down for a few days.")
	if(stage >= CloningMod.STAGE_CORE):
		result.append("At the bottom, there's a damaged alien energy source next to a sealed door.")
	if(stage == CloningMod.STAGE_CORE):
		result.append("It needs "+str(CloningMod.COUPLINGS_NEEDED)+" power couplings, which are somewhere in the shaft. I have "+str(GM.pc.getInventory().getXOfTotal("CloneCoreCoupling"))+".")
	if(stage >= CloningMod.STAGE_ESCAPE):
		result.append("I repaired it, and Harrow's men ambushed me. He wanted to have me lobotomized. Ellis saved me, and died for it. He left me his datapad.")
	if(stage == CloningMod.STAGE_ESCAPE):
		result.append("I need to fight my way out of this private level.")
	if(stage >= CloningMod.STAGE_RESTORE):
		result.append("I escaped. Harrow can't touch me as long as I have the recording. The way to the bio-lab is through the mineshafts.")
	if(stage == CloningMod.STAGE_RESTORE):
		result.append("With Ellis' notes I can restore the bio-lab, one day of work at a time. Sections restored: "+str(CloneLabDB.getRestoredAmount())+"/"+str(CloneLabDB.SECTIONS.size()))
	if(stage >= CloningMod.STAGE_CLONING):
		result.append("The cloning chamber works again.")
	if(stage == CloningMod.STAGE_CLONING):
		if(CloneDNA.getVat().empty()):
			result.append("Ellis' own DNA profile is on the datapad. I can bring him back.")
		else:
			result.append("A clone is growing in the vat. It takes "+str(CloningMod.GROW_DAYS)+" days.")
	if(stage >= CloningMod.STAGE_REVIVED):
		result.append("Ellis is back. With DNA scanners from the genetics bench and a sample of cum, girlcum or breast milk, I can clone anybody else too.")
	
	return result

func isVisible():
	return getStage() >= CloningMod.STAGE_BREACH

func isCompleted():
	return getStage() >= CloningMod.STAGE_REVIVED

func isMainQuest():
	return false
