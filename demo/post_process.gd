extends Node3D
# The same three shapes with plain StandardMaterial3D, and the post-processing
# shader on a full-screen ColorRect on top. Press 1, 2, 3 or 0 to switch the pattern.

var post: ShaderMaterial

func _ready():
	var meshes := [SphereMesh.new(), TorusMesh.new(), CapsuleMesh.new()]
	var cols := [Color(0.95, 0.45, 0.4), Color(0.45, 0.65, 0.95), Color(0.55, 0.85, 0.5)]
	for i in 3:
		var m := StandardMaterial3D.new()
		m.albedo_color = cols[i]
		var mi := MeshInstance3D.new()
		mi.mesh = meshes[i]
		mi.material_override = m
		mi.position = Vector3(-2.2 + i * 2.2, 0, 0)
		mi.scale = Vector3.ONE * 1.6
		if i == 1:
			mi.rotation_degrees = Vector3(70, 0, 0)
		add_child(mi)
	var floor := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(20, 20)
	floor.mesh = pm
	floor.position = Vector3(0, -1.6, 0)
	var fm := StandardMaterial3D.new()
	fm.albedo_color = Color(0.8, 0.78, 0.72)
	floor.material_override = fm
	add_child(floor)
	var l := DirectionalLight3D.new()
	l.rotation_degrees = Vector3(-40, 65, 0)
	l.shadow_enabled = true
	add_child(l)
	var env := WorldEnvironment.new()
	var e := Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color(0.75, 0.85, 0.95)
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color(0.35, 0.35, 0.4)
	env.environment = e
	add_child(env)
	var c := Camera3D.new()
	add_child(c)
	c.fov = 40
	c.look_at_from_position(Vector3(0, 1.4, 7.6), Vector3(0, -0.2, 0))
	# the post-processing layer
	var layer := CanvasLayer.new()
	add_child(layer)
	var rect := ColorRect.new()
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	post = ShaderMaterial.new()
	post.shader = load("res://addons/manga_screentone/manga_screentone_post.gdshader")
	rect.material = post
	layer.add_child(rect)

func _unhandled_input(event):
	if event is InputEventKey and event.pressed:
		var k: int = event.keycode - KEY_0
		if k >= 0 and k <= 3:
			post.set_shader_parameter("pattern", k)
