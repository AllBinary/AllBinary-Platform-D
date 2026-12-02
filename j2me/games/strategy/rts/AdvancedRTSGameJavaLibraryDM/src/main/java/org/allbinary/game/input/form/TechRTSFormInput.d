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
module org_allbinary_game_input_form_TechRTSFormInput;

import jall;
static import org_allbinary_game_layer_RTSGameStrings;
static import org_allbinary_game_layer_RTSInterface;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_TechnologyRTSInterfaceImageItem;
static import org_allbinary_game_layer_capital_Capital;
static import org_allbinary_game_rts_technology_event_TechEventHandler;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_media_audio_BuildingSound;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_media_audio_ErrorSound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_game_input_form_RTSFormInput;

class TechRTSFormInput : org_allbinary_game_input_form_RTSFormInput.RTSFormInput
{
    alias RTSGameStrings = org_allbinary_game_layer_RTSGameStrings.RTSGameStrings;
    alias RTSInterface = org_allbinary_game_layer_RTSInterface.RTSInterface;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias TechnologyRTSInterfaceImageItem = org_allbinary_game_layer_TechnologyRTSInterfaceImageItem.TechnologyRTSInterfaceImageItem;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    alias TechEventHandler = org_allbinary_game_rts_technology_event_TechEventHandler.TechEventHandler;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias BuildingSound = org_allbinary_media_audio_BuildingSound.BuildingSound;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    private AllBinaryEventObject EVENT;
    GameNotificationEvent noMoneyGameNotificationEvent;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TechRTSFormInput()
{
    this.EVENT = new AllBinaryEventObject(this);
}
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processGameSpecific") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processGameSpecific").length > 0) alias processGameSpecific = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processGameSpecific;
    

    this(Group[] groupInterface)
    {
        super(groupInterface);
        this.jfields_TechRTSFormInput();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int itemIndex)
    {
        super.process(layerManager);
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringMaker stringMaker = new StringMaker();
        TechnologyRTSInterfaceImageItem technologyRTSInterfaceImageItem = jcast!(TechnologyRTSInterfaceImageItem)(item);
        RTSInterface rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface();
        this.logUtil.putF(jstr(stringMaker.append("isUpgradeable: ").appendboolean(rtsInterface.isUpgradeable())), this, commonStrings.PROCESS);
        if (rtsInterface.isUpgradeable()) {
            int cost = rtsInterface.getUpgradeCost();
            Capital capital = rtsPlayerLayerInterface.getCapital();
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(jstr(stringMaker.appendint(cost).append("<=").appendint(capital.getTotalMoney())), this, commonStrings.PROCESS);
            if (cost <= capital.getTotalMoney()) {
                rtsPlayerLayerInterface.add(BuildingSound.getInstance());
                capital.removeMoney(cost);
                rtsInterface.upgrade();
                technologyRTSInterfaceImageItem.update();
                TechEventHandler.getInstance().fireEvent(this.EVENT);
            } else {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                }
            }
        }
    }
}

