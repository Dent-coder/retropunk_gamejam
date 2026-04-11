extends Node3D

var anim_player:AnimationPlayer
var is_opened:bool=false


func _ready() -> void:
	anim_player=$table/AnimationPlayer


func _on_interactable_interacted(body: Node3D) -> void:
	if is_opened:
		anim_player.play_backwards("open")
	else:
		anim_player.play("open")
	is_opened=not is_opened
	pass # Replace with function body.
	
