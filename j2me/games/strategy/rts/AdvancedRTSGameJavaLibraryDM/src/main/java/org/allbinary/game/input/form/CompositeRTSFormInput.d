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
module org_allbinary_game_input_form_CompositeRTSFormInput;

import jall;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_string_CommonLabels;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_input_form_WaypointRTSFormInput;
static import org_allbinary_game_input_form_UnitRTSFormInput;

class CompositeRTSFormInput : org_allbinary_game_input_form_RTSFormInput.RTSFormInput
{
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias CommonLabels = org_allbinary_string_CommonLabels.CommonLabels;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias WaypointRTSFormInput = org_allbinary_game_input_form_WaypointRTSFormInput.WaypointRTSFormInput;
    alias UnitRTSFormInput = org_allbinary_game_input_form_UnitRTSFormInput.UnitRTSFormInput;
    private RTSFormInput[] rtsFormInputArray;
    private int[] itemIndex;
    private bool isPrimaryWaypointCreator;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processAtPoint") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processAtPoint").length > 0) alias processAtPoint = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processAtPoint;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processGameSpecific") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processGameSpecific").length > 0) alias processGameSpecific = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processGameSpecific;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processSticky") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processSticky").length > 0) alias processSticky = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processSticky;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processStickyGameSpecific") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processStickyGameSpecific").length > 0) alias processStickyGameSpecific = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processStickyGameSpecific;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "getSelectedStickyItemIndex") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "getSelectedStickyItemIndex").length > 0) alias getSelectedStickyItemIndex = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.getSelectedStickyItemIndex;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "isStickyItemSelected") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "isStickyItemSelected").length > 0) alias isStickyItemSelected = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.isStickyItemSelected;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setStickyItemSelected") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setStickyItemSelected").length > 0) alias setStickyItemSelected = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.setStickyItemSelected;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "getSelectedStickyItem") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "getSelectedStickyItem").length > 0) alias getSelectedStickyItem = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.getSelectedStickyItem;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setSelectedStickyItem") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setSelectedStickyItem").length > 0) alias setSelectedStickyItem = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.setSelectedStickyItem;
    

    this(Group[] groupInterface, bool isPrimaryWaypointCreator, int[] itemIndex)
    {
        super(groupInterface);
        this.itemIndex = itemIndex;
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        this.rtsFormInputArray = new RTSFormInput[](2);
        this.rtsFormInputArray[0] = new WaypointRTSFormInput(this.groupInterfaceArray, isPrimaryWaypointCreator);
        this.rtsFormInputArray[1] = new UnitRTSFormInput(this.groupInterfaceArray);
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        int size = cast(int) this.rtsFormInputArray.length;
        for (int index = 0; index < size; index++) {
            this.rtsFormInputArray[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    }
    

    override void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
    {
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        int index = scrollSelectionForm.getSelectedIndexForPoint(point);
        if (this.isStickyItemSelected() && associatedRtsLayer is CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0]) {
                this.rtsFormInputArray[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        } else if (index > this.itemIndex[0]) {
            this.rtsFormInputArray[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
    }
    

    override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(CommonLabels.getInstance().INDEX_LABEL ~ jstr(index) ~ " > " ~ jstr(this.itemIndex[0]), this, commonStrings.PROCESS);
        if (this.isStickyItemSelected() && associatedRtsLayer is CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0]) {
                this.rtsFormInputArray[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        } else if (index > this.itemIndex[0]) {
            this.rtsFormInputArray[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
    }
    

    override bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
    {
        return this.rtsFormInputArray[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
    }
    

    override void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
    {
        this.rtsFormInputArray[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
    }
    

    override int getSelectedStickyItemIndex()
    {
        return this.rtsFormInputArray[0].getSelectedStickyItemIndex();
    }
    

    override bool isStickyItemSelected()
    {
        return this.rtsFormInputArray[0].isStickyItemSelected();
    }
    

    override void setStickyItemSelected(bool stickyItemSelected)
    {
        this.rtsFormInputArray[0].setStickyItemSelected(stickyItemSelected);
    }
    

    override ABCustomItem getSelectedStickyItem()
    {
        return this.rtsFormInputArray[0].getSelectedStickyItem();
    }
    

    override void setSelectedStickyItem(ABCustomItem selectedStickyItem)
    {
        this.rtsFormInputArray[0].setSelectedStickyItem(selectedStickyItem);
    }
}

