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
module org_allbinary_game_layer_AllBinaryTiledLayerFactory;

import jall;
static import javax_microedition_lcdui_game_TiledLayer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_media_graphics_geography_map_racetrack_TiledLayerFactory;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_AllBinaryJ2METiledLayer;

class AllBinaryTiledLayerFactory : JObjectBase, org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface
{
    alias TiledLayer = javax_microedition_lcdui_game_TiledLayer.TiledLayer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias AllBinaryTiledLayerFactoryInterface = org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias TiledLayerFactory = org_allbinary_media_graphics_geography_map_racetrack_TiledLayerFactory.TiledLayerFactory;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias AllBinaryJ2METiledLayer = org_allbinary_game_layer_AllBinaryJ2METiledLayer.AllBinaryJ2METiledLayer;
    

    AllBinaryTiledLayer getInstance(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
    {
        AllBinaryTiledLayer allbinaryTiledLayer;
        TiledLayer tiledLayer = new TiledLayerFactory().getInstance(raceTrackData);
        allbinaryTiledLayer = new AllBinaryJ2METiledLayer(raceTrackData.getId(), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
    }
    

    AllBinaryTiledLayer getMiniInstance(RaceTrackData raceTrackData)
    {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        TiledLayer tiledLayer = new TiledLayerFactory().getMiniInstance(raceTrackData);
        AllBinaryTiledLayer allbinaryTiledLayer = new AllBinaryJ2METiledLayer(smallIntegerSingletonFactory.getAt(raceTrackData.getId().intValue() + 100 + 1), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
    }
}

