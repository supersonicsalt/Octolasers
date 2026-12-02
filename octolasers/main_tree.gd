extends Control

func _ready() -> void:
	SceneManager.add_scene_to_parent("MainMenu", self)
