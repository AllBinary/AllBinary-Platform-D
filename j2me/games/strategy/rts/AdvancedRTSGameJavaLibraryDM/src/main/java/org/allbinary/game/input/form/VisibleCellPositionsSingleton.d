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
module org_allbinary_game_input_form_VisibleCellPositionsSingleton;

import jall;
static import javax_microedition_lcdui_game_SimpleTiledLayer;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_building_event_BuildingEventListenerInterface;
static import org_allbinary_game_layer_building_event_LocalPlayerBuildingEventHandler;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_graphics_CellPosition;
static import org_allbinary_layer_event_ScrollMapEvent;
static import org_allbinary_layer_event_ScrollMapEventHandler;
static import org_allbinary_layer_event_ScrollMapEventListenerInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;

class VisibleCellPositionsSingleton : JObjectBase, org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface, org_allbinary_layer_event_ScrollMapEventListenerInterface.ScrollMapEventListenerInterface
{
    alias SimpleTiledLayer = javax_microedition_lcdui_game_SimpleTiledLayer.SimpleTiledLayer;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias BuildingEventListenerInterface = org_allbinary_game_layer_building_event_BuildingEventListenerInterface.BuildingEventListenerInterface;
    alias LocalPlayerBuildingEventHandler = org_allbinary_game_layer_building_event_LocalPlayerBuildingEventHandler.LocalPlayerBuildingEventHandler;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias CellPosition = org_allbinary_graphics_CellPosition.CellPosition;
    alias ScrollMapEvent = org_allbinary_layer_event_ScrollMapEvent.ScrollMapEvent;
    alias ScrollMapEventHandler = org_allbinary_layer_event_ScrollMapEventHandler.ScrollMapEventHandler;
    alias ScrollMapEventListenerInterface = org_allbinary_layer_event_ScrollMapEventListenerInterface.ScrollMapEventListenerInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    private short[][] stationaryVisibleCellPositions;
    private short[][] visibleCellPositions;
    private short[][] currentlyVisibleCellPositions;
    SimpleTiledLayer ALL_VISIBLE_TILEDLAYER;
    private SimpleTiledLayer simpleTiledLayer;
    private SimpleTiledLayer paintSimpleTiledLayer;
    private int currentIndex;
    private static __gshared VisibleCellPositionsSingleton jcell_instance;
    private static ref VisibleCellPositionsSingleton instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new VisibleCellPositionsSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VisibleCellPositionsSingleton()
{
    this.stationaryVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
    this.visibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
    this.currentlyVisibleCellPositions = NullUtil.getInstance().NULL_SHORT_ARRAY_ARRAY;
    this.ALL_VISIBLE_TILEDLAYER = new SimpleTiledLayer(0, 0, 0, 0);
    this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
    this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
}
    

    static VisibleCellPositionsSingleton getInstance()
    {
        return VisibleCellPositionsSingleton.instance;
    }
    

    this()
    {
        this.jfields_VisibleCellPositionsSingleton();
        LocalPlayerBuildingEventHandler.getInstance().addListenerInterface(this);
        ScrollMapEventHandler.getInstance().addListenerInterface(this);
    }
    

    void init_(SimpleTiledLayer simpleTiledLayer)
    {
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        this.currentIndex = 0;
        int rows = simpleTiledLayer.getRows();
        int columns = simpleTiledLayer.getColumns();
        this.stationaryVisibleCellPositions = new short[][](rows, columns);
        this.visibleCellPositions = new short[][](rows, columns);
        this.currentlyVisibleCellPositions = new short[][](rows, columns);
        this.setSimpleTiledLayer(simpleTiledLayer);
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onBuildingEvent(RTSLayerEvent event)
    {
        this.paintSimpleTiledLayer = this.simpleTiledLayer;
    }
    

    void onMoveEvent(ScrollMapEvent scrollMapEvent)
    {
        this.move(scrollMapEvent.getDx(), scrollMapEvent.getDy());
    }
    

    void addStationaryCellPositions(BasicArrayList list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            CellPosition cellPosition = jcast!(CellPosition)(list.get(index));
            this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()]++;
        }
    }
    

    void removeStationaryCellPositions(BasicArrayList list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            CellPosition cellPosition = jcast!(CellPosition)(list.get(index));
            this.stationaryVisibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()]--;
        }
    }
    

    void update()
    {
        if (this.currentIndex == 0) {
            short[][] temp = this.currentlyVisibleCellPositions;
            this.currentlyVisibleCellPositions = this.visibleCellPositions;
            this.visibleCellPositions = temp;
            for (int index = cast(int) this.visibleCellPositions.length - 1; index >= 0; index--) {
                for (int index2 = cast(int) this.visibleCellPositions[0].length - 1; index2 >= 0; index2--) {
                    this.visibleCellPositions[index][index2] = this.stationaryVisibleCellPositions[index][index2];
                }
            }
        }
        this.currentIndex++;
        if (this.currentIndex > 10) {
            this.currentIndex = 0;
        }
    }
    

    bool shouldProcess()
    {
        if (this.currentIndex == 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void addCellPositions(BasicArrayList list)
    {
        for (int index = list.size() - 1; index >= 0; index--) {
            CellPosition cellPosition = jcast!(CellPosition)(list.get(index));
            this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()]++;
        }
    }
    

    bool isVisible(CellPosition cellPosition)
    {
        if (this.visibleCellPositions[cellPosition.getRow()][cellPosition.getColumn()] > 0) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void move(int dx, int dy)
    {
        this.getSimpleTiledLayer().moveDXY(dx, dy);
    }
    

    void paint(Graphics graphics)
    {
        this.paintSimpleTiledLayer.paint(graphics, this.currentlyVisibleCellPositions);
    }
    

    private void setSimpleTiledLayer(SimpleTiledLayer simpleTiledLayer)
    {
        this.simpleTiledLayer = simpleTiledLayer;
    }
    

    SimpleTiledLayer getSimpleTiledLayer()
    {
        return this.simpleTiledLayer;
    }
}

