extends Button

@export var scene_to_change_to:String

func _ready() -> void:
	if !pressed.is_connected(SceneManager.change_to_scene):
		pressed.connect(SceneManager.change_to_scene.bind(scene_to_change_to))
