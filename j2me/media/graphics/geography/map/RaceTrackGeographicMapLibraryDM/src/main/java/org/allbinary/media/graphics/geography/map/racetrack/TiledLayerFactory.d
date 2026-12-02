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
module org_allbinary_media_graphics_geography_map_racetrack_TiledLayerFactory;

import jall;
static import javax_microedition_lcdui_game_TiledLayer;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;

class TiledLayerFactory : JObjectBase
{
    alias TiledLayer = javax_microedition_lcdui_game_TiledLayer.TiledLayer;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    

    TiledLayer getInstance(RaceTrackData raceTrackData)
    {
        int[][] mapArray = raceTrackData.getMapArray();
        return new TiledLayer(cast(int) mapArray[0].length, cast(int) mapArray.length, raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight());
    }
    

    TiledLayer getMiniInstance(RaceTrackData raceTrackData)
    {
        int[][] mapArray = raceTrackData.getMapArray();
        return new TiledLayer(cast(int) mapArray[0].length, cast(int) mapArray.length, raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight());
    }
}

