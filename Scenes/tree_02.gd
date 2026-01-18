extends MeshInstance3D

func _ready() -> void:
	var multimesh_instance := $"../MultiMeshInstance3D"
	var multimesh = multimesh_instance.multimesh
	var mesh_node := $"."
	var mesh = mesh_node.mesh
	
	for i in multimesh.instance_count:
		var location = Vector2(randf_range(100, 1820), 500)
		var trans = Transform2D(0, location)
		multimesh.set_instance_transform_2d(i, trans)
