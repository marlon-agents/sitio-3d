extends Node3D

const FPS := 30.0
const DUR := 6.0
const TOTAL := int(FPS * DUR)
const OUT_DIR := "/tmp/frames2"

var t := 0.0
var frame := 0
var captured := 0
var warmup := 6

var cam: Camera3D
var hero: Node3D
var hero_anim: AnimationPlayer
var sky_mat: ShaderMaterial
var ground_mat: ShaderMaterial
var rng := RandomNumberGenerator.new()

func sc(path: String, pos: Vector3, yaw := 0.0, s := 1.0) -> Node3D:
	var res: Resource = load(path)
	var n: Node3D = null
	if res is PackedScene:
		n = res.instantiate()
	elif res is Mesh:
		var mi := MeshInstance3D.new()
		mi.mesh = res
		n = mi
	if n == null:
		return null
	n.position = pos
	n.rotation.y = yaw
	n.scale = Vector3.ONE * s
	add_child(n)
	return n

func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(OUT_DIR)
	rng.seed = 7

	# --- Painted sky + fog + sun ---
	var env := Environment.new()
	var sky := Sky.new()
	var sky_sh := Shader.new()
	sky_sh.code = """
shader_type sky;
uniform float time;
float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float noise(vec2 p) {
	vec2 i = floor(p); vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y);
}
float fbm(vec2 p) {
	float v = 0.0; float a = 0.5;
	for (int i = 0; i < 4; i++) { v += a * noise(p); p *= 2.1; a *= 0.5; }
	return v;
}
void sky() {
	float h = clamp(EYEDIR.y, -0.1, 1.0);
	vec3 top = vec3(0.28, 0.50, 0.88);
	vec3 horizon = vec3(0.98, 0.87, 0.62);
	vec3 col = mix(horizon, top, smoothstep(-0.02, 0.30, h));
	vec2 cuv = EYEDIR.xz / max(EYEDIR.y + 0.25, 0.12);
	float cl = fbm(cuv * 0.9 + vec2(time * 0.01, 0.0));
	float cloud = smoothstep(0.63, 0.80, cl) * smoothstep(0.02, 0.25, EYEDIR.y);
	col = mix(col, vec3(1.0, 0.98, 0.92), cloud * 0.85);
	col = floor(col * 24.0 + 0.5) / 24.0;
	COLOR = col;
}
"""
	sky_mat = ShaderMaterial.new()
	sky_mat.shader = sky_sh
	sky.sky_material = sky_mat
	env.sky = sky
	env.background_mode = Environment.BG_SKY
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.75, 0.82, 0.75)
	env.ambient_light_energy = 0.85
	env.fog_enabled = true
	env.fog_light_color = Color(0.85, 0.88, 0.8)
	env.fog_density = 0.012
	env.fog_sky_affect = 0.6
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-42, -35, 0)
	sun.light_color = Color(1.0, 0.93, 0.78)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	add_child(sun)

	# --- Painted ground with dirt path ---
	var gsh := Shader.new()
	gsh.code = """
shader_type spatial;
uniform float time;
float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float noise(vec2 p) {
	vec2 i = floor(p); vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y);
}
void fragment() {
	vec2 p = VERTEX.xz;
	float n = noise(p * 0.35) * 0.6 + noise(p * 1.4) * 0.4;
	vec3 g1 = vec3(0.28, 0.48, 0.20);
	vec3 g2 = vec3(0.45, 0.62, 0.25);
	vec3 col = mix(g1, g2, n);
	float curve = 0.8 * sin(p.y * 0.18);
	float d = abs(p.x - curve);
	float path = smoothstep(0.85, 0.45, d) * step(-9.5, p.y);
	vec3 dirt = vec3(0.62, 0.50, 0.36) * (0.9 + 0.2 * noise(p * 2.0));
	col = mix(col, dirt, path * 0.9);
	ALBEDO = col;
	ROUGHNESS = 1.0;
}
void light() {
	float d = clamp(dot(NORMAL, LIGHT), 0.0, 1.0);
	float s = floor(d * 3.0 + 0.5) / 3.0;
	DIFFUSE_LIGHT += ALBEDO * LIGHT_COLOR * (0.30 + 0.70 * s) * ATTENUATION;
}
"""
	ground_mat = ShaderMaterial.new()
	ground_mat.shader = gsh
	var ground_mesh := PlaneMesh.new()
	ground_mesh.size = Vector2(160, 160)
	var ground := MeshInstance3D.new()
	ground.mesh = ground_mesh
	ground.material_override = ground_mat
	add_child(ground)

	# --- House (KayKit building as farmhouse stand-in) ---
	sc("res://assets/building_C.gltf", Vector3(0, 0, -11.5), PI, 1.5)

	# --- Rabicó: pig near the house ---
	var pig := sc("res://assets/Pig.obj", Vector3(2.9, 0, -6.8), -0.6, 0.02)
	var pink := StandardMaterial3D.new()
	pink.albedo_color = Color(0.95, 0.65, 0.65)
	if pig is MeshInstance3D:
		pig.material_override = pink
	elif pig:
		for child in pig.get_children():
			if child is MeshInstance3D:
				child.material_override = pink

	# --- Hero (Mage as Emília stand-in) ---
	hero = sc("res://assets/Mage.glb", Vector3(0.9, 0, -1.4), 0.35, 1.1)
	hero_anim = hero.find_child("AnimationPlayer", true, false) as AnimationPlayer
	if hero_anim:
		for cand in ["Idle", "Idle_2", "Walk", "Walking_A"]:
			if hero_anim.has_animation(cand):
				hero_anim.play(cand)
				break

	# --- Nature scatter ---
	var trees := ["CommonTree_1", "CommonTree_2", "CommonTree_3"]
	for i in 14:
		var a := rng.randf_range(0, TAU)
		var r := rng.randf_range(7.0, 24.0)
		var p := Vector3(cos(a) * r, 0, -4.0 + sin(a) * r)
		if abs(p.x - 0.8 * sin(p.z * 0.18)) < 1.6 and p.z > -9.5:
			continue
		if abs(p.x) < 5.5 and p.z < -5.0 and p.z > -16.0:
			continue
		if p.z > -6.0 and abs(p.x) < 8.0:
			continue
		sc("res://assets/%s.gltf" % trees[rng.randi() % trees.size()], p, rng.randf_range(0, TAU), rng.randf_range(0.8, 1.4))

	var bushes := ["Bush_Large_Flowers", "Bush_Common_Flowers", "Plant_1_Big"]
	for i in 10:
		var a := rng.randf_range(0, TAU)
		var r := rng.randf_range(4.0, 18.0)
		var p := Vector3(cos(a) * r, 0, -4.0 + sin(a) * r)
		if abs(p.x - 0.8 * sin(p.z * 0.18)) < 1.6 and p.z > -9.5:
			continue
		if abs(p.x) < 5.5 and p.z < -5.0 and p.z > -16.0:
			continue
		if p.z > -6.0 and abs(p.x) < 8.0:
			continue
		sc("res://assets/%s.gltf" % bushes[rng.randi() % bushes.size()], p, rng.randf_range(0, TAU), rng.randf_range(0.8, 1.3))

	for i in 26:
		var a := rng.randf_range(0, TAU)
		var r := rng.randf_range(2.5, 20.0)
		var p := Vector3(cos(a) * r, 0, -4.0 + sin(a) * r)
		if abs(p.x - 0.8 * sin(p.z * 0.18)) < 1.4 and p.z > -9.5:
			continue
		if abs(p.x) < 5.5 and p.z < -5.0 and p.z > -16.0:
			continue
		if p.z > -6.0 and abs(p.x) < 8.0:
			continue
		sc("res://assets/Flower_%d_Group.gltf" % (3 if i % 2 == 0 else 4), p, rng.randf_range(0, TAU), rng.randf_range(0.9, 1.4))

	var grasses := ["Grass_Common_Tall", "Grass_Wispy_Tall"]
	for i in 90:
		var a := rng.randf_range(0, TAU)
		var r := rng.randf_range(1.8, 22.0)
		var p := Vector3(cos(a) * r, 0, -4.0 + sin(a) * r)
		if abs(p.x - 0.8 * sin(p.z * 0.18)) < 1.3 and p.z > -9.5:
			continue
		if abs(p.x) < 5.5 and p.z < -5.0 and p.z > -16.0:
			continue
		if p.z > -6.0 and abs(p.x) < 8.0:
			continue
		sc("res://assets/%s.gltf" % grasses[rng.randi() % grasses.size()], p, rng.randf_range(0, TAU), rng.randf_range(0.9, 1.6))

	var rocks := ["Rock_Big_1", "Rock_Big_2", "RockPath_Round_Small_1"]
	for i in 6:
		var a := rng.randf_range(0, TAU)
		var r := rng.randf_range(9.0, 22.0)
		var p := Vector3(cos(a) * r, 0, -4.0 + sin(a) * r)
		if abs(p.x - 0.8 * sin(p.z * 0.18)) < 1.6 and p.z > -9.5:
			continue
		if abs(p.x) < 5.5 and p.z < -5.0 and p.z > -16.0:
			continue
		if p.z > -6.0 and abs(p.x) < 8.0:
			continue
		sc("res://assets/%s.gltf" % rocks[rng.randi() % rocks.size()], p, rng.randf_range(0, TAU), rng.randf_range(0.6, 1.2))

	sc("res://assets/Mushroom_RedCap.gltf", Vector3(-3.2, 0, 2.5), 0.0, 1.4)

	# --- Camera: slow 3rd-person drift framing hero + house ---
	cam = Camera3D.new()
	cam.fov = 52.0
	add_child(cam)
	update_scene()

func update_scene() -> void:
	var a: float = lerpf(-0.35, 0.45, t / DUR)
	var r := 8.2
	var target := Vector3(0.4, 1.6, -4.2)
	cam.position = target + Vector3(sin(a) * r, 1.25 + 0.2 * sin(t * 0.4), cos(a) * r)
	cam.look_at(target, Vector3.UP)
	if hero:
		hero.position.y = 0.03 * sin(t * 2.0)
	var mats: Array = [sky_mat, ground_mat]
	for m in mats:
		if m:
			m.set_shader_parameter("time", t)

func _process(_delta: float) -> void:
	if frame < warmup:
		frame += 1
		t += 1.0 / FPS
		update_scene()
		return
	if captured < TOTAL:
		var img := get_viewport().get_texture().get_image()
		img.save_png("%s/f%04d.png" % [OUT_DIR, captured])
		captured += 1
		t += 1.0 / FPS
		update_scene()
		if captured >= TOTAL:
			get_tree().quit()
