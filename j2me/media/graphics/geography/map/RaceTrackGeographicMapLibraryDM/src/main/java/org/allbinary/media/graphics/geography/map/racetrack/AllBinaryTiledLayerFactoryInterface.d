// Generated Code Do Not Modify
module org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface;

import jall;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;

interface AllBinaryTiledLayerFactoryInterface : JObject
{
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    AllBinaryTiledLayer getInstance(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData);
    AllBinaryTiledLayer getMiniInstance(RaceTrackData raceTrackData);
}

