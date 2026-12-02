class_name MovementComponent
extends Node

@export_category("MODEL")
@export var bodyModel:MeshInstance3D
@export var leftWheel:MeshInstance3D
@export var rightWheel:MeshInstance3D
@export var carModel:Node3D

@export_category("STATS")
@export var groundRay:RayCast3D
var sphereOffset = Vector3.DOWN
@export var acceleration := 35.0
@export var steering := 18.0
@export var turnSpeed := 4.0
@export var turnLimit := 0.75
var bodyTilt = 35.0

func physics_update(delta:float, speedInput:float, turnInput:float, body:RigidBody3D):
	turnInput  *= deg_to_rad(steering)
	speedInput *= acceleration
	carModel.position = body.position
	if groundRay.is_colliding():
		body.apply_central_force(-carModel.global_transform.basis.z * speedInput)
		var n = groundRay.get_collision_normal()
		var xform = align_with_y(carModel.global_transform, n)
		carModel.global_transform = carModel.global_transform.interpolate_with(xform, 10.0*delta)
	rightWheel.rotation.y = turnInput
	leftWheel.rotation.y = turnInput
	var t = -turnInput * body.linear_velocity.length() / bodyTilt
	bodyModel.rotation.z = lerp(bodyModel.rotation.z, t, 10 * delta)

	if body.linear_velocity.length() > turnLimit:
		var newBasis = carModel.global_transform.basis.rotated(carModel.global_transform.basis.y, turnInput)
		carModel.global_transform.basis = carModel.global_transform.basis.slerp(newBasis, turnSpeed * delta)
		carModel.global_transform = carModel.global_transform.orthonormalized()
	

func align_with_y(xform:Transform3D, new_y:Vector3):
	xform.basis.y = new_y
	xform.basis.x = -xform.basis.z.cross(new_y)
	xform.basis = xform.basis.orthonormalized()
	return xform.orthonormalized()
