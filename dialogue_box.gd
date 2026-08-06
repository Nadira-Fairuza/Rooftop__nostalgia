extends Control

@onready var label = $Label
@onready var choices = $VBoxContainer

func show_dialogue(text, options):
	visible = true
	label.text = text

	# Remove old buttons
	for child in choices.get_children():
		child.queue_free()

	# Add new buttons
	for option in options:
		var btn = Button.new()
		btn.text = option["text"]
		btn.pressed.connect(option["action"])
		choices.add_child(btn)

func hide_dialogue():
	visible = false
