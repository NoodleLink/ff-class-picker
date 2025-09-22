extends Node2D
@onready var job_icon: TextureRect = $CanvasLayer/JobIcon
@onready var job_name: Label = $CanvasLayer/JobName

func _on_button_pressed() -> void:
	var randomJob: Selection = Global.getRandomJob()
	if randomJob.name == "Please Select Jobs": 
		job_name.self_modulate = Color(1, 0, 0, 1)
	else: job_name.self_modulate = Color(1, 1, 1, 1)
	job_name.text = randomJob.name
	job_icon.texture = randomJob.icon
