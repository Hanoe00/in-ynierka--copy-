class_name IntetntUI
extends HBoxContainer

@onready var icon: TextureRect = $Icon
@onready var text: Label = $Text

func update_intetnt(intent: Intent) ->void:
	if not intent:
		hide()
		return
	icon.texture = intent.icon
	icon.visible = icon.texture != null
	text.text = str(intent.current_text)
	text.visible = intent.current_text.length() >0
	show()
