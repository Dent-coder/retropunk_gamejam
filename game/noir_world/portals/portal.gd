extends Area3D
class_name Portal

var is_used:bool=false

func run():
	print("DEBUG: run")

func _on_body_entered(body: Node3D) -> void:
	if is_used:
		return
	if body:
		if "entity_type" in body:
			if body.entity_type=="player":
				print("DEBUG: woosh!")
				run()
				is_used=true
	pass # Replace with function body.



func _on_body_exited(body: Node3D) -> void:
	if body:
		if "entity_type" in body:
			if body.entity_type=="player":
				print("DEBUG: woop!")
				is_used=false
	pass # Replace with function body.
