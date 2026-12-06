extends Control
class_name FotomatonWinnerScreen


@onready var _content: Control = $Background/Content
@onready var _background: ColorRect = $Background
@onready var _winner_label: Label = $Background/Content/WinnerLabel


#func clear() -> void:
	#_content.visible = false


func set_winners(winners: Array[int]) -> void:
	if winners.size() == 0:
		_winner_label.text = "Vaya parguelas ..."
		_background.color = Color.BLACK
	else:
		_winner_label.text = "Player " + str(winners[0])
		_background.color = FotomatonUtils.get_player_complementary_color(winners[0])
