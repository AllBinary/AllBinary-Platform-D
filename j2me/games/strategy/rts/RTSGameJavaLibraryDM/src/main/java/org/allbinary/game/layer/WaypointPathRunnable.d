/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_WaypointPathRunnable;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_game_layer_WaypointPathRunnableBase;
static import org_allbinary_game_layer_WaypointBehaviorBase;

class WaypointPathRunnable : org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias WaypointPathRunnableBase = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    LogUtil logUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointPathRunnable()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "run") && __traits(getOverloads, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "run").length > 0) alias run = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase.run;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "isDone") && __traits(getOverloads, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "isDone").length > 0) alias isDone = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase.isDone;
    

    this()
    {
        this.jfields_WaypointPathRunnable();
    }
    

    override void run()
    {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            WaypointBehaviorBase waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is null) {
                throw jthrowable(new JException("Should never be running here"));
            }
            waypointBehavior.setWaypointPathsList(this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsListRunnable(geographicMapCellPosition));
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
            Thread.sleep(15L + (this.priorityP * 2));
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
    }
    

    override bool isDone()
    {
        return true;
    }
}

