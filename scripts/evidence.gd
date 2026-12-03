extends StaticBody3D

@export var clue_id := ""
@export var clue_title := "Petunjuk"
@export_multiline var clue_description := ""
@export var clue_type := "physical"
@export var clue_method := "visual"

var discovered := false


func _ready() -> void:
	add_to_group("evidence")
	discovered = CaseState.is_clue_discovered(clue_id)
	if discovered:
		visible = false
		$CollisionShape3D.set_deferred("disabled", true)
	var material := StandardMaterial3D.new()
	material.albedo_color = Color("59cbe8") if clue_type == "digital" else Color("f5c86a")
	material.emission_enabled = true
	material.emission = Color("8c5a15")
	$MeshInstance3D.material_override = material


func interact(selected_method: String) -> bool:
	if discovered:
		return false
	if selected_method != clue_method:
		return false
	discovered = CaseState.discover_clue(clue_id)
	if not discovered:
		return false
	visible = false
	$CollisionShape3D.set_deferred("disabled", true)
	return true


func reset_for_new_case() -> void:
	discovered = false
	visible = true
	$CollisionShape3D.set_deferred("disabled", false)
