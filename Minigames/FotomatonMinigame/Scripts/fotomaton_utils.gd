class_name FotomatonUtils

static func get_player_color(player_id: int) -> Color:
	if player_id == 0:
		return Color("#D04856")
	if player_id == 1:
		return Color("#2867BF")
	if player_id == 2:
		return Color("#53A74C")
	if player_id == 3:
		return Color("#ACA846")
	return Color(0,0,0)
