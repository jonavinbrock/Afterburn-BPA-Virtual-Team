extends Label

var fuel = 100
var time_elapsed = 0.0

func _ready() -> void:
	GlobalAtributes.fuel = fuel
	update_fuel()

func _process(delta: float) -> void:
	time_elapsed += delta
	if time_elapsed >= 0.01:
		burn_fuel(1)
		time_elapsed = 0.0

func add_points(amount):
	fuel -= amount
	update_fuel()
	
func update_fuel():
	text = "Fuel: %d" % fuel
	GlobalAtributes.fuel = fuel
