shader_type canvas_item;

uniform float radius;

void fragment() {
	vec2 centre = vec2(0.5, 0.5);
	vec2 local_coords = (UV - centre);
	float distance = length(local_coords);
	
	float circleRadius = radius / float(2);
	
	if (distance > circleRadius){
		discard;
	}
}


