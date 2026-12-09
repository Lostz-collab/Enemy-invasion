extends CharacterBody2D

@onready var coli: CollisionShape2D = $Collision

@onready var anim: AnimatedSprite2D = $Animation

const SPEED = 300.0
var attack_id = 1

func _ready() -> void:
	anim.play("idle")
	
func _physics_process(delta: float) -> void:

	var direction := Input.get_vector("left", "right", "up", "down")

	if direction:
		velocity = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)

	if direction.x > 0:
		anim.flip_h = false
	elif direction.x < 0:
		anim.flip_h = true
	
	if Input.is_action_just_pressed("guard"):
		anim.play("guard")
		coli.disabled = true
	elif Input.is_action_just_released("guard"):
		anim.play("idle")
		coli.disabled = false

	if !Input.is_action_just_pressed("guard") and Input.is_action_just_pressed("attack") and anim.animation != ("attack_" + str(attack_id)):
		attack_id = 1 if randf() < 0.5 else 2
		anim.play(("attack_" + str(attack_id)))

	if anim.animation != ("attack_" + str(attack_id)) and anim.animation != "guard":
		if direction.length() > 0:
			anim.play("walk")
		else:
			anim.play("idle")

	move_and_slide()


func _on_animation_animation_finished() -> void:
	if anim.animation == ("attack_" + str(attack_id)):
		anim.play("idle")
