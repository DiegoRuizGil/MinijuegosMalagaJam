extends MinigameBase

@export var minigame_timer: Timer
@export var player_points: FotoMatonPoints
@export var fotomaton_camera: FotomatonCamera
@export var poses_manager: PosesManager
@export var canvas_layer: CanvasLayer


func _ready() -> void:
	canvas_layer.visible = false
	minigame_timer.timeout.connect(func(): game_ended())


func OnMinigameStarted() -> void:
	poses_manager.start()
	canvas_layer.visible = true
	minigame_timer.start()


func OnPlayerPressed(playerId: int) -> void:
	if fotomaton_camera.is_charged():
		fotomaton_camera.take_photo()
		if poses_manager.is_desired_pose():
			_score_point(playerId)


func game_ended() -> void:
	var winners: Array[int] = player_points.get_winners_id()
	for id in winners:
		ScoreManager.AddVictoryToPlayer(id)
	
	StopMinigame()
	await get_tree().create_timer(1).timeout
	TransitionToNextMinigame()


func _score_point(player_id: int) -> void:
	await fotomaton_camera.print_photo(player_id)
	player_points.add_point(player_id)
	poses_manager.select_next_target_pose()
