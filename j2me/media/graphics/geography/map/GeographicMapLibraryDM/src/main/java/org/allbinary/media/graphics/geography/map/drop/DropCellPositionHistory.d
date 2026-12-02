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
module org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_graphics_CellPositionFactory;
static import org_allbinary_layer_AllBinaryLayer;

class DropCellPositionHistory : JObjectBase
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias CellPositionFactory = org_allbinary_graphics_CellPositionFactory.CellPositionFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    private CellPositionFactory cellPositionFactory;
    private BasicArrayList positionList;
    private BasicArrayList layerList;
    private static __gshared DropCellPositionHistory jcell_SINGLETON;
    private static ref DropCellPositionHistory SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new DropCellPositionHistory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DropCellPositionHistory()
{
    this.cellPositionFactory = CellPositionFactory.getInstance();
    this.positionList = new BasicArrayListD();
    this.layerList = new BasicArrayListD();
}

this()
{
    this.jfields_DropCellPositionHistory();
}
    

    static DropCellPositionHistory getInstance()
    {
        return DropCellPositionHistory.SINGLETON;
    }
    

    void add(CellPosition cellPosition, AllBinaryLayer layerInterface)
    {
        this.positionList.add(cellPosition);
        this.layerList.add(layerInterface);
    }
    

    void addAll(BasicArrayList list, AllBinaryLayer layerInterface)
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
    

    void removeAll(AllBinaryLayer layerInterface)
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
    

    CellPosition getCellPositionWithDrop(BasicArrayList list)
    {
        CellPosition cellPosition;
        for (int index = list.size() - 1; index >= 0; index--) {
            cellPosition = jcast!(CellPosition)(list.get(index));
            if (this.isCellPositionWithDrop(cellPosition)) {
                return cellPosition;
            }
        }
        return this.cellPositionFactory.NONE;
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

