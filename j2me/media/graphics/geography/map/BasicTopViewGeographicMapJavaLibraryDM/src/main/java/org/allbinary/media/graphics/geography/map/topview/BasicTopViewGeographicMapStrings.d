/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_media_graphics_geography_map_topview_BasicTopViewGeographicMapStrings;

import jall;

class BasicTopViewGeographicMapStrings : JObjectBase
{
    string DEFAULT = "Default";
    string OTHER = "Other";
    string WALL = "Wall";
    string OFF_MAP = "OffMap";
    string FLOOR = "Floor";
    string DOOR = "Door";
    string STAIRS_UP = "StairsUp";
    string STAIRS_DOWN = "StairsDown";
    private static __gshared BasicTopViewGeographicMapStrings jcell_instance;
    private static ref BasicTopViewGeographicMapStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicTopViewGeographicMapStrings();
}
    

    static BasicTopViewGeographicMapStrings getInstance()
    {
        return BasicTopViewGeographicMapStrings.instance;
    }
}

