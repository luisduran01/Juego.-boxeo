class_name SettingsStore
extends RefCounted

## Guarda y carga la configuración del jugador en user://settings.cfg.
## Uso estático: SettingsStore.apply_volumes() al iniciar el juego.

const PATH := "user://settings.cfg"
const SECTION_AUDIO := "audio"
const DEFAULT_MUSIC_DB := -6.0
const DEFAULT_SFX_DB := -6.0
const MIN_DB := -40.0
const MAX_DB := 0.0

static func _load() -> ConfigFile:
	var cfg := ConfigFile.new()
	# Si el archivo no existe, load devuelve un error y se usan los valores por defecto.
	cfg.load(PATH)
	return cfg

static func get_volume_db(bus_name: String) -> float:
	var default_db := DEFAULT_MUSIC_DB if bus_name == "Music" else DEFAULT_SFX_DB
	return float(_load().get_value(SECTION_AUDIO, bus_name, default_db))

static func set_volume_db(bus_name: String, value_db: float) -> void:
	var cfg := _load()
	cfg.set_value(SECTION_AUDIO, bus_name, clampf(value_db, MIN_DB, MAX_DB))
	cfg.save(PATH)
	_apply_bus(bus_name, value_db)

static func apply_volumes() -> void:
	_apply_bus("Music", get_volume_db("Music"))
	_apply_bus("SFX", get_volume_db("SFX"))

static func _apply_bus(bus_name: String, value_db: float) -> void:
	var idx := AudioServer.get_bus_index(bus_name)
	if idx == -1:
		# Si el bus no existe en el proyecto, no hay nada que ajustar.
		return
	AudioServer.set_bus_volume_db(idx, clampf(value_db, MIN_DB, MAX_DB))

const SECTION_SCORE := "score"

## Devuelve el récord guardado en disco (0 si no existe).
static func get_high_score() -> int:
	return int(_load().get_value(SECTION_SCORE, "high_score", 0))

## Guarda el puntaje si supera el récord. Devuelve el récord vigente.
static func update_high_score(points: int) -> int:
	var cfg := _load()
	var best := int(cfg.get_value(SECTION_SCORE, "high_score", 0))
	if points > best:
		best = points
		cfg.set_value(SECTION_SCORE, "high_score", best)
		cfg.save(PATH)
	return best
