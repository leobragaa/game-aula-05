extends Area2D

signal steel_ball

func _ready() -> void:
	body_entered.connect(_pegou_item)


func _pegou_item(body):
	if body.is_in_group("Player"):
		steel_ball.emit()
		queue_free()
