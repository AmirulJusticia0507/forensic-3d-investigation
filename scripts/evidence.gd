extends StaticBody3D

@export var clue_id := ""
@export var clue_title := "Petunjuk"
@export_multiline var clue_description := ""

var discovered := false


func _ready() -> void:
	add_to_group("evidence")
	var material := StandardMaterial3D.new()
	material.albedo_color = Color("f5c86a")
	material.emission_enabled = true
	material.emission = Color("8c5a15")
	$MeshInstance3D.material_override = material


func interact() -> void:
	if discovered:
		return
	discovered = CaseState.discover_clue(clue_id)
	if not discovered:
		return
	visible = false
	$CollisionShape3D.set_deferred("disabled", true)
