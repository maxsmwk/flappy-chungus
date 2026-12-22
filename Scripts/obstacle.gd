extends Area2D

signal hit
@onready var upper_sprite: Sprite2D = $upper_sprite
@onready var upper_collision_rect: CollisionShape2D = $upper_collision_rect
@onready var upper_rect: ColorRect = $upper_collision_rect/upper_rect


@onready var lower_sprite: Sprite2D = $lower_sprite
@onready var lower_collision_rect: CollisionShape2D = $lower_collision_rect
@onready var lower_rect: ColorRect = $lower_collision_rect/lower_rect



var sprite_width: float
var sprite_height1: float 
var sprite_height2: float 
var y_coord_for_gap: float
var add_to_y_coord: float
var loaded = true


const SPRITE_WIDTH = 601.0
const SPRITE_HEIGHT = 573.0


#func _process(delta: float) -> void:
#	if is_instance_valid(self):
#		self.position.x -= SPEED * delta
#
#		
		
func _on_body_entered(body: Node2D) -> void:
	hit.emit()

	
func generate() -> void:
	#GEN VALS
	var rect_width = randi_range(50, 250)

	sprite_width = rect_width/ SPRITE_WIDTH


	

	#UPPER
	upper_sprite.scale.x = sprite_width
	upper_collision_rect.shape.size.x = rect_width
	upper_rect.size.x = rect_width

	#lower
	lower_sprite.scale.x = sprite_width
	lower_collision_rect.shape.size.x = rect_width
	lower_rect.size.x = rect_width
