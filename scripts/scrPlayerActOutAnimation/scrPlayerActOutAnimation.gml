/// @desc PlayerActOutAnimation(_spr, _endScript) Carry out an animation and optionally a script when the animation end
/// @arg  _spr
/// @arg  _endScript

function PlayerActOutAnimation(_spr, _endScript = -1)
{
    state = PlayerStateAct;
    sprite_index = _spr;
    if _endScript != -1 animationEndScript = _endScript;
    localFrame = 0;
    image_index = 0;
    PlayerAnimateSprite();
}