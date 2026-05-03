extends CharacterBody2D

@onready var rayCast: RayCast2D = $RayCast2D
@onready var animatedSprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED: float = 10.0

var directionX: int = -1
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	
	velocity.x = SPEED * directionX
	
	if not rayCast.is_colliding():
		directionX *= -1
		rayCast.position.x *= -1
	
	move_and_slide()
	
	#play animation
	if velocity.x != 0:
		animatedSprite.play('walk')
		animatedSprite.flip_h = velocity.x > 0
	else:
		animatedSprite.play('idle')

func _on_area_2d_body_entered(body: Node2D) -> void:
	#player falling too fast couldn't regestered
	if 'velocity' in body:
		if body.velocity.y > 0 and body.is_in_group('player'):
			print('player stepped on an enemy')
			SignalBus.playerBounce.emit()
			queue_free()
			
	SignalBus.updateScore.emit(10)
