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
module org_allbinary_game_input_form_RTSFormInput;

import jall;
static import org_allbinary_game_identification_GroupCommonFactory;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_item_LayerInterfaceFactoryImageItem;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_util_ABHashtable;

class RTSFormInput : JObjectBase
{
    alias GroupCommonFactory = org_allbinary_game_identification_GroupCommonFactory.GroupCommonFactory;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias LayerInterfaceFactoryImageItem = org_allbinary_game_layer_item_LayerInterfaceFactoryImageItem.LayerInterfaceFactoryImageItem;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    LogUtil logUtil;
    private GroupCommonFactory groupCommonFactory;
    private ABHashtable hashtable;
    CollidableDestroyableDamageableLayer[] newUnconstructedRTSLayerInterfaceArray;
    Group[] groupInterfaceArray;
    private GeographicMapCellPosition selectedGeographicCellPosition;
    private bool stickyItemSelected;
    private int selectedStickyItemIndex;
    private ABCustomItem selectedStickyItem;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSFormInput()
{
    this.logUtil = LogUtil.getInstance();
    this.groupCommonFactory = GroupCommonFactory.getInstance();
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.newUnconstructedRTSLayerInterfaceArray = new CollidableDestroyableDamageableLayer[](7);
    this.selectedGeographicCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    this.selectedStickyItem = ABCustomItem.getNullInstance();
}
    

    this(Group[] groupInterfaceArray)
    {
        this.jfields_RTSFormInput();
        int size = cast(int) this.newUnconstructedRTSLayerInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.groupInterfaceArray = groupInterfaceArray;
        this.hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN);
        if (groupInterfaceArray !is null) {
            this.hashtable.put(this.groupCommonFactory.ID, groupInterfaceArray);
        }
    }
    

    void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
    }
    

    void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
    {
        int index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return;
        }
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        ABCustomItem item = jcast!(ABCustomItem)(scrollSelectionForm.get(index));
        if (item is null) {
            return;
        }
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    void process(AllBinaryLayerManager layerManager)
    {
        this.setAllBinaryGameLayerManager(jcast!(AllBinaryGameLayerManager)(layerManager));
    }
    

    void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
    {
    }
    

    bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
    {
        int index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0) {
            return false;
        }
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        ABCustomItem item = jcast!(ABCustomItem)(scrollSelectionForm.get(index));
        if (item is null) {
            return false;
        }
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        return true;
    }
    

    void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
    {
    }
    

    ABCustomItem getItemAt(RTSPlayerLayerInterface rtsPlayerLayerInterface, GPoint point)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Point: ").append(StringUtil.getInstance().toString(point))), this, "getItemAt");
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedItem(point);
    }
    

    int getIndexAt(RTSPlayerLayerInterface rtsPlayerLayerInterface, GPoint point)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Point: ").append(StringUtil.getInstance().toString(point))), this, "getItemAt");
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedIndexForPoint(point);
    }
    

    CollidableDestroyableDamageableLayer getInstance(AllBinaryLayerManager layerManager, ABCustomItem aItem, GeographicMapCellPosition geographicMapCellPosition)
    {
        LayerInterfaceFactoryImageItem item = jcast!(LayerInterfaceFactoryImageItem)(aItem);
        LayerInterfaceFactoryInterface layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface();
        GPoint cellPoint = geographicMapCellPosition.getPoint();
        if (layerInterfaceFactoryInterface !is null) {
            this.hashtable.put(AllBinaryGameLayerManager.ID, layerManager);
            return jcast!(RTSLayer)(layerInterfaceFactoryInterface.getNextInstance(this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ()));
        }
        return CollidableDestroyableDamageableLayer.getNullInstance();
    }
    

    GeographicMapCellPosition getSelectedGeographicCellPosition()
    {
        return this.selectedGeographicCellPosition;
    }
    

    void setSelectedGeographicCellPosition(GeographicMapCellPosition selectedGeographicCellPosition)
    {
        this.logUtil.putF(jstr(new StringMaker().append("Selected GeographicMapCellPosition: ").append(jstr(selectedGeographicCellPosition))), this, "setSelectedGeographicCellPosition");
        this.selectedGeographicCellPosition = selectedGeographicCellPosition;
    }
    

    bool isStickyItemSelected()
    {
        return this.stickyItemSelected;
    }
    

    void setStickyItemSelected(bool stickyItemSelected)
    {
        this.stickyItemSelected = stickyItemSelected;
    }
    

    ABCustomItem getSelectedStickyItem()
    {
        return this.selectedStickyItem;
    }
    

    void setSelectedStickyItem(ABCustomItem selectedStickyItem)
    {
        this.selectedStickyItem = selectedStickyItem;
    }
    

    int getSelectedStickyItemIndex()
    {
        return this.selectedStickyItemIndex;
    }
    

    void setSelectedStickyItemIndex(int selectedStickyItemIndex)
    {
        this.selectedStickyItemIndex = selectedStickyItemIndex;
    }
    

    ABHashtable getHashtable()
    {
        return this.hashtable;
    }
}

