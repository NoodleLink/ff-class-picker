extends Button
class_name Selection
@export var jobName : String

func _ready() -> void:
	self.connect("pressed", _on_pressed)
	Global.removeSelection(self)
	
func _on_pressed():
	Global.toggleSelection(self)
	print_debug(self)
