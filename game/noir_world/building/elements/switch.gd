extends Node3D

@export var switch_name:String="unknown"
@export var is_switched:bool=false
@export var linked_object:Node3D
	
	
	

func _on_interactable_interacted(body: Node3D) -> void:
	var anim_player:AnimationPlayer=$switch/AnimationPlayer
	if is_switched:
		anim_player.play_backwards("switch")
		if linked_object:
			if linked_object.has_method("turn_off"):
				linked_object.turn_off()
	else:
		anim_player.play("switch")
		if linked_object:
			if linked_object.has_method("turn_on"):
				linked_object.turn_on()
	
	is_switched=not is_switched
	pass # Replace with function body.
