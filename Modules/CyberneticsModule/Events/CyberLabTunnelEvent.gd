extends EventBase

func _init():
	id = "CyberLabTunnelEvent"

func registerTriggers(es):
	es.addTrigger(self, Trigger.EnteringRoom, "cyberlab_tunnel")

func run(_triggerID, _args):
	addButton("Crawl back", "Crawl up the tunnel to the mineshafts", "crawl")

func getPriority():
	return 0

func onButton(_method, _args):
	if(_method == "crawl"):
		runScene("CyberCrawlTunnelScene")
