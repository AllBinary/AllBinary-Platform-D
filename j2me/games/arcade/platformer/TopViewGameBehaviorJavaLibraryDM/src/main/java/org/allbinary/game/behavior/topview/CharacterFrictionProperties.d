/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_behavior_topview_CharacterFrictionProperties;

import jall;
static import org_allbinary_game_physics_FrictionProperties;
static import org_allbinary_game_physics_friction_FrictionData;

class CharacterFrictionProperties : org_allbinary_game_physics_FrictionProperties.FrictionProperties
{
    alias FrictionProperties = org_allbinary_game_physics_FrictionProperties.FrictionProperties;
    alias FrictionData = org_allbinary_game_physics_friction_FrictionData.FrictionData;
    private int WATER_FRICTION_NOMINATOR;
    private int AIR_FRICTION_NOMINATOR;
    private int COLLISION_FRICTION_NOMINATOR;
    

    this(int airFriction, int waterFriction, int collisionFriction)
    {
        this.AIR_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - airFriction;
        this.COLLISION_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - collisionFriction;
        this.WATER_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - waterFriction;
    }
    

    int getWATER_FRICTION_NOMINATOR()
    {
        return this.WATER_FRICTION_NOMINATOR;
    }
    

    int getAIR_FRICTION_NOMINATOR()
    {
        return this.AIR_FRICTION_NOMINATOR;
    }
    

    int getCOLLISION_FRICTION_NOMINATOR()
    {
        return this.COLLISION_FRICTION_NOMINATOR;
    }
}

