extends Node
class_name FotomatonWinnersPresenter

@export var main_camera: FotomatonMainCamera
@export var winner_screen: FotomatonWinnerScreen
@export var display_time := 3.0


#func _ready() -> void:
	#pass


func show_winners(winners: Array[int]) -> void:
	winner_screen.set_winners(winners)
	await main_camera.move_to(FotomatonMainCamera.View.SCREEN)
	await get_tree().create_timer(display_time).timeout
