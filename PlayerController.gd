extends CharacterBody2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var container: Node2D = $container

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += 500 * delta 
	var x_input = Input.get_axis('ui_left','ui_right')
	velocity.x = x_input * 50
	if Input.is_action_just_pressed("ui_up"):
		velocity.y -= 200
	if x_input !=0 :
		container.scale.x = sign(x_input) * -1
		animation_player.play("run")
	else:
		animation_player.play("idle_stand")
	move_and_slide()
