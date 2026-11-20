class_name RelicControl
extends Control

const RELICS_PER_PAGE := 5
const TWEEN_SCROLL_DURATION := 0.2

@export var left_button: TextureButton
@export var right_button: TextureButton

@onready var relics: HBoxContainer = %Relics
@onready var page_width: float = custom_minimum_size.x

var num_of_relics := 0
var current_page := 1
var max_page := 0
var tween: Tween

func _ready() -> void:
	if is_instance_valid(left_button) and not left_button.pressed.is_connected(_on_left_button_pressed):
		left_button.pressed.connect(_on_left_button_pressed)
	if is_instance_valid(right_button) and not right_button.pressed.is_connected(_on_right_button_pressed):
		right_button.pressed.connect(_on_right_button_pressed)
	for relic_ui :RelicUI in relics.get_children() :
		relic_ui.free()
	if relics and not relics.child_order_changed.is_connected(_on_relics_child_order_changed):
		relics.child_order_changed.connect(_on_relics_child_order_changed)
	update()

func update() -> void:
	num_of_relics = relics.get_child_count() if relics else 0
	max_page = maxi(1, ceili(num_of_relics / float(RELICS_PER_PAGE)))
	current_page = clampi(current_page, 1, max_page)

	if is_instance_valid(left_button):
		left_button.disabled = current_page <= 1
	if is_instance_valid(right_button):
		right_button.disabled = current_page >= max_page

func _tween_to(x_position: float) -> void:
	if tween:
		tween.kill()
	tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(relics, "position:x", x_position, TWEEN_SCROLL_DURATION)

func _on_left_button_pressed() -> void:
	if current_page > 1:
		current_page -= 1
		update()
		_tween_to(relics.position.x + page_width)

func _on_right_button_pressed() -> void:
	if current_page < max_page:
		current_page += 1
		update()
		_tween_to(relics.position.x - page_width)

func _on_relics_child_order_changed() -> void:
	update()
