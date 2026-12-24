extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2(8.0,3.0)/40.0
	if position[0] > -100: position -= Vector2(9,0)*2304
	if position[1] > -100: position -= Vector2(0,9)*2304
	modulate += (Global.color-modulate)/50
	pass
