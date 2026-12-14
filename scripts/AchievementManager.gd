class_name Achievement extends Node

func UnlockAchievement(apiname : String):
	var steam_api = Engine.get_singleton("Steam")
	if steam_api == null:
		return
	steam_api.call("setAchievement", apiname)
	steam_api.call("storeStats")

func ClearAchievement(apiname : String):
	var steam_api = Engine.get_singleton("Steam")
	if steam_api == null:
		return
	steam_api.call("clearAchievement", apiname)
	steam_api.call("storeStats")
