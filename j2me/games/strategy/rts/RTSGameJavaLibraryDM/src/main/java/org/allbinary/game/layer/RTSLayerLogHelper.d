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
module org_allbinary_game_layer_RTSLayerLogHelper;

import jall;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_math_NamedAngle;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class RTSLayerLogHelper : JObjectBase
{
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias NamedAngle = org_allbinary_math_NamedAngle.NamedAngle;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    private static __gshared RTSLayerLogHelper jcell_instance;
    private static ref RTSLayerLogHelper instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RTSLayerLogHelper();
}
    

    static RTSLayerLogHelper getInstance()
    {
        return RTSLayerLogHelper.instance;
    }
    

    void setClosestGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
    {
    }
    

    void trackTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, string reason)
    {
    }
    

    void turnTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo angleInfo, int angle, NamedAngle movementAngle, bool evading, int targetAngle)
    {
    }
    

    void doneMoving(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void closeEnough(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingUp(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void movingDown(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void currentMoveEnded(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void evade(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void rotateLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void rotateRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void handle(PathFindingLayerInterface associatedAdvancedRTSGameLayer, NamedAngle movementAngle)
    {
    }
    

    void noRotation(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
    {
    }
    

    void notOnPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList)
    {
    }
}

