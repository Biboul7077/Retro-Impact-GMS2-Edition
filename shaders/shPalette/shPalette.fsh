//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform sampler2D samp_targets;
uniform vec2 palette_size;
uniform float palette_index;

void main()
{
	vec4 sampled = texture2D(gm_BaseTexture, v_vTexcoord);
	
	for (float i = 0.0; i < 16.0; i += 1.0)	{
	    vec3 target = texture2D(samp_targets, vec2(i / palette_size.x, 0.0)).rgb;
		if  (distance(target, sampled.rgb) < 0.001)
		{
			sampled.rgb = texture2D(samp_targets, vec2(i / palette_size.x, palette_index / palette_size.y)).rgb;
		}
	}
	
	gl_FragColor = sampled * v_vColour;
}
