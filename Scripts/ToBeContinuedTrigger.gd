extends Area2D

var triggered := false

func _on_body_entered(body: Node) -> void:
	print("Entered: ", body.name, " | player at: ", body.global_position, " | zone at: ", global_position)
	if triggered or not body.is_in_group("player"):
		return
	triggered = true
	Transition.room_change("res://Scene/Other/ToBeContinued.tscn", "EntryDefault")
