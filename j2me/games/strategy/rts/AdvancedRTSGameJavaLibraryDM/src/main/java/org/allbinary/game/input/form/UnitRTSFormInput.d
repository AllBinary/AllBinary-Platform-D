/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
module org_allbinary_game_input_form_UnitRTSFormInput;

import jall;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface;
static import org_allbinary_game_layer_RTSGameStrings;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_capital_Capital;
static import org_allbinary_game_layer_unit_UnitLayer;
static import org_allbinary_game_layer_waypoint_WorkWaypoint;
static import org_allbinary_media_audio_BuildingSound;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;
static import org_allbinary_game_layer_hud_event_GameNotificationEvent;
static import org_allbinary_game_layer_hud_event_GameNotificationEventHandler;
static import org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_Layer;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_ErrorSound;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_input_form_AssignWaypointsUtil;
static import org_allbinary_game_input_form_PlayersSingletonFactory;

class UnitRTSFormInput : org_allbinary_game_input_form_RTSFormInput.RTSFormInput
{
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AdvancedPlayerOwnedRTSLayers = org_allbinary_game_layer_AdvancedPlayerOwnedRTSLayers.AdvancedPlayerOwnedRTSLayers;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias AdvancedRTSPlayerLayerInterface = org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface.AdvancedRTSPlayerLayerInterface;
    alias RTSGameStrings = org_allbinary_game_layer_RTSGameStrings.RTSGameStrings;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    alias UnitLayer = org_allbinary_game_layer_unit_UnitLayer.UnitLayer;
    alias WorkWaypoint = org_allbinary_game_layer_waypoint_WorkWaypoint.WorkWaypoint;
    alias BuildingSound = org_allbinary_media_audio_BuildingSound.BuildingSound;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    alias GameNotificationEvent = org_allbinary_game_layer_hud_event_GameNotificationEvent.GameNotificationEvent;
    alias GameNotificationEventHandler = org_allbinary_game_layer_hud_event_GameNotificationEventHandler.GameNotificationEventHandler;
    alias CollidableDestroyableDamageableLayer = org_allbinary_game_layer_special_CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias Layer = org_allbinary_layer_Layer.Layer;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias AssignWaypointsUtil = org_allbinary_game_input_form_AssignWaypointsUtil.AssignWaypointsUtil;
    alias PlayersSingletonFactory = org_allbinary_game_input_form_PlayersSingletonFactory.PlayersSingletonFactory;
    GameNotificationEvent noMoneyGameNotificationEvent;
    GameNotificationEvent newUnitGameNotificationEvent;
    private static __gshared Integer jcell_DECAL_ID;
    static ref Integer DECAL_ID() { jclinit(); return jcell_DECAL_ID; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_DECAL_ID = SmallIntegerSingletonFactory.getInstance().getAt(23);
}
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processGameSpecific") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processGameSpecific").length > 0) alias processGameSpecific = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processGameSpecific;
    

    this(Group[] groupInterface)
    {
        super(groupInterface);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.newUnitGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.getHashtable().put(WorkWaypoint.ID, smallIntegerSingletonFactory.getAt(50));
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int itemIndex)
    {
        super.process(layerManager);
        RTSLayer associatedRtsLayer2 = jcast!(RTSLayer)(associatedRtsLayer);
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase;
        GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition();
        this.getHashtable().put(Layer.ID, associatedRtsLayer);
        this.getHashtable().put(UnitRTSFormInput.DECAL_ID, (jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface)).getDecalBasicColor());
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition);
        } else {
            GPoint selectedCellPoint = geographicMapCellPosition.getPoint();
            RTSLayer positionedLayer = jcast!(RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP());
            GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(positionedLayer.allBinaryGameLayerManagerP);
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        GPoint cellPoint = geographicMapCellPosition.getMidPoint();
        RTSLayer rtsLayer = jcast!(RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
        rtsLayer.setPosition(cellPoint.getX() - rtsLayer.getHalfWidth(), cellPoint.getY() - rtsLayer.getHalfHeight(), rtsLayer.getZP());
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, jcast!(RTSLayer)(rtsLayer), itemIndex);
    }
    

    private void attemptBuild(RTSLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex)
    {
        int cost = layerInterface.getCost();
        Capital capital = rtsPlayerLayerInterface.getCapital();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Trying to Build: ");
        stringBuffer.append(layerInterface.getName());
        stringBuffer.append(" for: $");
        stringBuffer.appendint(cost);
        stringBuffer.append(" with ");
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(jstr(stringBuffer), this, "attemptBuild");
        if (cost <= capital.getTotalMoney()) {
            layerInterface.construct(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance();
            rtsPlayerLayerInterface.add(BuildingSound.getInstance());
            capital.removeMoney(cost);
            AssignWaypointsUtil.getInstance().set(jcast!(UnitLayer)(layerInterface), jcast!(AdvancedRTSGameLayer)(associatedRtsLayer));
            layerManager.appendAt(layerInterface, PlayersSingletonFactory.total);
            AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface);
            AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface);
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.newUnitGameNotificationEvent);
            }
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
        }
    }
}

