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
module org_allbinary_game_input_form_WaypointRTSFormInput;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_input_RTSPlayerGameInput;
static import org_allbinary_game_layer_AdvancedRTSGameLayer;
static import org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface;
static import org_allbinary_game_layer_RTSGameStrings;
static import org_allbinary_game_layer_RTSLayer;
static import org_allbinary_game_layer_RTSLayerEvent;
static import org_allbinary_game_layer_RTSLayerUtil;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_capital_Capital;
static import org_allbinary_game_layer_waypoint_WaypointCellPositionHistory;
static import org_allbinary_game_layer_waypoint_WaypointLayer;
static import org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;
static import org_allbinary_game_layer_NullPathFindingLayer;
static import org_allbinary_game_layer_NullRTSLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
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
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_input_form_PrimaryWaypointHelper;

class WaypointRTSFormInput : org_allbinary_game_input_form_RTSFormInput.RTSFormInput
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias RTSPlayerGameInput = org_allbinary_game_input_RTSPlayerGameInput.RTSPlayerGameInput;
    alias AdvancedRTSGameLayer = org_allbinary_game_layer_AdvancedRTSGameLayer.AdvancedRTSGameLayer;
    alias AdvancedRTSPlayerLayerInterface = org_allbinary_game_layer_AdvancedRTSPlayerLayerInterface.AdvancedRTSPlayerLayerInterface;
    alias RTSGameStrings = org_allbinary_game_layer_RTSGameStrings.RTSGameStrings;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    alias RTSLayerEvent = org_allbinary_game_layer_RTSLayerEvent.RTSLayerEvent;
    alias RTSLayerUtil = org_allbinary_game_layer_RTSLayerUtil.RTSLayerUtil;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias Capital = org_allbinary_game_layer_capital_Capital.Capital;
    alias WaypointCellPositionHistory = org_allbinary_game_layer_waypoint_WaypointCellPositionHistory.WaypointCellPositionHistory;
    alias WaypointLayer = org_allbinary_game_layer_waypoint_WaypointLayer.WaypointLayer;
    alias WaypointEventHandlerFactory = org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory.WaypointEventHandlerFactory;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    alias NullPathFindingLayer = org_allbinary_game_layer_NullPathFindingLayer.NullPathFindingLayer;
    alias NullRTSLayer = org_allbinary_game_layer_NullRTSLayer.NullRTSLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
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
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias DropCellPositionHistory = org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory.DropCellPositionHistory;
    alias RaceTrackGeographicMapCellTypeFactory = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias PrimaryWaypointHelper = org_allbinary_game_input_form_PrimaryWaypointHelper.PrimaryWaypointHelper;
    private RTSLayerEvent WAYPOINT_EVENT;
    GameNotificationEvent dragToSpotGameNotificationEvent;
    GameNotificationEvent spotTakenGameNotificationEvent;
    GameNotificationEvent buildingCollisionGameNotificationEvent;
    GameNotificationEvent roadCollisionGameNotificationEvent;
    GameNotificationEvent newWaypointGameNotificationEvent;
    GameNotificationEvent noMoneyGameNotificationEvent;
    private bool isPrimaryWaypointCreator;
    private PathFindingLayerInterface stickyAssociatedRtsLayer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WaypointRTSFormInput()
{
    this.WAYPOINT_EVENT = new RTSLayerEvent(NullRTSLayer.NULL_RTS_LAYER);
    this.stickyAssociatedRtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
}
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processAtPoint") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processAtPoint").length > 0) alias processAtPoint = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processAtPoint;
    static if (__traits(hasMember, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processStickyGameSpecific") && __traits(getOverloads, org_allbinary_game_input_form_RTSFormInput.RTSFormInput, "processStickyGameSpecific").length > 0) alias processStickyGameSpecific = org_allbinary_game_input_form_RTSFormInput.RTSFormInput.processStickyGameSpecific;
    

    this(Group[] groupInterface, bool isPrimaryWaypointCreator)
    {
        super(groupInterface);
        this.jfields_WaypointRTSFormInput();
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.dragToSpotGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.spotTakenGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.buildingCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.roadCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.newWaypointGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(allBinaryGameLayerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
    }
    

    override void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
    {
        super.process(layerManager);
        if (this.isStickyItemSelected() || associatedRtsLayer is CollidableDestroyableDamageableLayer.getNullInstance()) {
            if (this.isStickyItemSelected() && associatedRtsLayer is CollidableDestroyableDamageableLayer.getNullInstance()) {
                GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(layerManager);
                BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                int x = point.getX() + allBinaryTiledLayer.getXP();
                int y = point.getY() + allBinaryTiledLayer.getYP();
                GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
                this.processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition);
            } else {
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.dragToSpotGameNotificationEvent);
                }
            }
        } else {
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.spotTakenGameNotificationEvent);
            }
        }
    }
    

    private void processCellPosition(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GeographicMapCellPosition geographicMapCellPosition)
    {
        int itemIndex = this.getSelectedStickyItemIndex();
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance()) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, this.getSelectedStickyItem(), geographicMapCellPosition);
        } else {
            GPoint cellPoint = geographicMapCellPosition.getPoint();
            RTSLayer rtsLayer = jcast!(RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]);
            rtsLayer.setPosition(cellPoint.getX(), cellPoint.getY(), rtsLayer.getZP());
            GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(rtsLayer.allBinaryGameLayerManagerP);
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            rtsLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        this.attemptBuild(rtsPlayerLayerInterface, layerManager, jcast!(RTSLayer)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]), itemIndex);
    }
    

    override void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int index)
    {
        this.logUtil.putF("Set Sticking Item: " ~ jstr(item), this, "processSticky");
        this.setSelectedStickyItem(item);
        this.setSelectedStickyItemIndex(index);
        this.setStickyItemSelected(true);
        this.stickyAssociatedRtsLayer = jcast!(RTSLayer)(associatedRtsLayer);
        this.getHashtable().put(Layer.ID, associatedRtsLayer);
    }
    

    bool attemptBuild(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int itemIndex)
    {
        this.logUtil.putF("Layer: " ~ jstr(layerInterface), this, "attemptBuild");
        if (layerInterface is null) {
            this.logUtil.put("Layer was null", this, "attemptBuild", new JException());
            return false;
        }
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (DropCellPositionHistory.getInstance().anyCellPositionWithDrop(list) || WaypointCellPositionHistory.getInstance().anyCellPositionWithDrop(list)) {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(layerManager);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = jcast!(RaceTrackGeographicMapCellTypeFactory)(geographicMapInterface.getGeographicMapCellTypeFactory());
        GeographicMapCellType geographicMapCellType;
        for (int index = list.size(); --index >= 0; ) {
            geographicMapCellType = geographicMapInterface.getCellTypeAt(jcast!(GeographicMapCellPosition)(list.get(index)));
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                    GameNotificationEventHandler.getInstance().fireEvent(this.roadCollisionGameNotificationEvent);
                }
                return false;
            }
        }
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
            capital.removeMoney(cost);
            WaypointCellPositionHistory.getInstance().addList(list, layerInterface);
            GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layerInterface.getXP(), layerInterface.getYP());
            WaypointLayer waypointLayer = jcast!(WaypointLayer)(layerInterface);
            this.addWayPoint(waypointLayer);
            RTSPlayerGameInput rtsPlayerGameInput = jcast!(RTSPlayerGameInput)(rtsPlayerLayerInterface.getPlayerGameInput());
            rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, geographicMapCellPosition);
            AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = jcast!(AdvancedRTSPlayerLayerInterface)(rtsPlayerLayerInterface);
            advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers().addWaypoint(layerInterface);
            layerManager.append(layerInterface);
            AdvancedRTSGameLayer waypointAvancedRTSGameLayer = jcast!(AdvancedRTSGameLayer)(waypointLayer);
            rtsPlayerLayerInterface.add(waypointAvancedRTSGameLayer.getWaypointBehavior().getWaypoint().getSound());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.newWaypointGameNotificationEvent);
            }
            return true;
        } else {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
        return false;
    }
    

    private void addWayPoint(WaypointLayer layerInterface)
    {
        AdvancedRTSGameLayer stickyAssociatedAdvandedRtsLayer = jcast!(AdvancedRTSGameLayer)(this.stickyAssociatedRtsLayer);
        BasicArrayList list = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior().getOwnedWaypointList();
        RTSLayerUtil.getInstance().destroyAndClear(list);
        list.add(layerInterface);
        if (this.isPrimaryWaypointCreator) {
            PrimaryWaypointHelper.getInstance().setWaypointLayer(layerInterface);
        }
        this.WAYPOINT_EVENT.setRtsLayer(layerInterface);
        WaypointEventHandlerFactory.getInstance(layerInterface.getGroupInterface()[0]).fireEvent(this.WAYPOINT_EVENT);
    }
}

