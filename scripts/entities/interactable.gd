extends Node3D

class_name Interactable

@export
var mesh:MeshInstance3D

var meshMaterial:StandardMaterial3D

func _ready():
	# Duplicate the mesh's material so that it's unique.
	# This keeps all of the Cubes from lighting up due to sharing the same
	# material.
	mesh.set_surface_override_material(0, mesh.get_active_material(0).duplicate())
	meshMaterial = mesh.get_active_material(0)


func getInteractMessage(_player:Player) -> String:
	return "Press [E] to interact"
	
	
func interact(_player:Player):
	print("Interactable.interact(%s)" % name)


func toggleOutline():
	if (meshMaterial.stencil_mode == BaseMaterial3D.StencilMode.STENCIL_MODE_DISABLED):
		meshMaterial.stencil_mode = BaseMaterial3D.StencilMode.STENCIL_MODE_OUTLINE
	else:
		meshMaterial.stencil_mode = BaseMaterial3D.StencilMode.STENCIL_MODE_DISABLED	
