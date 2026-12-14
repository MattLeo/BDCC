extends SceneBase

func _init():
	sceneID = "CyberCrawlTunnelScene"

func _run():
	if(state == ""):
		if(GM.pc.getLocation() == "cyberlab_tunnel"):
			saynn("You get down on your hands and knees and crawl up the narrow tunnel. Gravel rains down every time you bump the ceiling. Eventually you squeeze out into the old side tunnel and make your way back to the mineshafts.")
		else:
			saynn("You head down the old side tunnel and crawl into the hole you and Ellis dug. It's a tight, dusty squeeze, but eventually the rock gives way to smooth white panels.")
		
		addButton("Continue", "Get up and dust yourself off", "move")

func _react(_action: String, _args):
	if(_action == "move"):
		processTime(10 * 60)
		var target = "cyberlab_tunnel"
		if(GM.pc.getLocation() == "cyberlab_tunnel"):
			target = "mining_shafts_entering"
		GM.pc.setLocation(target)
		aimCamera(target)
		endScene()
		return
	
	setState(_action)
