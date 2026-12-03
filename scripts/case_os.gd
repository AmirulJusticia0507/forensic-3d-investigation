extends Control

signal close_requested

var page: VBoxContainer
var result_label: Label
var link_clue_select: OptionButton
var link_suspect_select: OptionButton
var report_suspect_select: OptionButton
var report_method_select: OptionButton
var report_time_input: LineEdit
var report_motive_select: OptionButton


func refresh() -> void:
	_show_briefing()


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var backdrop := ColorRect.new()
	backdrop.color = Color("e6101820")
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(backdrop)

	var panel := PanelContainer.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-430, -300)
	panel.size = Vector2(860, 600)
	panel.add_theme_stylebox_override("panel", _panel_style())
	add_child(panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 14)
	panel.add_child(layout)

	var header := HBoxContainer.new()
	layout.add_child(header)
	var title := Label.new()
	title.text = "FORENSIC OS  /  %s" % CaseState.active_case.get("title", "CASE")
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.add_theme_font_size_override("font_size", 20)
	header.add_child(title)
	var close_button := Button.new()
	close_button.text = "Tutup  [Esc]"
	close_button.pressed.connect(_close_overlay)
	header.add_child(close_button)

	var tabs := HBoxContainer.new()
	layout.add_child(tabs)
	_add_tab(tabs, "Briefing", _show_briefing)
	_add_tab(tabs, "Bukti", _show_evidence)
	_add_tab(tabs, "Dossier", _show_dossier)
	_add_tab(tabs, "Papan Bukti", _show_board)
	_add_tab(tabs, "Laporan", _show_report)

	var separator := HSeparator.new()
	layout.add_child(separator)
	page = VBoxContainer.new()
	page.size_flags_vertical = Control.SIZE_EXPAND_FILL
	page.add_theme_constant_override("separation", 10)
	layout.add_child(page)
	_show_briefing()


func _add_tab(parent: HBoxContainer, label: String, callback: Callable) -> void:
	var button := Button.new()
	button.text = label
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(callback)
	parent.add_child(button)


func _clear_page() -> void:
	for child in page.get_children():
		child.queue_free()
	result_label = null


func _show_briefing() -> void:
	_clear_page()
	_add_heading("Briefing kasus")
	_add_text(CaseState.active_case.get("briefing", "Briefing belum tersedia."))
	_add_text("Lokasi: ruang server dan kantor riset. Periksa objek yang ditandai, kumpulkan petunjuk, lalu susun laporan.")
	_add_text("Petunjuk ditemukan: %d / %d" % [CaseState.discovered_clue_ids.size(), CaseState.active_case.get("clues", []).size()])


func _show_evidence() -> void:
	_clear_page()
	_add_heading("Daftar bukti")
	for clue in CaseState.active_case.get("clues", []):
		var found := CaseState.is_clue_discovered(clue.get("id", ""))
		var detail := "%s | %s" % [clue.get("method", ""), clue.get("description", "")] if found else "Informasi terkunci sampai diperiksa di lokasi."
		_add_text("%s  %s — %s" % ["[Ditemukan]" if found else "[Belum ditemukan]", clue.get("title", "Petunjuk"), detail])


func _show_dossier() -> void:
	_clear_page()
	_add_heading("Dossier tersangka")
	for suspect in CaseState.get_suspects():
		_add_text("%s — %s\nAlibi: %s\nCatatan: %s" % [suspect.get("name", "Tidak diketahui"), suspect.get("role", ""), suspect.get("alibi", "Belum ada pernyataan."), suspect.get("motive", "Tidak ada catatan.")])


func _show_board() -> void:
	_clear_page()
	_add_heading("Papan bukti")
	_add_text("Pilih bukti yang sudah ditemukan dan tersangka untuk mencatat hubungan investigasi.")
	link_clue_select = OptionButton.new()
	for clue in CaseState.active_case.get("clues", []):
		if CaseState.is_clue_discovered(clue.get("id", "")):
			link_clue_select.add_item(clue.get("title", clue.get("id", "")))
			link_clue_select.set_item_metadata(link_clue_select.item_count - 1, clue.get("id", ""))
	page.add_child(link_clue_select)
	link_suspect_select = OptionButton.new()
	for suspect in CaseState.get_suspects():
		link_suspect_select.add_item(suspect.get("name", suspect.get("id", "")))
		link_suspect_select.set_item_metadata(link_suspect_select.item_count - 1, suspect.get("id", ""))
	page.add_child(link_suspect_select)
	var connect_button := Button.new()
	connect_button.text = "Hubungkan bukti ke tersangka"
	connect_button.disabled = link_clue_select.item_count == 0 or link_suspect_select.item_count == 0
	connect_button.pressed.connect(_add_link)
	page.add_child(connect_button)
	_add_text("Hubungan tercatat:")
	if CaseState.evidence_links.is_empty():
		_add_text("Belum ada hubungan.")
	for link in CaseState.evidence_links:
		_add_text("%s  →  %s" % [_clue_title(link.clue_id), _suspect_name(link.suspect_id)])


func _add_link() -> void:
	if link_clue_select.item_count == 0 or link_suspect_select.item_count == 0:
		return
	var clue_id: String = link_clue_select.get_item_metadata(link_clue_select.selected)
	var suspect_id: String = link_suspect_select.get_item_metadata(link_suspect_select.selected)
	if CaseState.add_evidence_link(clue_id, suspect_id):
		_show_board()


func _show_report() -> void:
	_clear_page()
	_add_heading("Laporan akhir")
	_add_text("Susun kesimpulan. Laporan akan dinilai bersama bukti yang ditemukan dan dilampirkan.")
	report_suspect_select = _make_option()
	for suspect in CaseState.get_suspects():
		report_suspect_select.add_item(suspect.get("name", suspect.get("id", "")))
		report_suspect_select.set_item_metadata(report_suspect_select.item_count - 1, suspect.get("id", ""))
	page.add_child(_labeled_control("Pelaku", report_suspect_select))

	report_method_select = _make_option()
	_add_choice(report_method_select, "Pemalsuan kredensial", "credential_cloning")
	_add_choice(report_method_select, "Pencurian perangkat", "device_theft")
	page.add_child(_labeled_control("Metode", report_method_select))

	report_time_input = LineEdit.new()
	report_time_input.placeholder_text = "HH:MM"
	page.add_child(_labeled_control("Waktu kejadian", report_time_input))

	report_motive_select = _make_option()
	_add_choice(report_motive_select, "Menjual prototipe", "sell_prototype")
	_add_choice(report_motive_select, "Menutupi kesalahan", "cover_up")
	page.add_child(_labeled_control("Motif", report_motive_select))

	var submit := Button.new()
	submit.text = "Evaluasi laporan"
	submit.pressed.connect(_evaluate_report)
	page.add_child(submit)
	result_label = Label.new()
	result_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	page.add_child(result_label)


func _evaluate_report() -> void:
	if report_suspect_select.selected < 0 or report_method_select.selected < 0 or report_motive_select.selected < 0:
		result_label.text = "Pilih pelaku, metode, dan motif sebelum mengirim laporan."
		return
	var report := {
		"suspect_id": report_suspect_select.get_item_metadata(report_suspect_select.selected),
		"method": report_method_select.get_item_metadata(report_method_select.selected),
		"time": report_time_input.text.strip_edges(),
		"motive": report_motive_select.get_item_metadata(report_motive_select.selected),
		"evidence_ids": CaseState.get_linked_clue_ids(report_suspect_select.get_item_metadata(report_suspect_select.selected))
	}
	var verdict := CaseState.evaluate_verdict(report)
	var checks: Dictionary = verdict.get("checks", {})
	var details := []
	for key in checks:
		details.append("%s: %s" % [key, "benar" if checks[key] else "perlu ditinjau"])
	result_label.text = "%s\n%s" % [verdict.get("message", ""), "  |  ".join(details)]


func _make_option() -> OptionButton:
	var option := OptionButton.new()
	option.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	option.select(-1)
	return option


func _add_choice(option: OptionButton, label: String, value: String) -> void:
	option.add_item(label)
	option.set_item_metadata(option.item_count - 1, value)


func _labeled_control(label_text: String, control: Control) -> HBoxContainer:
	var row := HBoxContainer.new()
	var label := Label.new()
	label.text = label_text
	label.custom_minimum_size.x = 150
	row.add_child(label)
	row.add_child(control)
	return row


func _add_heading(text: String) -> void:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 22)
	page.add_child(label)


func _add_text(text: String) -> void:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	page.add_child(label)


func _clue_title(clue_id: String) -> String:
	return CaseState.get_clue(clue_id).get("title", clue_id)


func _suspect_name(suspect_id: String) -> String:
	for suspect in CaseState.get_suspects():
		if suspect.get("id", "") == suspect_id:
			return suspect.get("name", suspect_id)
	return suspect_id


func _panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("17232d")
	style.border_color = Color("537181")
	style.set_border_width_all(1)
	style.set_corner_radius_all(8)
	style.content_margin_left = 22
	style.content_margin_right = 22
	style.content_margin_top = 18
	style.content_margin_bottom = 18
	return style


func _close_overlay() -> void:
	close_requested.emit()
