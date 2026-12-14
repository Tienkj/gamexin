extends Node

const MOBILE_POST_PROCESS_SHADER := preload("res://main player/mobile_post_process.gdshader")

func _ready() -> void:
	get_tree().current_scene_changed.connect(_on_current_scene_changed)
	if get_tree().current_scene != null:
		_on_current_scene_changed(get_tree().current_scene)

func _on_current_scene_changed(scene: Node) -> void:
	if scene == null or not OS.has_feature("mobile"):
		return
	call_deferred("_merge_post_process_passes", scene)

func _merge_post_process_passes(scene: Node) -> void:
	if not is_instance_valid(scene):
		return

	for post_processing in scene.find_children("post processing", "", true, false):
		var vignette_rect := post_processing.get_node_or_null("vignette/BackBufferCopy/ColorRect") as ColorRect
		var posterization := post_processing.get_node_or_null("posterization test") as Control
		if vignette_rect == null or posterization == null:
			continue

		var material := ShaderMaterial.new()
		material.shader = MOBILE_POST_PROCESS_SHADER
		material.set_shader_parameter("vignette_intensity", 0.075)
		material.set_shader_parameter("vignette_opacity", 1.0)
		material.set_shader_parameter("posterization_levels", 15.0)
		vignette_rect.material = material
		posterization.visible = false
