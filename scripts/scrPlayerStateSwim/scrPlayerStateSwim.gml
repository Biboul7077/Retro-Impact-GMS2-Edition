function PlayerStateSwim() 
{
    //-------------------    MOVEMENT    -------------------//
    var _speedSwim = speedWalk * 0.6;
    
    hSpeed = lengthdir_x(inputMagnitude * _speedSwim, inputDirection);
    vSpeed = lengthdir_y(inputMagnitude * _speedSwim, inputDirection);

    PlayerCollisionSolid();

    //-------------------    STAMINA CONSUMPTION    -------------------//
    //if (inputMagnitude > 0) {
    //    stamina -= 0.2; // ajuste selon ton système
    //    if (stamina <= 0) {
    //        stamina = 0;
    //        state = PlayerStateDrown; // ou PlayerStateLocked / Free selon ton choix
    //        exit; // on sort de la fonction
    //    }
    //}

    //-------------------    UPDATE SPRITE    -------------------//
    var _oldSprite = sprite_index;
    if (inputMagnitude != 0) {
        direction = inputDirection;
        sprite_index = sprWalk;
    } else {
        sprite_index = sprIdle;
    }
    if (_oldSprite != sprite_index) localFrame = 0;

    PlayerAnimateSprite();

    //-------------------    ACTIONS DISABLED    -------------------//
    // Pas de dodge ni d’attaque sous l’eau
    // Si tu veux autoriser certaines actions -> ajouter ici

    //-------------------    EXIT CONDITION    -------------------//
    if (!inWater) {
        state = PlayerStateFree;
		sprIdle = sLumineIdle;
		sprWalk = sLumineRun;
    }
}