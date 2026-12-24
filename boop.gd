extends ColorRect
var mouse_on := true

func _on_mouse_exited():
	$t.modulate = Color(1.0, 1.0, 1.0, 1.0)
	mouse_on = false

func _on_mouse_entered():
		$t.modulate = Color(0.22, 0.22, 0.22, 1.0)
		mouse_on = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$t.scale = Vector2(Global.wa[0],Global.wa[0])
	$t.position = Vector2(-4.0/Global.wa[0],0)
	if not (OS.has_feature("web_android") or OS.has_feature("web_ios")):
		if position.y > 60*int(self.name)*Global.wa[0]+30:
			match str(get_parent().name)[0]:
				"1":
					if Input.is_action_just_pressed("click") and mouse_on:
						Global.woosh = false
						Global.bo = true
						Global.color =Color(0.887, 0.15, 1.0, 1.0)
						Global.page = int(str(self.name)[0])+4
				"2":
					if Input.is_action_just_pressed("click") and mouse_on:
						Global.woosh = false
						Global.bo = true
						Global.color = Color(1.0, 0.0, 0.533)
						Global.page = int(str(self.name)[0])+4+Global.am1
				"3":
					if Input.is_action_just_pressed("click") and mouse_on:
						Global.woosh = false
						Global.bo = true
						Global.color = Color(0.333, 0.0, 0.57, 1.0)
						Global.page = int(str(self.name)[0])+4+Global.am1+Global.am2
	else: queue_free()
	pass
