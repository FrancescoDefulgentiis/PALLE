class_name Game
extends Node2D

#const flipper_definition: EntityDefinition = preload("res://assets/definitions/entities/actors/entity_definition_flipper.tres")

@onready var left_flipper: AnimatedSprite2D = $Left_flipper
@onready var right_flipper: AnimatedSprite2D = $Right_flipper
@onready var event_handler: EventHandler = $EventHandler
@onready var entities: Node2D = $Entities
@onready var map: Map = $Map
@onready var camera: Camera2D = $Camera2D

func _process(_delta: float) -> void:
	var action: Action = event_handler.get_action()
	match action:
		FlippingAction:
			var flipper = left_flipper if action.is_left else right_flipper
			flipper.play("flip_up" if action.is_just_pressed else "flip_down")
			
		EscapeAction:
			get_tree().quit()
