#meta-name: Effect
#meta-description: Create an effect which can be applied to a target

class_name MyEffect
extends Effect

var member_var := 0 

func execute(_targets:Array[Node]) ->void:
	print("effect!")
