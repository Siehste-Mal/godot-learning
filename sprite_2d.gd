extends Sprite2D

var velocity := Vector2(0, 0)
var max_speed := 500.0
var normal_speed := 500.0
var boost_speed := 1000.0
var steering_factor := 12.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction := Vector2(0,0)
	direction.x = Input.get_axis("go_left", "go_right")
	direction.y = Input.get_axis("go_up", "go_down")
	
	if direction.length() > 1.0:
		direction = direction.normalized()
	
	var desired_velocity := max_speed * direction
	var steering_vector := desired_velocity - velocity
	
	
	velocity += steering_vector * steering_factor * delta
	position += velocity * delta
	
	if direction.length() > 0.0:
		rotation = velocity.angle() - 37



	if Input.is_action_just_pressed("boost"):
		get_node("Timer").start()
		max_speed = boost_speed


func _on_timer_timeout() -> void:
	max_speed = normal_speed
