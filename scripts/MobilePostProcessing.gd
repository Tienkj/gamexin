extends Node

const MOBILE_POST_PROCESS_SHADER := preload("res://main player/mobile_post_process.gdshader")

func _ready() -> void:
	if OS.has_feature("mobile"):
		get_tree().node_added.connect(_on_node_added)

func _on_node_added(node: Node) -> void:
	if node.name == "post processing":
		call_deferred("_merge_post_process_passes", node)

func _merge_post_process_passes(post_processing: Node) -> void:
	if not is_instance_valid(post_processing):
		return

	var vignette_rect := post_processing.get_node_or_null("vignette/BackBufferCopy/ColorRect") as ColorRect
	var posterization := post_processing.get_node_or_null("posterization test") as Control
	if vignette_rect == null or posterization == null:
		return

	var material := ShaderMaterial.new()
	material.shader = MOBILE_POST_PROCESS_SHADER
	material.set_shader_parameter("vignette_intensity", 0.075)
	material.set_shader_parameter("vignette_opacity", 1.0)
	material.set_shader_parameter("posterization_levels", 15.0)
	vignette_rect.material = material
	posterization.visible = false
