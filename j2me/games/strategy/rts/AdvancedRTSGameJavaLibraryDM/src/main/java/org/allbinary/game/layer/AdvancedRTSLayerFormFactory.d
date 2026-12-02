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
module org_allbinary_game_layer_AdvancedRTSLayerFormFactory;

import jall;
static import org_allbinary_game_input_RTSLayerFormFactory;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_graphics_form_item_ItemArraySingletonFactoryInterface;
static import org_allbinary_game_layer_RTSScrollSelectionFormFactory;
static import org_allbinary_game_layer_RTSLayer;

class AdvancedRTSLayerFormFactory : org_allbinary_game_input_RTSLayerFormFactory.RTSLayerFormFactory
{
    alias RTSLayerFormFactory = org_allbinary_game_input_RTSLayerFormFactory.RTSLayerFormFactory;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias ItemArraySingletonFactoryInterface = org_allbinary_graphics_form_item_ItemArraySingletonFactoryInterface.ItemArraySingletonFactoryInterface;
    alias RTSScrollSelectionFormFactory = org_allbinary_game_layer_RTSScrollSelectionFormFactory.RTSScrollSelectionFormFactory;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    LogUtil logUtil;
    private ScrollSelectionForm scrollSelectionForm;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AdvancedRTSLayerFormFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_input_RTSLayerFormFactory.RTSLayerFormFactory, "getInstance") && __traits(getOverloads, org_allbinary_game_input_RTSLayerFormFactory.RTSLayerFormFactory, "getInstance").length > 0) alias getInstance = org_allbinary_game_input_RTSLayerFormFactory.RTSLayerFormFactory.getInstance;
    

    this(string label, ItemArraySingletonFactoryInterface itemArrayFactoryInterface)
    {
        this.jfields_AdvancedRTSLayerFormFactory();
        ScrollSelectionForm scrollSelectionForm = ScrollSelectionForm.getNullScrollSelectionForm();
        try {
            ABCustomItem[] items = itemArrayFactoryInterface.getItems();
            scrollSelectionForm = RTSScrollSelectionFormFactory.getInstance(label, items);
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        this.scrollSelectionForm = scrollSelectionForm;
    }
    

    override ScrollSelectionForm getInstance(RTSLayer rtsLayer)
    {
        return this.scrollSelectionForm;
    }
}

