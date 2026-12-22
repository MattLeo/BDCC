extends SkillBase

# Placeholder skill tree. Its level only comes from the android's love or
# domination meter (see doDailyInteraction in Module.gd), never from experience.

func _init():
	id = "Integration"

func getVisibleName():
	return "Integration"

func getVisibleDescription():
	return "How closely your mind and the android's have grown together. This can't be trained. You gain a level each time your bond with the android reaches a new threshold."

func getLevelCap():
	return 5

func addExperience(_addexp: int, _activityID = null):
	pass

func getPerkTiers():
	return [
		[1],
		[2],
		[4],
	]
