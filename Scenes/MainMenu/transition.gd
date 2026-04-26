extends Control

var tween_white_bg: Tween
var tween_blue_bg: Tween
var tween_loading_text: Tween

func _ready() -> void:
	show()
	transition_out()


func transition_in() -> void:
	$BlueBG.position.y = 1080
	$WhiteBG.position.y = 1080
	$AtastriaLogo.position.y = 1580
	
	
	
	tween_blue_bg = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween_blue_bg.tween_property($BlueBG, "position:y", 0, 0.8)
	
	tween_blue_bg = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween_blue_bg.tween_property($WhiteBG, "position:y", 0, 0.9)
	
	tween_blue_bg = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween_blue_bg.tween_property($AtastriaLogo, "position:y", 540, 1.2)
	
	$CD.start()

func transition_out() -> void:
	$BlueBG.position.y = 0
	$WhiteBG.position.y = 0
	$AtastriaLogo.position.y = 540
	
	
	
	tween_blue_bg = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tween_blue_bg.tween_property($BlueBG, "position:y", -1080, 0.7)
	
	tween_blue_bg = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tween_blue_bg.tween_property($WhiteBG, "position:y", -1080, 0.6)
	
	tween_blue_bg = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tween_blue_bg.tween_property($AtastriaLogo, "position:y", -1540, 0.7)
