extends Node

signal clue_discovered(clue_id: String, title: String, description: String)

const CASE_PATH := "res://data/cases/case_01.json"
const PROGRESS_PATH := "user://case_progress.json"
const SETTINGS_PATH := "user://settings.cfg"

var active_case: Dictionary = {}
var discovered_clue_ids: Array[String] = []
var evidence_links: Array[Dictionary] = []
var saved_progress_available := false
var mouse_sensitivity := 0.002


func _ready() -> void:
	load_case(CASE_PATH)
	load_progress()
	load_settings()


func load_case(path: String) -> bool:
	if not FileAccess.file_exists(path):
		push_error("Case file not found: %s" % path)
		return false

	var parsed = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not parsed is Dictionary or not parsed.has("case_id") or not parsed.has("clues") or not parsed.has("solution"):
		push_error("Case file is missing required fields: %s" % path)
		return false

	active_case = parsed
	discovered_clue_ids.clear()
	evidence_links.clear()
	return true


func get_clue(clue_id: String) -> Dictionary:
	for clue in active_case.get("clues", []):
		if clue.get("id", "") == clue_id:
			return clue
	return {}


func get_suspects() -> Array:
	return active_case.get("suspects", [])


func add_evidence_link(clue_id: String, suspect_id: String) -> bool:
	if not is_clue_discovered(clue_id) or not _has_suspect(suspect_id):
		return false
	var link := {"clue_id": clue_id, "suspect_id": suspect_id}
	if evidence_links.has(link):
		return false
	evidence_links.append(link)
	if is_inside_tree():
		save_progress()
	return true


func get_linked_clue_ids(suspect_id: String) -> Array[String]:
	var linked_ids: Array[String] = []
	for link in evidence_links:
		if link.get("suspect_id", "") == suspect_id:
			linked_ids.append(link.get("clue_id", ""))
	return linked_ids


func _has_suspect(suspect_id: String) -> bool:
	for suspect in get_suspects():
		if suspect.get("id", "") == suspect_id:
			return true
	return false


func is_clue_discovered(clue_id: String) -> bool:
	return discovered_clue_ids.has(clue_id)


func discover_clue(clue_id: String) -> bool:
	var clue := get_clue(clue_id)
	if clue.is_empty() or is_clue_discovered(clue_id):
		return false
	discovered_clue_ids.append(clue_id)
	clue_discovered.emit(clue_id, clue.get("title", clue_id), clue.get("description", ""))
	if is_inside_tree():
		save_progress()
	return true


func has_saved_progress() -> bool:
	return saved_progress_available


func reset_progress(path: String = PROGRESS_PATH) -> void:
	discovered_clue_ids.clear()
	evidence_links.clear()
	saved_progress_available = false
	var absolute_path := ProjectSettings.globalize_path(path)
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(absolute_path)


func save_progress(path: String = PROGRESS_PATH) -> bool:
	if active_case.is_empty():
		return false
	var payload := {
		"case_id": active_case.get("case_id", ""),
		"discovered_clue_ids": discovered_clue_ids,
		"evidence_links": evidence_links
	}
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_warning("Could not save case progress to user://case_progress.json")
		return false
	file.store_string(JSON.stringify(payload, "\t"))
	saved_progress_available = true
	return true


func load_progress(path: String = PROGRESS_PATH) -> bool:
	if not FileAccess.file_exists(path):
		saved_progress_available = false
		return false
	var payload = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not payload is Dictionary or payload.get("case_id", "") != active_case.get("case_id", ""):
		return false
	for clue_id in payload.get("discovered_clue_ids", []):
		if not get_clue(clue_id).is_empty() and not discovered_clue_ids.has(clue_id):
			discovered_clue_ids.append(clue_id)
	for link in payload.get("evidence_links", []):
		if link is Dictionary and is_clue_discovered(link.get("clue_id", "")) and _has_suspect(link.get("suspect_id", "")) and not evidence_links.has(link):
			evidence_links.append(link)
	saved_progress_available = true
	return true


func load_settings() -> void:
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) == OK:
		mouse_sensitivity = clampf(config.get_value("controls", "mouse_sensitivity", mouse_sensitivity), 0.001, 0.006)


func save_mouse_sensitivity(value: float) -> void:
	mouse_sensitivity = clampf(value, 0.001, 0.006)
	var config := ConfigFile.new()
	config.set_value("controls", "mouse_sensitivity", mouse_sensitivity)
	if config.save(SETTINGS_PATH) != OK:
		push_warning("Could not save settings to user://settings.cfg")


func evaluate_verdict(report: Dictionary) -> Dictionary:
	if active_case.is_empty():
		return {"supported": false, "message": "Kasus belum berhasil dimuat.", "checks": {}}

	var solution: Dictionary = active_case.get("solution", {})
	var checks := {
		"suspect_id": report.get("suspect_id", "") == solution.get("suspect_id", ""),
		"method": report.get("method", "") == solution.get("method", ""),
		"time": report.get("time", "") == solution.get("time", ""),
		"motive": report.get("motive", "") == solution.get("motive", "")
	}
	var evidence_ids: Array = report.get("evidence_ids", [])
	var missing_clues: Array[String] = []
	for clue_id in solution.get("required_clue_ids", []):
		if not is_clue_discovered(clue_id) or not evidence_ids.has(clue_id):
			missing_clues.append(clue_id)

	var answers_correct := true
	for is_correct in checks.values():
		if not is_correct:
			answers_correct = false
			break
	var supported := answers_correct and missing_clues.is_empty()
	var message := "Kesimpulan didukung bukti yang diwajibkan." if supported else "Periksa kembali jawaban dan bukti pendukung."
	if not missing_clues.is_empty():
		message += " Bukti belum ditemukan atau belum dilampirkan: %s." % ", ".join(missing_clues)
	return {"supported": supported, "message": message, "checks": checks, "missing_clue_ids": missing_clues}
