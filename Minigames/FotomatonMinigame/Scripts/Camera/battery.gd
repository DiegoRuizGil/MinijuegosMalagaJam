extends Control
class_name Battery

@export var cooldown_timer: Timer
@export var empty_color := Color(0.35, 0.35, 0.35)
@export var jump_height := 20.0
@export var jump_up_time := 0.1

@export_category("Audio")
@export var audio_manager: FotomatonAudioManager

@export_category("Sprites")
@export var sprites: Array[TextureRect]

signal charged

var _jump_tween: Tween

const BATTERY_SFX := &"battery"


func _ready() -> void:
	set_process(false)
	cooldown_timer.timeout.connect(_on_cooldown_finished)
	

func _process(_delta: float) -> void:
	var progress := 1.0 - cooldown_timer.time_left / cooldown_timer.wait_time
	var filled := progress * sprites.size()
	for i in sprites.size():
		var t := clampf(filled - i, 0.0, 1.0)
		sprites[i].modulate = Color.WHITE if t > 0 else empty_color


func recharge() -> void:
	_stop_jumps()
	set_process(true)
	cooldown_timer.start()


func is_charged() -> bool: return cooldown_timer.is_stopped()


func _on_cooldown_finished() -> void:
	set_process(true)
	for sprite in sprites:
		sprite.modulate = Color.WHITE
	_play_ready_wave()
	audio_manager.play_sfx_id(BATTERY_SFX)
	charged.emit()


func _play_ready_wave() -> Tween:
	_stop_jumps()
	_jump_tween = create_tween().set_parallel() \
		.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	
	var delay := 0.0
	for sprite in sprites:
		delay += jump_up_time
		_jump_tween.tween_property(sprite, "position:y", -jump_height, jump_up_time)
		_jump_tween.tween_property(sprite, "position:y", 0.0, jump_up_time) \
			.set_delay(delay)
	
	return _jump_tween


func _stop_jumps() -> void:
	if _jump_tween and _jump_tween.is_valid():
		_jump_tween.kill()
	
	for sprite in sprites:
		sprite.position.y = 0.0


# FotomatonMinigame.started signal
func _on_fotomaton_minigame_started(tweens: Array[Tween]) -> void:
	var t := _play_ready_wave()
	tweens.append(t)
