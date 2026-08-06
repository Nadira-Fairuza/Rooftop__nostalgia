extends Node2D

@onready var anim = $AnimatedSprite2D
@onready var area = $Area2D

var player_near = false

func _ready():
	# Connect signals
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

var hint_shown = false

func _on_body_entered(body):
	if body.name == "Player":
		player_near = true
		if not hint_shown:
			hint_shown = true
			var dialogue = get_tree().get_first_node_in_group("dialogue")
			if dialogue:
				dialogue.show_dialogue("Press E to interact with the cat 🐱", [
					{"text": "Okay", "action": func(): dialogue.hide_dialogue()}
				])

func _on_body_exited(body):
	print("Body exited:", body.name)
	if body.name == "Player":
		player_near = false
		print("Player left the cat")

func _process(delta):
	if player_near and Input.is_action_just_pressed("ui_accept"):
		print("E pressed near cat")  # debug
		open_dialogue()

func open_dialogue():
	var dialogue = get_tree().get_first_node_in_group("dialogue")
	if dialogue:
		print("Dialogue node found!")
		dialogue.show_dialogue("The cat looks at you softly 🐱", [
			{"text": "Pet the cat", "action": func(): pet_cat()},
			{"text": "Leave", "action": func(): dialogue.hide_dialogue()}
		])
	else:
		print("Dialogue node NOT found")

func pet_cat():
	anim.play("happy")  # make sure you have a "happy" animation
	var dialogue = get_tree().get_first_node_in_group("dialogue")
	if dialogue:
		dialogue.show_dialogue("The cat purrs happily ❤️", [
			{"text": "Aww", "action": func(): dialogue.hide_dialogue()}
		])
