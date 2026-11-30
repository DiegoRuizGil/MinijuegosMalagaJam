extends Timer
class_name FotomatonTimer

@export var progress_bar: ProgressBar


func _process(_delta: float) -> void:
	progress_bar.value = 1 - (time_left / wait_time)
