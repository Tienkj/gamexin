class_name Achievement extends Node

func UnlockAchievement(apiname : String):
	if not Engine.has_singleton("Steam"):
		return
	var steam_api = Engine.get_singleton("Steam")
	steam_api.call("setAchievement", apiname)
	steam_api.call("storeStats")

func ClearAchievement(apiname : String):
	if not Engine.has_singleton("Steam"):
		return
	var steam_api = Engine.get_singleton("Steam")
	steam_api.call("clearAchievement", apiname)
	steam_api.call("storeStats")
