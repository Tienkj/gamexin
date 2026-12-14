extends CanvasLayer

var cheat_enabled := false
var show_full_magazine := false
var tracked_spawner: ShellSpawner
var tracked_scene: Node
var panel_root: PanelContainer
var button: Button
var readout: Label
var actions: VBoxContainer
var previous_mouse_mode := Input.MOUSE_MODE_CAPTURED

func _ready() -> void:
	layer = 100
	panel_root = PanelContainer.new()
	panel_root.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	panel_root.offset_left = -248
	panel_root.offset_right = -12
	panel_root.offset_top = 12
	panel_root.offset_bottom = 54
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.04, 0.04, 0.04, 0.92)
	panel_style.border_color = Color(0.8, 0.12, 0.12, 1.0)
	panel_style.set_border_width_all(1)
	panel_style.set_content_margin_all(4)
	panel_root.add_theme_stylebox_override("panel", panel_style)
	add_child(panel_root)

	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 3)
	panel_root.add_child(stack)

	button = Button.new()
	button.text = "HACK: TẮT"
	button.tooltip_text = "Bật bảng hack (F6)"
	button.add_theme_font_size_override("font_size", 12)
	button.pressed.connect(_toggle_cheat)
	stack.add_child(button)

	actions = VBoxContainer.new()
	actions.add_theme_constant_override("separation", 3)
	stack.add_child(actions)
	readout = Label.new()
	readout.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	readout.add_theme_font_size_override("font_size", 12)
	readout.add_theme_color_override("font_color", Color(1.0, 0.3, 0.3))
	actions.add_child(readout)
	_add_action("Xem cả băng đạn", _toggle_magazine)
	_add_action("Ép viên tiếp theo: đạn rỗng", _force_blank)
	_add_action("Ép viên tiếp theo: đạn thật", _force_live)
	_add_action("Hồi đầy máu", _heal_player)
	_add_action("Thêm 3 lượt nhặt đồ ở vòng sau", _add_next_round_items)
	_add_action("Hạ nhà cái", _defeat_dealer)
	actions.visible = false
	visible = true

func _add_action(title: String, callback: Callable) -> void:
	var action_button := Button.new()
	action_button.text = title
	action_button.add_theme_font_size_override("font_size", 11)
	action_button.pressed.connect(callback)
	actions.add_child(action_button)

func _process(_delta: float) -> void:
	var current := get_tree().current_scene
	if current != tracked_scene or (tracked_spawner != null and not is_instance_valid(tracked_spawner)):
		tracked_scene = current
		tracked_spawner = _find_spawner(current) if current != null else null
	if cheat_enabled:
		_refresh_readout()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F6:
		_toggle_cheat()
		get_viewport().set_input_as_handled()

func _find_spawner(node: Node) -> ShellSpawner:
	if node is ShellSpawner:
		return node
	for child in node.get_children():
		var result := _find_spawner(child)
		if result != null:
			return result
	return null

func _toggle_cheat() -> void:
	cheat_enabled = not cheat_enabled
	button.text = "HACK: BẬT" if cheat_enabled else "HACK: TẮT"
	actions.visible = cheat_enabled
	panel_root.offset_bottom = 250 if cheat_enabled else 54
	if cheat_enabled:
		previous_mouse_mode = Input.mouse_mode
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = previous_mouse_mode
	_refresh_readout()

func _toggle_magazine() -> void:
	show_full_magazine = not show_full_magazine
	_refresh_readout()

func _force_blank() -> void:
	_set_next_shell("blank")

func _force_live() -> void:
	_set_next_shell("live")

func _set_next_shell(shell_type: String) -> void:
	if tracked_spawner == null or tracked_spawner.sequenceArray.is_empty():
		return
	tracked_spawner.sequenceArray[0] = shell_type
	_refresh_readout()

func _heal_player() -> void:
	var round_manager := _get_round_manager()
	if round_manager == null or round_manager.roundArray.is_empty():
		return
	round_manager.health_player = round_manager.roundArray[round_manager.currentRound].startingHealth
	round_manager.healthCounter.UpdateDisplay()
	readout.text = "Đã hồi đầy máu."

func _add_next_round_items() -> void:
	var round_manager := _get_round_manager()
	if round_manager == null or round_manager.roundArray.is_empty():
		return
	if round_manager.currentRound + 1 >= round_manager.roundArray.size():
		readout.text = "Không còn vòng kế để thêm vật phẩm."
		return
	var round_data = round_manager.roundArray[round_manager.currentRound + 1]
	round_data.numberOfItemsToGrab = mini(round_data.numberOfItemsToGrab + 3, 8)
	round_data.usingItems = true
	readout.text = "Vòng sau: thêm tối đa 3 lượt nhặt đồ."

func _defeat_dealer() -> void:
	var round_manager := _get_round_manager()
	if round_manager == null or round_manager.health_opponent <= 0:
		return
	round_manager.health_opponent = 0
	round_manager.OutOfHealth("dealer")
	readout.text = "Nhà cái đã bị hạ."

func _get_round_manager() -> RoundManager:
	if tracked_spawner == null:
		return null
	return tracked_spawner.roundManager

func _refresh_readout() -> void:
	if not cheat_enabled:
		return
	if tracked_spawner == null or tracked_spawner.sequenceArray.is_empty():
		readout.text = "Băng đạn đang trống."
		return
	var sequence: Array[String] = tracked_spawner.sequenceArray
	if show_full_magazine:
		var display: Array[String] = []
		for shell in sequence:
			display.append("T" if shell == "live" else "R")
		readout.text = "Băng đạn (T thật / R rỗng): " + " · ".join(PackedStringArray(display))
	else:
		var next_shell: String = sequence[0]
		readout.text = "Đạn tiếp: ĐẠN THẬT" if next_shell == "live" else "Đạn tiếp: ĐẠN RỖNG"
