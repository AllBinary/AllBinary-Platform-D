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
module org_allbinary_game_ag_layer_pickup_points_PointsResources;

import jall;

class PointsResources : JObjectBase
{
    string RESOURCE = "points_drop_20_by_20.png";
    string RESOURCE_2 = "points_2_drop_20_by_20.png";
    string RESOURCE_3 = "points_3_drop_20_by_20.png";
    string RESOURCE_4 = "points_4_drop_20_by_20.png";
    private static __gshared PointsResources jcell_SINGLETON;
    private static ref PointsResources SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new PointsResources();
}
    

    this()
    {
    }
    

    static PointsResources getInstance()
    {
        return PointsResources.SINGLETON;
    }
}

