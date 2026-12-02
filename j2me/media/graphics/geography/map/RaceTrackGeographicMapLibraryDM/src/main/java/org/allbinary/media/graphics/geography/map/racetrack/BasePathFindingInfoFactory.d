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
module org_allbinary_media_graphics_geography_map_racetrack_BasePathFindingInfoFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingNode;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory;

class BasePathFindingInfoFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_GeographicMapCellTypeFactory.GeographicMapCellTypeFactory;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias PathFindingNode = org_allbinary_media_graphics_geography_pathfinding_PathFindingNode.PathFindingNode;
    alias GeographicMapCellPositionFactoryInitVisitorInterface = org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface.GeographicMapCellPositionFactoryInitVisitorInterface;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias RaceTrackRoadsGeographicMapCellHistoryFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackRoadsGeographicMapCellHistoryFactory.RaceTrackRoadsGeographicMapCellHistoryFactory;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasePathFindingInfoFactory()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_BasePathFindingInfoFactory();
}
    

    void init_(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray)
    {
        class RaceTrackGeographicMapCellPositionFactoryInitVisitor : JObjectBase, org_allbinary_media_graphics_geography_map_GeographicMapCellPositionFactoryInitVisitorInterface.GeographicMapCellPositionFactoryInitVisitorInterface
        {
            private int startLineId;
            private int finishLineId;
            private BasePathFindingInfoFactory pathFindingInfoFactory;
            private BasicGeographicMap geographicMapInterface;
            private PathFindingInfo pathFindingInfo;
            private int[][] mapArray;
            

            this(BasePathFindingInfoFactory pathFindingInfoFactory, BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int[][] mapArray)
            {
                this.pathFindingInfoFactory = pathFindingInfoFactory;
                this.geographicMapInterface = geographicMapInterface;
                this.pathFindingInfo = pathFindingInfo;
                this.mapArray = mapArray;
                GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory();
                this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType();
                this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType();
            }
            

            void visit(AllBinaryTiledLayer tiledLayer, GeographicMapCellPosition cellPosition)
            {
                int row = cellPosition.getRow();
                int column = cellPosition.getColumn();
                try {
                    int cellTypeId = this.mapArray[row][column];
                    int geographicCellType = this.geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId);
                    if (geographicCellType == this.startLineId) {
                        this.pathFindingInfoFactory.addStartPathFindingNode(this.pathFindingInfo, cellPosition);
                    }
                    if (geographicCellType == this.finishLineId) {
                        if (geographicCellType == this.startLineId) {
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface().getInstance(this.geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight()));
                        } else {
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, cellPosition);
                        }
                    }
                    GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory();
                    GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
                    if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get(geographicCellType))) {
                        RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance().track(cellPosition);
                    } else {
                    }
                } catch (JException e) {
                    CommonSeps commonSeps = CommonSeps.getInstance();
                    this.pathFindingInfoFactory.logUtil.put(jstr(new StringMaker().append(commonSeps.BRACKET_OPEN).appendint(row).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(column).append("] in [").appendint(cast(int) this.mapArray.length).append(commonSeps.BRACKET_CLOSE).append(commonSeps.BRACKET_OPEN).appendint(cast(int) this.mapArray[0].length).append(commonSeps.BRACKET_CLOSE)), this, "visit", e);
                    throw jthrowable(e);
                }
            }
        }
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(new RaceTrackGeographicMapCellPositionFactoryInitVisitor(this, geographicMapInterface, pathFindingInfo, mapArray));
    }
    

    private void addStartPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition startGeographicMapCellPosition)
    {
        pathFindingInfo.addStartPathFindingNode(new PathFindingNode(NullUtil.getInstance().NULL_OBJECT, startGeographicMapCellPosition));
    }
    

    private void addEndPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition endGeographicMapCellPosition)
    {
        pathFindingInfo.addEndPathFindingNode(new PathFindingNode(NullUtil.getInstance().NULL_OBJECT, endGeographicMapCellPosition));
    }
    

    PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int[][] graphArray)
    {
        throw jthrowable(new JRuntimeException());
    }
}

