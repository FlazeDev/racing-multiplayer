extends Node3D

@export_category("COMPONENTS")
@export var movementC:MovementComponent
@export var inputC:InputComponent
@export var body:RigidBody3D
@export var camera:Camera3D
@export var camHolder:Node3D
@export var carModel:Node3D

@export_category("STATS")
@export var cameraOffset:Vector3

func _process(delta: float) -> void:
	inputC.update(delta)

func _physics_process(delta: float) -> void:
	movementC.physics_update(delta, inputC.speedInput, inputC.turnInput, body)
	camHolder.global_position = carModel.global_position
	camHolder.rotation.y = carModel.rotation.y
