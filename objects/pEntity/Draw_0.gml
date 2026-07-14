if entityShadow && !lifted draw_sprite(sShadow,0,floor(x),floor(y));

if flash != 0
{
	shader_set(flashShader);
	uFlash = shader_get_uniform(flashShader, "flash");
	shader_set_uniform_f(uFlash, flash);
}

if entitySwapsPalette
{
	shader_set(shPalette);
	
	var _sampTargets = shader_get_sampler_index(shPalette, "samp_targets");
	var _uPaletteSize = shader_get_uniform(shPalette,"palette_size");
	var _uPaletteIndex = shader_get_uniform(shPalette,"palette_index");
	
	texture_set_stage(_sampTargets,sprite_get_texture(entityPalette[0],0));
	shader_set_uniform_f(_uPaletteSize, sprite_get_width(sSlimePalette), sprite_get_height(sSlimePalette));
	shader_set_uniform_f(_uPaletteIndex, entityPalette[1]);
}

draw_sprite_ext(
	sprite_index,
	image_index,
	floor(x),
	floor(y - z),
	image_xscale,
	image_yscale,
	image_angle,
	image_blend,
	image_alpha
);

if shader_current() != -1 shader_reset();