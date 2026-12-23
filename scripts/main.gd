extends Container

var room_pos = 0
const speed = 300

func _process(delta):
	if !(room_pos == 0 or room_pos == -1 and %room.position.x <= -%room.size.x / 2 - (%room.size.x / 4 - 600) or room_pos == 1 and %room.position.x >= 0):
		%room.position.x += room_pos * speed * delta


func _on_left_button_up():
	room_pos = 0


func _on_right_button_up():
	room_pos = 0


func _on_right_button_down():
	room_pos = -1


func _on_left_button_down():
	room_pos = 1
