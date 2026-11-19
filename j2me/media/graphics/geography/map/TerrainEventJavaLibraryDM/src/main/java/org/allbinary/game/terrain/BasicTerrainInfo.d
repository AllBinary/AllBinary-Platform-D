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
module org_allbinary_game_terrain_BasicTerrainInfo;

import jall;
static import org_allbinary_math_Angle;
static import org_allbinary_math_AngleFactory;

class BasicTerrainInfo : JObjectBase
{
    alias Angle = org_allbinary_math_Angle.Angle;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    private Angle angle;
    private static __gshared BasicTerrainInfo jcell_NULL_BASIC_TERRAIN_INFO;
    static ref BasicTerrainInfo NULL_BASIC_TERRAIN_INFO() { jclinit(); return jcell_NULL_BASIC_TERRAIN_INFO; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_BASIC_TERRAIN_INFO = new BasicTerrainInfo(AngleFactory.getInstance().NOT_ANGLE);
}
    

    this(Angle angle)
    {
        this.angle = angle;
    }
    

    Angle getAngle()
    {
        return this.angle;
    }
    

    void setAngle(Angle angle)
    {
        this.angle = angle;
    }
}

