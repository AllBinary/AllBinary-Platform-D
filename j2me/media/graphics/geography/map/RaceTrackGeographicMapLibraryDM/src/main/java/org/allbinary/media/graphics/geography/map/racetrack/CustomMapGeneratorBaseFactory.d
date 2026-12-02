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
module org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;

class CustomMapGeneratorBaseFactory : JObjectBase
{
    alias CustomMapGeneratorBase = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    private static __gshared CustomMapGeneratorBaseFactory jcell_instance;
    private static ref CustomMapGeneratorBaseFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new CustomMapGeneratorBaseFactory();
}
    

    static CustomMapGeneratorBaseFactory getInstance()
    {
        return CustomMapGeneratorBaseFactory.instance;
    }
    

    this()
    {
    }
    

    CustomMapGeneratorBase create(RaceTrackGeographicMap raceTrackGeographicMap)
    {
        return new CustomMapGeneratorBase();
    }
}

