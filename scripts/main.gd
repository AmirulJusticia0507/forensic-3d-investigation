extends Node3D

const PlayerScene := preload("res://scenes/player.tscn")
const EvidenceScene := preload("res://scenes/evidence.tscn")
const CaseOSScript := preload("res://scripts/case_os.gd")

var player: CharacterBody3D
var prompt_label: Label
var toast_label: Label
var tool_label: Label
var toast_timer := 0.0
var case_os: Control
var menu_panel: PanelContainer
var continue_button: Button
var sensitivity_slider: HSlider


func _ready() -> void:
	_build_room()
	_build_ui()
	CaseState.clue_discovered.connect(_on_clue_found)
	player = PlayerScene.instantiate()
	player.position = Vector3(0, 0.1, 3)
	player.mouse_sensitivity = CaseState.mouse_sensitivity
	add_child(player)
	var clue_positions := {
		"ACCESS_CARD_01": Vector3(0, 1.55, -4.82),
		"FP_VAULT_01": Vector3(-3.5, 2.0, -2.72),
		"FP_CUP_01": Vector3(1.0, 1.42, -2.12),
		"SSH_LOG_01": Vector3(-4.82, 1.7, -1.5),
		"ROUTER_LOG_01": Vector3(4.82, 1.7, -1.5),
		"CCTV_GAP_01": Vector3(0, 1.7, 4.82),
		"COOLING_LOG_01": Vector3(-3.2, 1.5, 2.2)
	}
	for clue in CaseState.active_case.get("clues", []):
		_add_evidence(clue_positions.get(clue.get("id", ""), Vector3.ZERO), clue)
	player.set_controls_locked(true)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _process(delta: float) -> void:
	if toast_timer > 0.0:
		toast_timer -= delta
		if toast_timer <= 0.0:
			toast_label.text = ""

	var target = player.get_focused_evidence()
	tool_label.text = "Alat aktif: %s" % player.get_tool_label()
	if target:
		var method_hint := "" if target.clue_method == player.active_method else " | butuh %s" % player.get_method_label(target.clue_method)
		prompt_label.text = "[E] Periksa: %s%s" % [target.clue_title, method_hint]
	else:
		prompt_label.text = ""


func _unhandled_input(event: InputEvent) -> void:
	if menu_panel.visible:
		return
	if event.is_action_pressed("toggle_case_os"):
		case_os.visible = not case_os.visible
		if case_os.visible:
			case_os.refresh()
		player.set_controls_locked(case_os.visible)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if case_os.visible else Input.MOUSE_MODE_CAPTURED
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_cancel") and case_os.visible:
		case_os.visible = false
		player.set_controls_locked(false)
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _build_room() -> void:
	_add_box("Floor", Vector3(0, -0.15, 0), Vector3(10, 0.3, 10), Color("202b35"))
	_add_box("BackWall", Vector3(0, 2, -5), Vector3(10, 4, 0.25), Color("34424d"))
	_add_box("FrontWall", Vector3(0, 2, 5), Vector3(10, 4, 0.25), Color("34424d"))
	_add_box("LeftWall", Vector3(-5, 2, 0), Vector3(0.25, 4, 10), Color("2b3943"))
	_add_box("RightWall", Vector3(5, 2, 0), Vector3(0.25, 4, 10), Color("2b3943"))
	_add_box("Ceiling", Vector3(0, 4, 0), Vector3(10, 0.2, 10), Color("151d25"))
	_add_box("ServerDesk", Vector3(0, 0.7, -2.8), Vector3(3.2, 1.2, 0.9), Color("42505b"))
	_add_box("RackLeft", Vector3(-3.5, 1.4, -3.7), Vector3(1.2, 2.8, 1.5), Color("18232c"))
	_add_box("RackRight", Vector3(3.5, 1.4, -3.7), Vector3(1.2, 2.8, 1.5), Color("18232c"))

	var light := OmniLight3D.new()
	light.position = Vector3(0, 3.3, 0)
	light.light_color = Color("8ab4c9")
	light.light_energy = 1.4
	light.omni_range = 12
	add_child(light)

	var world := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("101820")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("56616b")
	env.ambient_light_energy = 0.35
	world.environment = env
	add_child(world)


func _build_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)

	var instructions := Label.new()
	instructions.text = "WASD bergerak  |  Mouse melihat  |  E periksa  |  1 Visual  2 UV  3 Digital  |  Tab terminal"
	instructions.position = Vector2(24, 20)
	instructions.add_theme_color_override("font_color", Color("d9e7ee"))
	layer.add_child(instructions)

	tool_label = Label.new()
	tool_label.position = Vector2(24, 48)
	tool_label.add_theme_color_override("font_color", Color("8ed8ee"))
	layer.add_child(tool_label)

	var crosshair := Label.new()
	crosshair.text = "+"
	crosshair.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	crosshair.position = Vector2(-7, -15)
	crosshair.add_theme_font_size_override("font_size", 24)
	crosshair.add_theme_color_override("font_color", Color("b9e4ee"))
	layer.add_child(crosshair)

	prompt_label = Label.new()
	prompt_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	prompt_label.position = Vector2(-170, -90)
	prompt_label.size = Vector2(340, 36)
	prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt_label.add_theme_font_size_override("font_size", 20)
	prompt_label.add_theme_color_override("font_color", Color("f5c86a"))
	layer.add_child(prompt_label)

	toast_label = Label.new()
	toast_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	toast_label.position = Vector2(-260, -48)
	toast_label.size = Vector2(520, 36)
	toast_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	toast_label.add_theme_color_override("font_color", Color("9de1b2"))
	layer.add_child(toast_label)

	case_os = CaseOSScript.new()
	case_os.visible = false
	case_os.close_requested.connect(_close_case_os)
	layer.add_child(case_os)
	_build_main_menu(layer)


func _build_main_menu(layer: CanvasLayer) -> void:
	menu_panel = PanelContainer.new()
	menu_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	menu_panel.position = Vector2(-220, -220)
	menu_panel.size = Vector2(440, 440)
	menu_panel.add_theme_stylebox_override("panel", case_os._panel_style())
	layer.add_child(menu_panel)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 14)
	menu_panel.add_child(content)
	var title := Label.new()
	title.text = "PROTOCOL: TRACE"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	content.add_child(title)
	var subtitle := Label.new()
	subtitle.text = "Silent Exfiltration  /  Ruang server Lab Arunika"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(subtitle)
	var start_button := Button.new()
	start_button.text = "Mulai investigasi baru"
	start_button.pressed.connect(_begin_case.bind(true))
	content.add_child(start_button)
	continue_button = Button.new()
	continue_button.text = "Lanjutkan investigasi"
	continue_button.disabled = not CaseState.has_saved_progress()
	continue_button.pressed.connect(_begin_case.bind(false))
	content.add_child(continue_button)
	var setting_label := Label.new()
	setting_label.text = "Sensitivitas mouse"
	content.add_child(setting_label)
	sensitivity_slider = HSlider.new()
	sensitivity_slider.min_value = 0.001
	sensitivity_slider.max_value = 0.006
	sensitivity_slider.step = 0.0005
	sensitivity_slider.value = CaseState.mouse_sensitivity
	sensitivity_slider.value_changed.connect(_on_sensitivity_changed)
	sensitivity_slider.drag_ended.connect(_save_sensitivity_setting)
	content.add_child(sensitivity_slider)
	var help := Label.new()
	help.text = "WASD bergerak · Mouse melihat · E memeriksa · Tab membuka terminal"
	help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	help.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(help)


func _begin_case(start_new: bool) -> void:
	if start_new:
		CaseState.reset_progress()
		for evidence in get_tree().get_nodes_in_group("evidence"):
			evidence.reset_for_new_case()
	else:
		CaseState.load_progress()
	menu_panel.visible = false
	continue_button.disabled = not CaseState.has_saved_progress()
	player.set_controls_locked(false)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _on_sensitivity_changed(value: float) -> void:
	if player:
		player.mouse_sensitivity = value


func _save_sensitivity_setting(_changed: bool) -> void:
	CaseState.save_mouse_sensitivity(sensitivity_slider.value)


func _add_box(box_name: String, box_position: Vector3, box_size: Vector3, color: Color) -> void:
	var body := StaticBody3D.new()
	body.name = box_name
	body.position = box_position
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = box_size
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.85
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = box_size
	collision.shape = shape
	body.add_child(collision)
	add_child(body)


func _add_evidence(evidence_position: Vector3, clue: Dictionary) -> void:
	var evidence = EvidenceScene.instantiate()
	evidence.position = evidence_position
	evidence.clue_id = clue.get("id", "")
	evidence.clue_title = clue.get("title", "Petunjuk")
	evidence.clue_description = clue.get("description", "")
	evidence.clue_type = clue.get("type", "physical")
	evidence.clue_method = clue.get("method", "visual")
	evidence.interaction_feedback.connect(_on_interaction_feedback)
	add_child(evidence)


func _on_clue_found(_clue_id: String, title: String, description: String) -> void:
	toast_label.text = "Bukti ditemukan: %s — %s" % [title, description]
	toast_timer = 5.0


func _on_interaction_feedback(message: String) -> void:
	toast_label.text = message
	toast_timer = 3.0


func _close_case_os() -> void:
	case_os.visible = false
	player.set_controls_locked(false)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
