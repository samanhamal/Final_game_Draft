extends Node2D

@export var next_level: PackedScene

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		if next_level:
			get_tree().change_scene_to_packed(next_level)
