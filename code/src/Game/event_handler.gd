class_name EventHandler
extends Node


func get_action() -> Action:
	var action: Action = null
	
	if Input.is_action_just_pressed("ui_left"):
		action = FlippingAction.new(true, true)
	elif Input.is_action_just_pressed("ui_right"):
		action = FlippingAction.new(false, true)
	elif Input.is_action_just_released("ui_left"):
		action = FlippingAction.new(true, false)
	elif Input.is_action_just_released("ui_right"):
		action = FlippingAction.new(false, false)
	
	if Input.is_action_just_pressed("ui_cancel"):
		action = EscapeAction.new()
	
	return action
