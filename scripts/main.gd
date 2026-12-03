extends Control


func _ready() -> void:
	var title := Label.new()
	title.text = "PROTOCOL: TRACE"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	title.add_theme_font_size_override("font_size", 36)
	add_child(title)
