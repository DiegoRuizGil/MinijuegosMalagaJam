extends MinigameBase

@export var minigame_timer: Timer
@export var fotomaton_camera: FotomatonCamera
@export var winners_presenter: FotomatonWinnersPresenter
@export var poses_manager: PosesManager
@export var ui_canvas: Array[CanvasLayer]

var _player_points := FotoMatonPoints.new()

signal started(tweens: Array[Tween])


func _ready() -> void:
	_set_ui_visible(false)
	minigame_timer.timeout.connect(func(): game_ended())


func OnMinigameStarted() -> void:
	_set_ui_visible(true)
	var tweens: Array[Tween] = []
	started.emit(tweens)
	await _wait_tweens(tweens)
	
	poses_manager.start()
	minigame_timer.start()


func OnPlayerPressed(playerId: int) -> void:
	if fotomaton_camera.is_charged():
		fotomaton_camera.take_photo()
		if poses_manager.is_desired_pose():
			_score_point(playerId)


func game_ended() -> void:
	var winners := _player_points.get_winners_id()
	for id in winners:
		ScoreManager.AddVictoryToPlayer(id)
	
	_set_ui_visible(false)
	StopMinigame()
	await _show_winners(winners)
	TransitionToNextMinigame()
	
	print("[fotomaton] points: " + ", ".join(_player_points.points))


func _score_point(player_id: int) -> void:
	await fotomaton_camera.print_photo(player_id)
	_player_points.add_point(player_id)
	poses_manager.select_next_target_pose()


func _set_ui_visible(value: bool) -> void:
	for canvas in ui_canvas:
		canvas.visible = value


func _wait_tweens(tweens: Array[Tween]) -> void:
	for t in tweens:
		if t and t.is_running():
			await t.finished


func _show_winners(winners: Array[int]) -> void:
	#await main_camera.move_to(FotomatonMainCamera.View.SCREEN)
	await winners_presenter.show_winners(winners)
	await get_tree().create_timer(1).timeout
