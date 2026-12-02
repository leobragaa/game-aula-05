extends CanvasLayer

@onready var coletados_steel = $ColetadosSteel
@onready var tempo_label = $Tempo
@onready var resultado_final = $ResultadoFinal
@onready var botao_reiniciar = $BotaoReiniciar


func _ready():
	botao_reiniciar.hide()
	botao_reiniciar.pressed.connect(_reiniciar)


func atualizar_coletados(atual):
	coletados_steel.text = "Steel Balls: %d" % atual


func atualizar_tempo(tempo):
	tempo_label.text = "Tempo: %02d" % int(ceil(tempo))


func mostrar_resultado(mensagem):
	resultado_final.text = mensagem

	if mensagem != "":
		botao_reiniciar.show()


func _reiniciar():
	get_tree().reload_current_scene()
