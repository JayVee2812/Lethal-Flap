shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 pixelColor = texture(TEXTURE, UV);
	pixelColor = vec4(1.0, 1.0, 1.0, pixelColor.a);
	COLOR = pixelColor;
	
	ALPHA = pixelColor.a * a
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
