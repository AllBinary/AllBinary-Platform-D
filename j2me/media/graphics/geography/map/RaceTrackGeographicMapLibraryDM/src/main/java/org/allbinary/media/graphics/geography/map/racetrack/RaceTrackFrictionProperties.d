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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackFrictionProperties;

import jall;
static import org_allbinary_game_physics_friction_FrictionData;

class RaceTrackFrictionProperties : JObjectBase
{
    alias FrictionData = org_allbinary_game_physics_friction_FrictionData.FrictionData;
    private int ROAD_FRICTION_NOMINATOR;
    private int GROUND_FRICTION_NOMINATOR;
    

    this(int roadFriction, int groundFriction)
    {
        this.ROAD_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - roadFriction;
        this.GROUND_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - groundFriction;
    }
    

    int getRoadFrictionNominator()
    {
        return this.ROAD_FRICTION_NOMINATOR;
    }
    

    int getGroundFrictionNominator()
    {
        return this.GROUND_FRICTION_NOMINATOR;
    }
}

