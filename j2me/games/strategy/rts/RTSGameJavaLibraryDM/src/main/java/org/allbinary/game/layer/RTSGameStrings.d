/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_RTSGameStrings;

import jall;

class RTSGameStrings : JObjectBase
{
    string DRAG_TO_SPOT = "Please Drag";
    string NOT_YOURS = "Not Yours";
    string NEW_UNIT = "New Unit";
    string NEW_WAYPOINT = "New Waypoint";
    string BUILDING = "Building";
    string UPGRADE = "Upgrading";
    string DOWNGRADE = "Downgrading";
    string NO_MONEY = "Not Enough Money";
    string SPOT_TAKEN = "Spot Taken";
    string BUILDING_COLLISION = "Building Collision";
    string STRUCTURE_TO_CLOSE = "Building To Close";
    string MAP_EDGE = "Map Edge";
    string ROAD_COLLISION = "Road Collision";
    string SELECT_BUILD_SPOT = "Select Build Spot";
    string BUILD_ON_PATH = "Not On Path";
    string DRAGGABLE = "Draggable";
    private static __gshared RTSGameStrings jcell_instance;
    private static ref RTSGameStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RTSGameStrings();
}
    

    static RTSGameStrings getInstance()
    {
        return RTSGameStrings.instance;
    }
}

