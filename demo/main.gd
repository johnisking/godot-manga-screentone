extends Node3D
func _ready():
	var sh: Shader = load("res://addons/manga_screentone/manga_screentone.gdshader")
	var meshes := [SphereMesh.new(), TorusMesh.new(), CapsuleMesh.new()]
	var pats := [1, 2, 3]
	var cols := [Color(1, 1, 1), Color(1.0, 0.8, 0.75), Color(0.75, 0.85, 1.0)]
	for i in 3:
		var m := ShaderMaterial.new()
		m.shader = sh
		m.set_shader_parameter("pattern", pats[i])
		m.set_shader_parameter("albedo", cols[i])
		var mi := MeshInstance3D.new()
		mi.mesh = meshes[i]
		mi.material_override = m
		mi.position = Vector3(-2.2 + i * 2.2, 0, 0)
		mi.scale = Vector3.ONE * 1.6
		if i == 1:
			mi.rotation_degrees = Vector3(70, 0, 0)
		add_child(mi)
	var l := DirectionalLight3D.new()
	l.rotation_degrees = Vector3(-30, 65, 0)
	add_child(l)
	var env := WorldEnvironment.new()
	var e := Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color(0.96, 0.95, 0.92)
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color(0, 0, 0)
	env.environment = e
	add_child(env)
	var c := Camera3D.new()
	add_child(c)
	c.fov = 40
	c.look_at_from_position(Vector3(0, 0.6, 7.6), Vector3.ZERO)
