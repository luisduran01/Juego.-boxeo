extends Control

## Menú de opciones: volumen de Música y SFX (sliders separados) guardados en disco,
## y pantalla de instrucciones con los controles del juego.

const MAIN_MENU_SCENE := "res://scenes/menus/main_menu.tscn"

const CONTROLS_TEXT := """Movimiento: W A S D
Jab: J o clic izquierdo
Cross: K o clic derecho
Gancho izquierdo: U / Gancho derecho: I
Uppercut izquierdo: O / Uppercut derecho: L
Guardia: Shift izquierdo
Golpe al cuerpo: Ctrl izquierdo
Esquivar: Q (izq) / E (der)
Agacharse: Espacio
Pausar: Escape
Reiniciar tras el final: R
Mandos: stick izquierdo para moverse, botones principales para golpear."""

var _music_slider: HSlider
var _sfx_slider: HSlider

func _ready() -> void:
	_build_ui()
	_music_slider.value = SettingsStore.get_volume_db("Music")
	_sfx_slider.value = SettingsStore.get_volume_db("SFX")

func _build_ui() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = Color(0.06, 0.06, 0.08, 1.0)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_CENTER)
	box.custom_minimum_size = Vector2(560, 0)
	box.position = Vector2(-280, -220)
	box.add_theme_constant_override("separation", 14)
	add_child(box)

	var title := Label.new()
	title.text = "OPCIONES"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 36)
	box.add_child(title)

	_music_slider = _add_volume_row(box, "Música", "Music")
	_sfx_slider = _add_volume_row(box, "Efectos (SFX)", "SFX")

	var controls_title := Label.new()
	controls_title.text = "CONTROLES"
	controls_title.add_theme_font_size_override("font_size", 22)
	box.add_child(controls_title)

	var controls := Label.new()
	controls.text = CONTROLS_TEXT
	box.add_child(controls)

	var back := Button.new()
	back.text = "VOLVER"
	back.pressed.connect(_on_back_pressed)
	box.add_child(back)
	back.grab_focus()

func _add_volume_row(parent: Control, label_text: String, bus_name: String) -> HSlider:
	var label := Label.new()
	label.text = label_text
	parent.add_child(label)

	var slider := HSlider.new()
	slider.min_value = SettingsStore.MIN_DB
	slider.max_value = SettingsStore.MAX_DB
	slider.step = 1.0
	slider.custom_minimum_size = Vector2(560, 24)
	slider.value_changed.connect(func(v: float): SettingsStore.set_volume_db(bus_name, v))
	parent.add_child(slider)
	return slider

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_on_back_pressed()
