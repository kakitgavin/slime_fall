extends CharacterBody2D

@onready var animatedSprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED: float = 50.0
const COYOTE_DURATION: float = 0.06
const JUMP_BUFFER_DURATION: float = 0.1
const MAX_FALL_SPEED: float = 350.0

var jumpSpeed: float = -300.0
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var coyoteTimer: float = 0.0
var jumpBufferTimer: float = 0.0
var pressTime: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.playerBounce.connect(bounce)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	var directionX: float = Input.get_axis("ui_left", "ui_right")
	velocity.x = directionX * SPEED
	
	velocity.y += gravity * delta
	if velocity.y > MAX_FALL_SPEED:
		velocity.y = MAX_FALL_SPEED

	if is_on_floor():
		coyoteTimer = COYOTE_DURATION
	else:
		coyoteTimer -= delta

	if Input.is_action_just_pressed("ui_up"):
		jumpBufferTimer = JUMP_BUFFER_DURATION

	if jumpBufferTimer > 0:
		jumpBufferTimer -= delta

	if (is_on_floor() or coyoteTimer > 0) and (jumpBufferTimer > 0):
		velocity.y = jumpSpeed
		coyoteTimer = 0
		jumpBufferTimer = 0
		
	if Input.is_action_just_released("ui_up") and velocity.y < 0:
		velocity.y *= 0.3

	move_and_slide()
	
	#play animation
	if directionX != 0:
		animatedSprite.play('slime_walk')
		animatedSprite.flip_h = directionX < 0
	else:
		animatedSprite.play('slime_idle')
		

func bounce():
	velocity.y = -200
