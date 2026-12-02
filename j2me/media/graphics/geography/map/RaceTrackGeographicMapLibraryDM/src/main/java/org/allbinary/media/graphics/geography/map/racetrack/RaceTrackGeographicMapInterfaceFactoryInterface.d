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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterfaceFactoryInterface;

import jall;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;

interface RaceTrackGeographicMapInterfaceFactoryInterface : JObject
{
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    RaceTrackGeographicMap getLevelInstance(Integer id);
    RaceTrackGeographicMap getTrackInstance(Integer id);
}

