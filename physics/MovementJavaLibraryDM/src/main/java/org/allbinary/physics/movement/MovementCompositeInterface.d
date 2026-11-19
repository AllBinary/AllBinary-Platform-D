/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
module org_allbinary_physics_movement_MovementCompositeInterface;

import jall;
static import org_allbinary_physics_movement_Movement;

interface MovementCompositeInterface : JObject
{
    alias Movement = org_allbinary_physics_movement_Movement.Movement;
    Movement getMovement();
}

