extends Label

var text_to_show = "This is Atrolita. Every evening after school, she comes to her rooftop and spends time with her cat, Piku.
She enjoys these peaceful moments here—watching kids fly kites in the distance, listening to the soft rustling of drying clothes and the chirping of birds.
She waits here quietly until the sun goes down."
var index = 0

func _ready():
	text = ""
	show_text()

func show_text():
	while index < text_to_show.length():
		text += text_to_show[index]
		index += 1
		await get_tree().create_timer(0.08).timeout
