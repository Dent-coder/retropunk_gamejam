extends Node
class_name Game

@onready var cyberpunk_world=$CyberpunkWorld
@onready var noir_world=$NoirWorld
@onready var current_world:Node3D=$CyberpunkWorld
@onready var env:WorldEnvironment=$WorldEnvironment
@onready var light:DirectionalLight3D=$DirectionalLight3D
func _ready() -> void:
	switch_world()
	pass

func set_env():
	env.environment.adjustment_enabled=true
	if current_world==noir_world:
		env.environment.adjustment_saturation=0.0
		env.environment.adjustment_contrast=1.2
		#env.environment.adjustment_brightness=0.5
		#light.light_energy=0.2
		
	else:
		env.environment.adjustment_saturation=1.0
		env.environment.adjustment_contrast=1.0
		#env.environment.adjustment_brightness=1.0
		#light.light_energy=1.0
		
func switch_world():
	var next_world:Node3D
	if current_world==cyberpunk_world:
		next_world=noir_world
	else:
		next_world=cyberpunk_world
	
	current_world.process_mode=Node.PROCESS_MODE_DISABLED
	next_world.process_mode=Node.PROCESS_MODE_INHERIT
	
	current_world=next_world
	set_env()
	
	var cam:Camera3D=current_world.get_node("Player/Camera3D")
	cam.current=true
	
	


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("change_world"):
		switch_world()
