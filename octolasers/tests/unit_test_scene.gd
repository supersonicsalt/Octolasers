extends Control

const GAME_BOARD:Resource = preload("res://game_board.tscn")

func _ready() -> void:
	var unit_tests:Array[Dictionary] = get_method_list()
	var test_count:int = 0
	var passed_test_count:int = 0
	for test:Dictionary in unit_tests:
		var test_name:String = test["name"]
		if test_name.contains("test"):
			test_count += 1
			var passed:bool = Callable(self, test_name).call()
			if passed:
				passed_test_count += 1
	print(str(passed_test_count, "/", test_count, " tests passed"))

func test_game_board_lookup() -> bool:
	return check(
		SceneManager.get_preloaded_scene("GameBoard") == GAME_BOARD,
		"GameBoard did not resolve to game_board.tscn from SceneManager.get_preloaded_scene(\"GameBoard\")"
	)

func test_add_game_board_to_parent() -> bool:
	var parent := Node.new()
	SceneManager.add_scene_to_parent("GameBoard", parent)
	var passed := check(
		parent.get_child_count() == 1
		and parent.get_child(0).scene_file_path == "res://game_board.tscn",
		"Adding GameBoard did not attach exactly one instance of game_board.tscn from
		 SceneManager.add_scene_to_parent(\"GameBoard\", parent)"
	)
	parent.free()
	return passed


func check(condition: bool, description: String) -> bool:
	if not condition:
		push_error("TEST FAIL: " + description)
		print("TEST FAIL: " + description)
	return condition
