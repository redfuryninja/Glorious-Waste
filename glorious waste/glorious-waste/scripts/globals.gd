extends Node


var max_hp = 100
var max_kg = 100
var clear = false
var gloves = true
var e_gloves = true
var gas_mask = true
var hazmat = true
var damage = {"holding": false, "edge": 0.0,"gas": 0.0,"hazard": 0.0,"zap": 0.0}
var origin_inventory: String
var inventory_type: String

var lockInput: int
var player_inventory = {"hp":100.0, "mass":0.0, "money":0.0, "gloves": 10.0, "e_gloves": 10.0, "gas_mask": 10.0, "hazmat":10.0, 
"appliances" : 0,"batteries": 0,"cans": 0,"car_batteries": 0,"cardboard": 0,"electrical": 0,"food": 0,
"furniture": 0,"garden": 0,"general": 0,"glass": 0,"hazardous": 0,"medical": 0,"mixed_recycling": 0,"motor_oil": 0,"plastic": 0,
"rubble": 0,"scrap_metal": 0,"textiles": 0,"wood": 0,"gold": 0, "empty": 0}

var bin_inventory = {"appliances" : 0,"batteries": 0,"cans": 0,"car_batteries": 0,"cardboard": 0,"electrical": 0,"food": 0,
"furniture": 0,"garden": 0,"general": 0,"glass": 0,"hazardous": 0,"medical": 0,"mixed_recycling": 0,"motor_oil": 0,"plastic": 0,
"rubble": 0,"scrap_metal": 0,"textiles": 0,"wood": 0, "empty": 0}

var minion_inventory = {"appliances" : 0,"batteries": 0,"cans": 0,"car_batteries": 10,"cardboard": 0,"electrical": 0,"food": 0,
"furniture": 0,"garden": 0,"general": 0,"glass": 0,"hazardous": 0,"medical": 0,"mixed_recycling": 0,"motor_oil": 10,"plastic": 0,
"rubble": 0,"scrap_metal": 0,"textiles": 0,"wood": 0}
var forklift: bool
var fuel: float = 0.0
var battery:float = 0.0
var forklift_pos: Vector2

var all_waste: Array[waste]

func reset():
	clear = false

	damage = {"holding": false, "edge": 0.0,"gas": 0.0,"hazard": 0.0,"zap": 0.0}

	player_inventory = {"hp":100.0, "mass":0.0, "money":0.0, "gloves": 10.0, "e_gloves": 10.0, "gas_mask": 10.0, "hazmat":10.0, 
	"appliances" : 0,"batteries": 0,"cans": 0,"car_batteries": 10,"cardboard": 0,"electrical": 0,"food": 0,
	"furniture": 0,"garden": 0,"general": 0,"glass": 0,"hazardous": 0,"medical": 0,"mixed_recycling": 0,"motor_oil": 10,"plastic": 0,
	"rubble": 0,"scrap_metal": 0,"textiles": 0,"wood": 0,"gold": 0, "empty": 0}
	
	if gloves == true: player_inventory["gloves"] = 1000
	if e_gloves == true: player_inventory["e_gloves"] = 1000
	if gas_mask == true: player_inventory["gas_mask"] = 1000
	if hazmat == true: player_inventory["hazmat"] = 1000
	
	bin_inventory = {"appliances" : 0,"batteries": 0,"cans": 0,"car_batteries": 0,"cardboard": 0,"electrical": 0,"food": 0,
	"furniture": 0,"garden": 0,"general": 0,"glass": 0,"hazardous": 0,"medical": 0,"mixed_recycling": 0,"motor_oil": 0,"plastic": 0,
	"rubble": 0,"scrap_metal": 0,"textiles": 0,"wood": 0, "empty": 0}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
