extends TextureButton
var something = load("res://something.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ColorRect/set.global_position = Vector2(get_window().size.x/2.0-$ColorRect/set.size.x/2.0,30)
	$ColorRect/RichTextLabel.global_position = Vector2(get_window().size.x/2.0-$ColorRect/RichTextLabel.size.x/2.0-30,120)
	$ColorRect/CheckButton.global_position = Vector2(get_window().size.x/2.0-$ColorRect/CheckButton.size.x/2.0+90,110)
	if (OS.has_feature("web_android") or OS.has_feature("web_ios")):
		scale = Vector2.ONE* 3
	position = Vector2(get_window().size.x - 30-size.x*scale.x,90)
	pass


func _on_pressed() -> void:
	$ColorRect.visible = !$ColorRect.visible
	pass # Replace with function body.


func _on_check_button_pressed() -> void:
	pass # Replace with function body.


func _on_check_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
			something.default_font = load("res://images/comicbd.ttf")
	else:
			something.default_font = load("res://something.otf")
	pass # Replace with function body.
