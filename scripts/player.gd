extends CharacterBody2D

var speed: int = 100
var player_state: String

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "up", "down")

	if direction.x == 0 and direction.y == 0:
		player_state = "idle"
	elif direction.x != 0 or direction.y != 0:
		player_state = "walking"

	velocity = direction * speed
	move_and_slide()
	play_anim(direction)


func play_anim(_dir: Vector2) -> void:
	if player_state == "idle":
		$AnimatedSprite2D.play("idle")
	if player_state == "walking":
		if _dir.y == -1:
			$AnimatedSprite2D.play("n-walk")
		if _dir.y == 1:
			$AnimatedSprite2D.play("s-walk")
		if _dir.x == -1:
			$AnimatedSprite2D.play("w-walk")
		if _dir.x == 1:
			$AnimatedSprite2D.play("e-walk")
		if _dir.x > 0.5 and _dir.y < -0.5:
			$AnimatedSprite2D.play("ne-walk")
		if _dir.x > 0.5 and _dir.y > 0.5:
			$AnimatedSprite2D.play("se-walk")
		if _dir.x < -0.5 and _dir.y < -0.5:
			$AnimatedSprite2D.play("nw-walk")
		if _dir.x < -0.5 and _dir.y > 0.5:
			$AnimatedSprite2D.play("sw-walk")


func player() -> void:
	pass
