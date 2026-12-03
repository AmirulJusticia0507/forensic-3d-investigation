extends SceneTree


func _initialize() -> void:
	var state = load("res://scripts/case_state.gd").new()
	if not state.load_case("res://data/cases/case_01.json"):
		quit(1)
		return
	if state.get_suspects().size() != 3 or state.active_case.get("clues", []).size() != 7:
		push_error("Case content counts do not match the MVP definition.")
		quit(1)
		return

	var required_clues: Array = state.active_case.solution.required_clue_ids
	for clue in state.active_case.clues:
		if not ["visual", "uv", "digital_extraction"].has(clue.get("method", "")):
			push_error("Unsupported discovery method for clue: %s" % clue.get("id", "unknown"))
			quit(1)
			return
	for clue_id in required_clues:
		if not state.discover_clue(clue_id) or not state.add_evidence_link(clue_id, "SUSPECT_02"):
			push_error("Failed to discover and link required clue: %s" % clue_id)
			quit(1)
			return

	var correct_report := {
		"suspect_id": "SUSPECT_02",
		"method": "credential_cloning",
		"time": "23:12",
		"motive": "sell_prototype",
		"evidence_ids": state.get_linked_clue_ids("SUSPECT_02")
	}
	if not state.evaluate_verdict(correct_report).supported:
		push_error("The canonical case report should be supported.")
		quit(1)
		return
	if not state.save_progress("user://case_progress_smoke.json"):
		push_error("Could not write smoke-test progress file.")
		quit(1)
		return
	var restored = load("res://scripts/case_state.gd").new()
	if not restored.load_case("res://data/cases/case_01.json") or not restored.load_progress("user://case_progress_smoke.json"):
		push_error("Could not restore smoke-test progress.")
		quit(1)
		return
	if restored.discovered_clue_ids.size() != required_clues.size() or restored.evidence_links.size() != required_clues.size():
		push_error("Restored evidence state does not match the saved state.")
		quit(1)
		return
	restored.reset_progress("user://case_progress_smoke.json")
	restored.free()

	correct_report.time = "23:14"
	if state.evaluate_verdict(correct_report).supported:
		push_error("An incorrect event time must fail validation.")
		quit(1)
		return

	print("CASE_STATE_SMOKE_OK")
	state.free()
	quit(0)
