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
module org_allbinary_game_layer_VehicleFrictionProperties;

import jall;
static import org_allbinary_game_physics_FrictionProperties;
static import org_allbinary_game_physics_friction_FrictionData;

class VehicleFrictionProperties : org_allbinary_game_physics_FrictionProperties.FrictionProperties
{
    alias FrictionProperties = org_allbinary_game_physics_FrictionProperties.FrictionProperties;
    alias FrictionData = org_allbinary_game_physics_friction_FrictionData.FrictionData;
    private int TIRE_FRICTION_NOMINATOR;
    private int BRAKE_FRICTION_NOMINATOR;
    private int AIR_FRICTION_NOMINATOR;
    private int CRASH_FRICTION_NOMINATOR;
    

    this(int tireFriction, int brakeFriction, int airFriction, int crashFriction)
    {
        this.TIRE_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - tireFriction;
        this.BRAKE_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - brakeFriction;
        this.AIR_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - airFriction;
        this.CRASH_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - crashFriction;
    }
    

    int getTireFrictionNominator()
    {
        return this.TIRE_FRICTION_NOMINATOR;
    }
    

    int getBrakeFrictionNominator()
    {
        return this.BRAKE_FRICTION_NOMINATOR;
    }
    

    int getAirFrictionNominator()
    {
        return this.AIR_FRICTION_NOMINATOR;
    }
    

    int getCrashFrictionNominator()
    {
        return this.CRASH_FRICTION_NOMINATOR;
    }
}

