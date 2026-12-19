extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (OS.has_feature("web_android") or OS.has_feature("web_ios")):
		scale = Vector2.ONE* 0.18
	position = Vector2(get_window().size.x - 70-scale.x*scale.x,get_window().size.y - 70-scale.y*scale.y)
	pass
