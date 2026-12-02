
extends Node2D

@export var quantidade_steel_balls := 80

var steel_ball_coletada := 0
var tempo_restante := 30.0
var final_game := false

const CanvasLayerSteel = preload("res://entilies/canvas_layer.tscn")
const SteelBallCena = preload("res://entilies/steel_ball.tscn")

var canvas

func _ready() -> void:
	canvas = CanvasLayerSteel.instantiate()
	add_child(canvas)

	canvas.mostrar_resultado("")
	gerar_steel_balls()
	atualizar_interface()


func atualizar_interface():
	canvas.atualizar_coletados(steel_ball_coletada)
	canvas.atualizar_tempo(tempo_restante)


func _process(delta: float) -> void:
	if final_game:
		return

	tempo_restante -= delta

	if tempo_restante <= 0:
		tempo_restante = 0
		steel_ball_total()

	atualizar_interface()


func coletar_steel_ball():
	if final_game:
		return

	steel_ball_coletada += 1

	atualizar_interface()

func gerar_steel_balls():

	for i in range(quantidade_steel_balls):

		var steel = SteelBallCena.instantiate()

		add_child(steel)

		steel.steel_ball.connect(coletar_steel_ball)

		steel.global_position = Vector2(
			randf_range(10, 1134),
			randf_range(15, 640)
		)
		
func steel_ball_total():
	final_game = true

	canvas.mostrar_resultado(
		"TEMPO ESGOTADO!\nTOTAL DE STEEL BALLS COLETADAS: %d" % steel_ball_coletada
	)
