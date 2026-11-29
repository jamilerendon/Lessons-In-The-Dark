extends Control

var can_leave := false

func _ready() -> void:
	$Label.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property($Label, "modulate:a", 1.0, 2.0)
	await tween.finished
	can_leave = true

func _input(event: InputEvent) -> void:
	if can_leave and event.is_pressed() and (event is InputEventKey or event is InputEventMouseButton):
		can_leave = false
		Transition.room_change("res://Scene/Menu/MainMenu.tscn", "EntryDefault")
