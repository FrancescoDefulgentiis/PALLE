class_name FlippingAction
extends Action

var is_left: bool
var is_just_pressed: bool

func _init(is_left: bool, is_just_pressed: bool) -> void:
	self.is_left = is_left
	self.is_just_pressed = is_just_pressed

func perform(game: Game, entity: Entity) -> void:
	pass
