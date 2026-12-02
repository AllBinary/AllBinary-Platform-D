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
module org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorFactory;

import jall;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;

class CustomMapGeneratorFactory : org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory
{
    alias CustomMapGeneratorBaseFactory = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory;
    alias CustomMapGenerator = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGenerator.CustomMapGenerator;
    alias CustomMapGeneratorBase = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase;
    alias RaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap.RaceTrackGeographicMap;
    static if (__traits(hasMember, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory, "create") && __traits(getOverloads, org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory, "create").length > 0) alias create = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory.create;
    

    override CustomMapGeneratorBase create(RaceTrackGeographicMap raceTrackGeographicMap)
    {
        return new CustomMapGenerator(raceTrackGeographicMap);
    }
}

