extends CanvasLayer

func _ready() -> void:
	hide()
	
	var file = FileAccess.open("res://Data/data.json", FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	file.close()
	
	find_child("Highscore").text = "High Score: " + str(int(data["High Score"]))

# Function to set a keybind to open the pause menu
#
# Unsure if I will create a button to pause. I don't see much
# need for it as this is a PC game. But we'll see. - Jonavin
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_ESCAPE:
			toggle_pause()
			get_viewport().set_input_as_handled()

# Toggle function to start the pause
func toggle_pause():
	var paused = not get_tree().paused
	get_tree().paused = paused
	visible = paused


func _on_resume_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main/main.tscn")

func _on_return_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/GUI/main_menu.tscn")
