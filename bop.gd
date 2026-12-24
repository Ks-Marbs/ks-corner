extends NinePatchRect
var on := false
var mouse_on := false
var last_pos = Vector2.ONE
func _on_mouse_exited():
	$RichTextLabel.modulate = Color(1.0, 1.0, 1.0, 1.0)
	if not on:
		for i in range(1,get_child_count()):
			var j = get_child(i)
			j.self_modulate = Color(0,0,0,0)
			j.get_node("t").self_modulate = Color(1,1,1,0)
	mouse_on = false

func _on_mouse_entered():
		mouse_on = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !(OS.has_feature("web_android") or OS.has_feature("web_ios")):
		match str(self.name)[0]:
			"1":
				last_pos = (Vector2(320,0)*Global.wa - Vector2(40,0))
			"2":
				last_pos = (Vector2(610,0)*Global.wa - Vector2(70,0))
			"3":
				last_pos = (Vector2(900,0)*Global.wa - Vector2(90,0))
	else:
		last_pos = (Vector2(0,int(str(self.name)[0])-0.3)*240)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$RichTextLabel.scale = Vector2(Global.wa[0],Global.wa[0])
	$RichTextLabel.position = Vector2(48*Global.wa[0],12.5/Global.wa[0]-12.5)
	if !(OS.has_feature("web_android") or OS.has_feature("web_ios")):
		size = Vector2(290.0*Global.wa[0],60.0)
		for i in range(1,get_child_count()):
			var j = get_child(i)
			if mouse_on:
				j.position += (Vector2(0,60*(i-1)*Global.wa[0]+60)-j.position)/15.0
				j.self_modulate = self_modulate
				j.get_node("t").self_modulate = Color(1,1,1,1)
			else: 
				j.position += (Vector2(0,-200)-j.position)/45.0
			j.size = (size-Vector2(28,0))*Vector2(1.0,Global.wa[0])
		match str(self.name)[0]:
			"1":
				Global.am1 = get_child_count()-1
				if Global.woosh:
						position += (Vector2(320,0)*Global.wa - Vector2(28,0)- position)/15.0
				else:
					if position > Vector2(-400,0):
						position += (Vector2(-400,0) - position)/15.0
			"2":
				Global.am2 = get_child_count()-1
				if Global.woosh:
					position += (Vector2(610,0)*Global.wa - Vector2(56,0)- position)/15.0
				else:
					if position > Vector2(-400,0):
						position += (Vector2(-400,0) - position)/15.0
			"3":
				if Global.woosh:
					position += (Vector2(900,0)*Global.wa - Vector2(84,0)- position)/15.0
				else:
					if position > Vector2(-400,0):
						position += (Vector2(-400,0) - position)/15.0

	else:
		scale = Vector2.ONE * 4
		size = Vector2(get_window().size[0]/4-int(str(self.name)[0])*30-60,60)
		if Global.woosh:
			position += (Vector2(0,int(str(self.name)[0]))*240 - position)/15.0
		else:
			position += (Vector2(0,-800) - position)/15.0
		$RichTextLabel.scale = Vector2(1,1)
		$RichTextLabel.position = Vector2(size[0]/2-90,0)
	if !Global.woosh: on = false
	else:
		if Input.is_action_just_pressed("click") and mouse_on:
			var a = true
			Global.woosh = false
			Global.bo = true
			Global.calc = false
			for i in range(1,get_child_count()):
				if get_child(i).mouse_on: a = false
			if a:Global.page = int(str(self.name)[0])
			match Global.page:
				0:
					Global.color = Color(0.97, 0.695, 0.0, 1.0)
				1:
					Global.color =Color(0.887, 0.15, 1.0, 1.0)
				2:
					Global.color = Color(1.0, 0.0, 0.533)
				3:
					Global.color = Color(0.333, 0.0, 0.57, 1.0)
			
	if position > last_pos and mouse_on:
		$RichTextLabel.modulate = Color(0.22, 0.22, 0.22, 1.0)
	pass
