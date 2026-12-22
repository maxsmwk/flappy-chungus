extends Node

@onready var upper_sprite: Sprite2D = $killzone_upper/upper_sprite
@onready var lower_sprite: Sprite2D = $killzone_lower/lower_sprite
@onready var upper_collision_rect: CollisionShape2D = $killzone_upper/upper_collision_rect
@onready var collision_gap: CollisionShape2D = $gap_indicator/collision_gap
@onready var lower_collision_rect: CollisionShape2D = $killzone_lower/lower_collision_rect
@onready var obstacle: Node2D = $"."
@onready var killzone_lower: Area2D = $killzone_lower
@onready var gap_indicator: Area2D = $gap_indicator
@onready var killzone_upper: Area2D = $killzone_upper


var sprite_width: float
var sprite_height1: float 
var sprite_height2: float 
var y_coord_for_gap: float
var add_to_y_coord: float
var loaded = true


const SPRITE_WIDTH = 601.0
const SPRITE_HEIGHT = 573.0
const MAX_GAP = 473.0
const MIN_GAP = 230.0
const SPEED = 200
	
func generate() -> void:
	#GEN VALS
	var rect_width = randi_range(50, 250)
	var rect_height1 = randf_range(100.0, 250.0)
	var rect_height2 = randf_range(100.0, 250.0)
	var gap_height = randf_range(MIN_GAP, MAX_GAP)
	sprite_width = rect_width/ SPRITE_WIDTH
	sprite_height1 = rect_height1/ SPRITE_HEIGHT
	sprite_height2 = rect_height2/ SPRITE_HEIGHT

	#GAP RECT
	collision_gap.shape.size.x = rect_width
	collision_gap.shape.size.y = gap_height
	
	#GET AND SET Y
	y_coord_for_gap = gap_height/2
	add_to_y_coord = rect_height1/2
	upper_sprite.position.y = -y_coord_for_gap - add_to_y_coord
	upper_collision_rect.position.y = -y_coord_for_gap - add_to_y_coord
	lower_sprite.position.y = y_coord_for_gap + add_to_y_coord
	lower_collision_rect.position.y = y_coord_for_gap + add_to_y_coord
	#SET UPPER WIDTHS AND HEIGHTS
	
	#UPPER
	upper_sprite.scale.x = sprite_width
	upper_sprite.scale.y = sprite_height1
	upper_collision_rect.shape.size = Vector2(rect_width, rect_height1)

	#lower
	lower_sprite.scale.x = sprite_width
	lower_sprite.scale.y = sprite_height2
	lower_collision_rect.shape.size = Vector2(rect_width, rect_height2)

func _physics_process(delta: float) -> void:
	if is_instance_valid(obstacle):
		#GAP	
		gap_indicator.position.x -= SPEED * delta
	
	#LOWER MOVES
		killzone_lower.position.x -= SPEED * delta

	#UPPER MOVES
		killzone_upper.position.x -= SPEED * delta

	
