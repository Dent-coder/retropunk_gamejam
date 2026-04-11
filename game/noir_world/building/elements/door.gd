extends Node3D
class_name Door
var is_opened=false
@export var door_name:String="unknown"
@export var is_locked:bool=false
var anim_player:AnimationPlayer

func _ready() -> void:
	anim_player=$door/AnimationPlayer

func on_state_changed():
	pass
	
func _on_interactable_interacted(body: Node3D) -> void:
	if is_locked:
		return
	if is_opened:
		anim_player.play_backwards("open")
	else:
		anim_player.play("open")
	is_opened=not is_opened
	on_state_changed()
	pass # Replace with function body.
