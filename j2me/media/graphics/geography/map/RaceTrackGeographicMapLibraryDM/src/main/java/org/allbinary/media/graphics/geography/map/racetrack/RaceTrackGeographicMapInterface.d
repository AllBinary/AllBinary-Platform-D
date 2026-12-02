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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapInterface;

import jall;
static import org_allbinary_media_graphics_geography_map_GeographicMapInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;

interface RaceTrackGeographicMapInterface : JObject, org_allbinary_media_graphics_geography_map_GeographicMapInterface.GeographicMapInterface
{
    alias GeographicMapInterface = org_allbinary_media_graphics_geography_map_GeographicMapInterface.GeographicMapInterface;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    RaceTrackInfo getRaceTrackInfo();
    void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo);
    RaceTrackData getRaceTrackData();
    void setRaceTrackData(RaceTrackData raceTrackData);
}

