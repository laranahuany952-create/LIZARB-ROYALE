extends Control

func _ready() -> void:
	var background := ColorRect.new()
	background.color = Color("#101713")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 16)
	center.add_child(column)
	var title := Label.new()
	title.text = "LIZARB ROYALE"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 48)
	title.add_theme_color_override("font_color", Color("#B8ED67"))
	column.add_child(title)
	var status := Label.new()
	status.text = "GODOT EDITION • MG-002\nFundação inicializada"
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(status)
	var test := Button.new()
	test.text = "VERIFICAR ENGINE"
	test.custom_minimum_size = Vector2(320, 56)
	column.add_child(test)
	test.pressed.connect(func(): status.text = "Godot " + Engine.get_version_info().get("string", "") + "\nRenderer: " + RenderingServer.get_current_rendering_method())
