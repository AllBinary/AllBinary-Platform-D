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
module org_allbinary_game_physics_FrictionProperties;

import jall;
static import org_allbinary_game_physics_friction_FrictionData;
static import org_allbinary_game_physics_velocity_DragVelocityBehavior;
static import org_allbinary_game_physics_velocity_VelocityProperties;

class FrictionProperties : JObjectBase
{
    alias FrictionData = org_allbinary_game_physics_friction_FrictionData.FrictionData;
    alias DragVelocityBehavior = org_allbinary_game_physics_velocity_DragVelocityBehavior.DragVelocityBehavior;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    

    this()
    {
    }
    

    void friction(VelocityProperties velocityProperties, int nominator)
    {
        DragVelocityBehavior.instance.reduce(velocityProperties, nominator, FrictionData.getFrictionDenominator());
    }
}

