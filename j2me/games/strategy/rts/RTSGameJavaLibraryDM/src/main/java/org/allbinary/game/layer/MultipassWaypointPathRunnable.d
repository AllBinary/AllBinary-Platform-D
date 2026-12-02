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
module org_allbinary_game_layer_MultipassWaypointPathRunnable;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_thread_ARunnable;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_pathfinding_MultipassState;
static import org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListUtil;
static import org_allbinary_game_layer_WaypointPathRunnableBase;
static import org_allbinary_game_layer_WaypointBehaviorBase;

class MultipassWaypointPathRunnable : org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias ARunnable = org_allbinary_thread_ARunnable.ARunnable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias MultipassState = org_allbinary_media_graphics_geography_pathfinding_MultipassState.MultipassState;
    alias PathFindingInfo = org_allbinary_media_graphics_geography_pathfinding_PathFindingInfo.PathFindingInfo;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListUtil = org_allbinary_util_BasicArrayListUtil.BasicArrayListUtil;
    alias WaypointPathRunnableBase = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    LogUtil logUtil;
    private BasicArrayListUtil basicArrayListUtil;
    private MultipassState multipassState;
    private bool done = false;
    private BasicArrayList list;
    private JObject pathFindingInfo;
    private Runnable FIRST_RUNNABLE;
    private Runnable SECOND_RUNNABLE;
    private Runnable END_RUNNABLE;
    private Runnable ALREADY_ENDED_RUNNABLE;
    private Runnable currentPassRunnable;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MultipassWaypointPathRunnable()
{
    this.logUtil = LogUtil.getInstance();
    this.basicArrayListUtil = BasicArrayListUtil.getInstance();
    this.multipassState = new MultipassState();
    this.list = this.basicArrayListUtil.getImmutableInstance();
    this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
    this.FIRST_RUNNABLE = new MultipassWaypointPathRunnable.FirstRunnable(this);
    this.SECOND_RUNNABLE = new MultipassWaypointPathRunnable.SecondRunnable(this);
    this.END_RUNNABLE = new MultipassWaypointPathRunnable.EndRunnable(this);
    this.ALREADY_ENDED_RUNNABLE = new class ARunnable
    {

        override void run()
        {
            throw jthrowable(new JRuntimeException());
        }
    };
    this.currentPassRunnable = this.FIRST_RUNNABLE;
}
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "setRunning") && __traits(getOverloads, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "setRunning").length > 0) alias setRunning = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase.setRunning;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "run") && __traits(getOverloads, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "run").length > 0) alias run = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase.run;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "isDone") && __traits(getOverloads, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "isDone").length > 0) alias isDone = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase.isDone;
    static if (__traits(hasMember, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "reset") && __traits(getOverloads, org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase, "reset").length > 0) alias reset = org_allbinary_game_layer_WaypointPathRunnableBase.WaypointPathRunnableBase.reset;
    

    this()
    {
        this.jfields_MultipassWaypointPathRunnable();
    }
    

    override void setRunning(bool isRunning)
    {
        this.runningP = isRunning;
        if (this.runningP) {
            this.reset();
            this.done = false;
        }
    }
    

    override void run()
    {
        LogUtil logUtil = LogUtil.getInstance();
        try {
            this.currentPassRunnable.run();
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
    }
    

    private void reset2()
    {
        this.multipassState.step = 0;
        this.multipassState.iteration = 0;
        this.multipassState.iteration2 = 0;
        this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
    }
    

    private void finish()
    {
        this.reset2();
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE;
        this.done = true;
    }
    

    override bool isDone()
    {
        return this.done;
    }
    

    override void reset()
    {
        this.reset2();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
        this.done = false;
    }
    

    private void processFirstRunnable()
    {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            this.reset2();
            GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition is null) {
                throw jthrowable(new JException("Should never be running here"));
            }
            this.pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition);
            PathFindingInfo localPathFindingInfo = jcast!(PathFindingInfo)(this.pathFindingInfo);
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list !is this.basicArrayListUtil.getImmutableInstance()) {
                this.END_RUNNABLE.run();
            } else {
                this.currentPassRunnable = this.SECOND_RUNNABLE;
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
        }
    }
    

    private void processSecondRunnable()
    {
        try {
            GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            PathFindingInfo localPathFindingInfo = jcast!(PathFindingInfo)(this.pathFindingInfo);
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (this.list !is this.basicArrayListUtil.getImmutableInstance()) {
                this.END_RUNNABLE.run();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
        }
    }
    

    private void processEndRunnable()
    {
        try {
            WaypointBehaviorBase waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            waypointBehavior.setWaypointPathsList(this.list);
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
        this.finish();
    }

    class FirstRunnable : org_allbinary_thread_ARunnable.ARunnable
    {
        private MultipassWaypointPathRunnable multipassWaypointPathRunnable;
        static if (__traits(hasMember, org_allbinary_thread_ARunnable.ARunnable, "run") && __traits(getOverloads, org_allbinary_thread_ARunnable.ARunnable, "run").length > 0) alias run = org_allbinary_thread_ARunnable.ARunnable.run;
        

        this(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
        {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        override void run()
        {
            this.multipassWaypointPathRunnable.processFirstRunnable();
        }
    }

    //private boolean first = true;
    class SecondRunnable : org_allbinary_thread_ARunnable.ARunnable
    {
        private MultipassWaypointPathRunnable multipassWaypointPathRunnable;
        static if (__traits(hasMember, org_allbinary_thread_ARunnable.ARunnable, "run") && __traits(getOverloads, org_allbinary_thread_ARunnable.ARunnable, "run").length > 0) alias run = org_allbinary_thread_ARunnable.ARunnable.run;
        

        this(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
        {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        override void run()
        {
            this.multipassWaypointPathRunnable.processSecondRunnable();
        }
    }

    class EndRunnable : org_allbinary_thread_ARunnable.ARunnable
    {
        private MultipassWaypointPathRunnable multipassWaypointPathRunnable;
        static if (__traits(hasMember, org_allbinary_thread_ARunnable.ARunnable, "run") && __traits(getOverloads, org_allbinary_thread_ARunnable.ARunnable, "run").length > 0) alias run = org_allbinary_thread_ARunnable.ARunnable.run;
        

        this(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
        {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        override void run()
        {
            this.multipassWaypointPathRunnable.processEndRunnable();
        }
    }
}

