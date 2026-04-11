extends Node3D

@export var is_turned_on:bool=false
@onready var light:Light3D=$OmniLight3D

func _ready() -> void:
	if is_turned_on:
		turn_on()
		
func turn_on():
	is_turned_on=true
	light.show()

func turn_off():
	is_turned_on=false
	light.hide()
