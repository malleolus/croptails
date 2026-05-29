class_name DamageComponent
extends Node2D

@export var max_damage = 1
@export var current_damamge = 0

signal max_damage_reached

func apply_damage(damage : int) -> void:
	current_damamge = clamp(current_damamge + damage, 0, max_damage)
	
	if current_damamge == max_damage:
		max_damage_reached.emit()
