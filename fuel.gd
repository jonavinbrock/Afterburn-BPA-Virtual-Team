extends Control
class_name Fuel

var current_fuel: int = 100

func _ready() -> void:
	GlobalAtributes.fuel = current_fuel

func burn_fuel(value: int):
	current_fuel += value
	emit_signal("fuel_burned", value)
