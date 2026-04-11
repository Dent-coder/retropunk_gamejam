extends BasePlayer
@onready var weapon_marker:Node3D=$man_shirt/Armature/Skeleton3D/hand_r/weapon_marker
func _ready():
	super._ready()
	select_weapon("club")

func select_weapon(weapon_name:String):
	if not weapon_marker.has_node(weapon_name):
		return
	if weapon:
		weapon.hide()
	weapon=weapon_marker.get_node(weapon_name)
	weapon.show()
func _physics_process(delta):
	if Input.is_action_just_pressed("select_item_1"):
		select_weapon("club")
	if Input.is_action_just_pressed("select_item_2"):
		select_weapon("pistol")
		
	super._physics_process(delta)
	update_animation()
