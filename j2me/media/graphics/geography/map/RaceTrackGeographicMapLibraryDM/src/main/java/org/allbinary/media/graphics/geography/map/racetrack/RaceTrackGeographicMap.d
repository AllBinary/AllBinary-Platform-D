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
module org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMap;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase;
static import org_allbinary_media_graphics_geography_map_racetrack_BasicGeographicMapFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;
static import org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory;

class RaceTrackGeographicMap : org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellPositionBaseFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionBaseFactory.GeographicMapCellPositionBaseFactory;
    alias GeographicMapCellPositionFactoryInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInterface.GeographicMapCellPositionFactoryInterface;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias BaseRaceTrackGeographicMap = org_allbinary_media_graphics_geography_map_racetrack_BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap;
    alias CustomMapGeneratorBase = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBase.CustomMapGeneratorBase;
    alias BasicGeographicMapFactory = org_allbinary_media_graphics_geography_map_racetrack_BasicGeographicMapFactory.BasicGeographicMapFactory;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    alias AllBinaryTiledLayerFactoryInterface = org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface;
    alias CustomMapGeneratorBaseFactory = org_allbinary_media_graphics_geography_map_racetrack_CustomMapGeneratorBaseFactory.CustomMapGeneratorBaseFactory;
    private CustomMapGeneratorBase customMapGenerator;
    

    this(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory)
    {
        super(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance(raceTrackInfo, raceTrackData), new BasicGeographicMapFactory().getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.customMapGenerator = customMapGeneratorBaseFactory.create(this);
    }
    

    CustomMapGeneratorBase getCustomMapGenerator()
    {
        return this.customMapGenerator;
    }
    

    bool isValid(GeographicMapCellPosition geographicMapCellPosition)
    {
        int[][] customMapArray = this.customMapGenerator.getCustomMapArray();
        if (geographicMapCellPosition.getColumn() >= cast(int) customMapArray[0].length) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append("Column: ");
            stringBuffer.appendint(geographicMapCellPosition.getColumn());
            stringBuffer.append(" not in: ");
            stringBuffer.appendint(cast(int) customMapArray[0].length);
            this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getColumn() == cast(int) customMapArray[0].length) {
                return true;
            } else {
                return false;
            }
        } else if (geographicMapCellPosition.getRow() > cast(int) customMapArray.length) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append("Row: ");
            stringBuffer.appendint(geographicMapCellPosition.getRow());
            stringBuffer.append(" not in: ");
            stringBuffer.appendint(cast(int) customMapArray.length);
            this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getRow() == cast(int) customMapArray.length) {
                return true;
            } else {
                return false;
            }
        }
        return true;
    }
}

