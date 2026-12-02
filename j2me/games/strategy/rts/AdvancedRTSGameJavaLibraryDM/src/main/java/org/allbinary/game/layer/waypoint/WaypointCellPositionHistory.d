/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
module org_allbinary_game_layer_waypoint_WaypointCellPositionHistory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_layer_AllBinaryLayer;

class WaypointCellPositionHistory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    private BasicArrayList positionList;
    private BasicArrayList layerList;
    private static __gshared WaypointCellPositionHistory jcell_SINGLETON;
    private static ref WaypointCellPositionHistory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new WaypointCellPositionHistory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointCellPositionHistory()
{
    this.positionList = new BasicArrayListD();
    this.layerList = new BasicArrayListD();
}

this()
{
    this.jfields_WaypointCellPositionHistory();
}
    

    static WaypointCellPositionHistory getInstance()
    {
        return WaypointCellPositionHistory.SINGLETON;
    }
    

    void add(CellPosition cellPosition, AllBinaryLayer layerInterface)
    {
        this.positionList.add(cellPosition);
        this.layerList.add(layerInterface);
    }
    

    void addList(BasicArrayList list, AllBinaryLayer layerInterface)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            this.add(jcast!(CellPosition)(list.get(index)), layerInterface);
        }
    }
    

    void remove(CellPosition cellPosition)
    {
        int index = this.positionList.indexOf(cellPosition);
        if (index >= 0) {
            this.positionList.removeAt(index);
            this.layerList.removeAt(index);
        }
    }
    

    void removeLayer(AllBinaryLayer layerInterface)
    {
        int index = 0;
        while (index != -1) {
            index = this.layerList.indexOf(layerInterface);
            if (index >= 0) {
                this.positionList.removeAt(index);
                this.layerList.removeAt(index);
            }
        }
    }
    

    void clear()
    {
        this.positionList.clear();
        this.layerList.clear();
    }
    

    bool isCellPositionWithDrop(CellPosition cellPosition)
    {
        return this.positionList.contains(cellPosition);
    }
    

    bool anyCellPositionWithDrop(BasicArrayList list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            if (this.isCellPositionWithDrop(jcast!(CellPosition)(list.get(index)))) {
                return true;
            }
        }
        return false;
    }
    

    AllBinaryLayer getLayerInterface(CellPosition cellPosition)
    {
        int index = this.positionList.indexOf(cellPosition);
        if (index >= 0) {
            return jcast!(AllBinaryLayer)(this.layerList.get(index));
        } else {
            return AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
        return null;
    }
}

