shader_type canvas_item;

uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 0, 1.0);
uniform bool activated = false;

void fragment() {
	vec4 actualFlashColorI_Lied = flash_color;
	vec4 sprite = texture(TEXTURE, UV);

	if (activated)
	{
		actualFlashColorI_Lied.a = sprite.a;
		COLOR = actualFlashColorI_Lied;
	}
}
