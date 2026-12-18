extends Control

class_name SceneManager

static var self_scene:SceneManager

func _ready() -> void:
	assert(self_scene == null, "ERROR: cannot instantiate multiple Scene manager")
	self_scene = self
	SceneManager.add_scene_to_parent("MainMenu", self_scene)

const preloaded_scenes:Dictionary[String,Resource] = {
	"MainMenu" = preload("res://main_menu.tscn"),
	"GameBoard" = preload("res://game_board.tscn")
}

static func get_preloaded_scene(scene_to_get:String) -> Resource:
	var scene_to_load:Resource = preloaded_scenes.get(scene_to_get)
	assert(scene_to_load != null, "ERROR: scene does not exist")
	return scene_to_load

static func add_scene_to_parent(scene_to_add:String, parent_node:Node) -> void:
	parent_node.add_child(get_preloaded_scene(scene_to_add).instantiate())

static func change_to_scene(scene_to_change_to:String) -> void:
	add_scene_to_parent(scene_to_change_to, self_scene)
