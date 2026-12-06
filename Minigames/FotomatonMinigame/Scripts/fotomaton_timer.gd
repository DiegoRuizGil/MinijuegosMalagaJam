extends Timer
class_name FotomatonTimer

@export var label: Label


func _process(_delta: float) -> void:
	label.text = format_time(time_left)


func get_progress() -> float:
	if is_stopped():
		return 0.0
	return 1.0 - time_left / wait_time


func format_time(time: float) -> String:
	var minutes := int(time/60) % 60
	var seconds := int(time) % 60
	var miliseconds := int((time - int(time)) * 1000.0)
	return "%02d:%02d:%03d" % [minutes, seconds, miliseconds]
