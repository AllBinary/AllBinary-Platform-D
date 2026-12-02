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
module org_allbinary_game_layer_WaypointPathRunnableBase;

import jall;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_math_LayerDistanceUtil;
static import org_allbinary_thread_PriorityRunnable;
static import org_allbinary_thread_RunnableInterface;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;

class WaypointPathRunnableBase : JObjectBase, org_allbinary_thread_RunnableInterface.RunnableInterface, org_allbinary_thread_PriorityRunnable.PriorityRunnable
{
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerDistanceUtil = org_allbinary_math_LayerDistanceUtil.LayerDistanceUtil;
    alias PriorityRunnable = org_allbinary_thread_PriorityRunnable.PriorityRunnable;
    alias RunnableInterface = org_allbinary_thread_RunnableInterface.RunnableInterface;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    private LayerDistanceUtil layerDistanceUtil;
    PathFindingLayerInterface pathFindingLayer;
    PathFindingLayerInterface targetPathFindingLayer;
    int priorityP;
    bool runningP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointPathRunnableBase()
{
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
    this.pathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.targetPathFindingLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
    this.priorityP = Integer.MAX_VALUE;
}

this()
{
    this.jfields_WaypointPathRunnableBase();
}
    

    bool isRunning()
    {
        return this.runningP;
    }
    

    void setRunning(bool isRunning)
    {
        this.runningP = isRunning;
    }
    

    void setThread(Thread thread)
    {
    }
    

    void setTargetLayer(PathFindingLayerInterface waypointLayer)
    {
        this.targetPathFindingLayer = waypointLayer;
        this.setPriority();
    }
    

    void setPriority()
    {
        AllBinaryLayer pathFindingLayer = jcast!(AllBinaryLayer)(this.pathFindingLayer);
        AllBinaryLayer targetLayer = jcast!(AllBinaryLayer)(this.targetPathFindingLayer);
        if (targetLayer !is null) {
            int distance = this.layerDistanceUtil.getDistance(targetLayer, pathFindingLayer);
            int distanceCategory = distance / 70;
            this.priorityP = distanceCategory;
        }
    }
    

    PathFindingLayerInterface getTargetLayer()
    {
        return this.targetPathFindingLayer;
    }
    

    void setUnitLayer(PathFindingLayerInterface unitLayer)
    {
        this.pathFindingLayer = unitLayer;
    }
    

    int getPriority()
    {
        return this.priorityP;
    }
    

    bool isDone()
    {
        return true;
    }
    

    void run()
    {
    }
    

    void reset()
    {
    }
}

