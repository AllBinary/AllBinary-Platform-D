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
module org_allbinary_game_layer_RTSLayer;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_input_form_RTSFormInput;
static import org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_NullIndexedAnimationFactory;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_caption_CaptionAnimationHelperBase;
static import org_allbinary_game_combat_destroy_DestroyedLayerProcessor;
static import org_allbinary_game_health_Health;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_game_input_GameInputInterface;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_GameInputProcessorUtil;
static import org_allbinary_game_input_GameKeyEventSourceInterface;
static import org_allbinary_game_input_InputFactory;
static import org_allbinary_game_input_form_NullRTSFormInputFactory;
static import org_allbinary_game_layer_waypoint_Waypoint2LogHelper;
static import org_allbinary_game_layer_waypoint_WaypointLogHelper;
static import org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper;
static import org_allbinary_game_tick_TickableInterface;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_view_TileLayerPositionIntoViewPosition;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_graphics_form_ScrollSelectionForm;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_view_event_ViewPositionEventHandler;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_LayerDistanceUtil;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellHistory;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_layer_RTSInterface;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layer_RTSLayer2LogHelper;
static import org_allbinary_game_layer_GeographicMapCellPositionAreaBase;
static import org_allbinary_game_layer_GeographicMapCellPositionArea;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_RTSPlayerLayerInterface;
static import org_allbinary_game_layer_RTSLayerUtil;
static import org_allbinary_game_layer_WaypointBehaviorBase;
static import org_allbinary_game_layer_SelectionHudPaintable;

class RTSLayer : org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, org_allbinary_game_tick_TickableInterface.TickableInterface, org_allbinary_game_input_GameInputInterface.GameInputInterface, org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface, org_allbinary_game_layer_RTSInterface.RTSInterface, org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias RTSFormInput = org_allbinary_game_input_form_RTSFormInput.RTSFormInput;
    alias MultiPlayerGameLayer = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias NullIndexedAnimationFactory = org_allbinary_animation_NullIndexedAnimationFactory.NullIndexedAnimationFactory;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias CaptionAnimationHelperBase = org_allbinary_animation_caption_CaptionAnimationHelperBase.CaptionAnimationHelperBase;
    alias DestroyedLayerProcessor = org_allbinary_game_combat_destroy_DestroyedLayerProcessor.DestroyedLayerProcessor;
    alias Health = org_allbinary_game_health_Health.Health;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias GameInputInterface = org_allbinary_game_input_GameInputInterface.GameInputInterface;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias GameInputProcessorUtil = org_allbinary_game_input_GameInputProcessorUtil.GameInputProcessorUtil;
    alias GameKeyEventSourceInterface = org_allbinary_game_input_GameKeyEventSourceInterface.GameKeyEventSourceInterface;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    alias NullRTSFormInputFactory = org_allbinary_game_input_form_NullRTSFormInputFactory.NullRTSFormInputFactory;
    alias Waypoint2LogHelper = org_allbinary_game_layer_waypoint_Waypoint2LogHelper.Waypoint2LogHelper;
    alias WaypointLogHelper = org_allbinary_game_layer_waypoint_WaypointLogHelper.WaypointLogHelper;
    alias WaypointRunnableLogHelper = org_allbinary_game_layer_waypoint_WaypointRunnableLogHelper.WaypointRunnableLogHelper;
    alias TickableInterface = org_allbinary_game_tick_TickableInterface.TickableInterface;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TileLayerPositionIntoViewPosition = org_allbinary_game_view_TileLayerPositionIntoViewPosition.TileLayerPositionIntoViewPosition;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias ScrollSelectionForm = org_allbinary_graphics_form_ScrollSelectionForm.ScrollSelectionForm;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias ViewPositionEventHandler = org_allbinary_view_event_ViewPositionEventHandler.ViewPositionEventHandler;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias LayerDistanceUtil = org_allbinary_math_LayerDistanceUtil.LayerDistanceUtil;
    alias GeographicMapCellHistory = org_allbinary_media_graphics_geography_map_GeographicMapCellHistory.GeographicMapCellHistory;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias RTSInterface = org_allbinary_game_layer_RTSInterface.RTSInterface;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias RTSLayer2LogHelper = org_allbinary_game_layer_RTSLayer2LogHelper.RTSLayer2LogHelper;
    alias GeographicMapCellPositionAreaBase = org_allbinary_game_layer_GeographicMapCellPositionAreaBase.GeographicMapCellPositionAreaBase;
    alias GeographicMapCellPositionArea = org_allbinary_game_layer_GeographicMapCellPositionArea.GeographicMapCellPositionArea;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias RTSPlayerLayerInterface = org_allbinary_game_layer_RTSPlayerLayerInterface.RTSPlayerLayerInterface;
    alias RTSLayerUtil = org_allbinary_game_layer_RTSLayerUtil.RTSLayerUtil;
    alias WaypointBehaviorBase = org_allbinary_game_layer_WaypointBehaviorBase.WaypointBehaviorBase;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    bool debug_ = true;
    bool showMoreCaptionStates;
    GameInputProcessor[] inputProcessorArray;
    RTSLayer2LogHelper rtsLayer2LogHelper;
    WaypointLogHelper waypointLogHelperP;
    Waypoint2LogHelper waypoint2LogHelperP;
    WaypointRunnableLogHelper waypointRunnableLogHelperP;
    private RTSFormInput rtsFormInput;
    private IndexedAnimation verticleBuildAnimationInterface;
    Animation rangeAnimation;
    Animation initRangeAnimation;
    Animation sensorRangeAnimation;
    Animation initSensorRangeAnimation;
    Animation baseAnimationInterface;
    private TimeDelayHelper buildFrameTimeHelper;
    private Animation buildAnimationInterface;
    private Animation animationInterface;
    IndexedAnimation initAnimationInterface;
    IndexedAnimation indexedButShouldBeRotationAnimationInterface;
    IndexedAnimation emptyAnimationInterface;
    IndexedAnimation destroyAnimationInterface;
    TimeDelayHelper fireTimeHelper;
    private string rootName;
    ABHashtable hashtable;
    private int BUILD_VALUE = 63;
    GeographicMapCellPositionAreaBase geographicMapCellPositionAreaBase;
    private Health healthInterface;
    private int level = 1;
    private int maxLevel = 1;
    private int hackVerticleBuild;
    int slightAngle = 0;
    int percentCompleteP;
    private bool destroyed = false;
    private bool selected = false;
    private RTSLayerUtil rtsLayerUtil;
    private LayerDistanceUtil layerDistanceUtil;
    enum int id = 0;
    enum int MAIN_INDEX = 0;
    enum int SECONDARY_INDEX = 1;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_RTSLayer()
{
    this.showMoreCaptionStates = this.debug_;
    this.inputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance();
    this.waypointLogHelperP = WaypointLogHelper.getInstance();
    this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance();
    this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance();
    this.buildFrameTimeHelper = new TimeDelayHelper(50);
    this.fireTimeHelper = new TimeDelayHelper(700);
    this.hashtable = StdUtil.getInstance().createHashtable();
    this.healthInterface = Health.NULL_HEALTH;
    this.hackVerticleBuild = this.BUILD_VALUE;
    this.rtsLayerUtil = RTSLayerUtil.getInstance();
    this.layerDistanceUtil = LayerDistanceUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setAllBinaryGameLayerManager") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "setAllBinaryGameLayerManager").length > 0) alias setAllBinaryGameLayerManager = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.setAllBinaryGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "processTick") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "processTick").length > 0) alias processTick = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.processTick;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "processInput") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "processInput").length > 0) alias processInput = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.processInput;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "paint").length > 0) alias paint = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.paint;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "damage").length > 0) alias damage = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.damage;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "isDestroyed").length > 0) alias isDestroyed = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.isDestroyed;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "implmentsTickableInterface") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "implmentsTickableInterface").length > 0) alias implmentsTickableInterface = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.implmentsTickableInterface;
    static if (__traits(hasMember, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "implmentsGameInputInterface") && __traits(getOverloads, org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer, "implmentsGameInputInterface").length > 0) alias implmentsGameInputInterface = org_allbinary_game_multiplayer_layer_MultiPlayerGameLayer.MultiPlayerGameLayer.implmentsGameInputInterface;
    

    static RTSLayer createSimulatedInstance(RemoteInfo remoteInfo)
    {
        AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return new RTSLayer(RemoteInfo.REMOTE_INFO, GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, new TileLayerPositionIntoViewPosition());
    }
    

    this(RemoteInfo remoteInfo, Group[] groupInterface, string rootName, string name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y, ViewPositionBase viewPosition)
    {
        super(remoteInfo, groupInterface, name, rectangle, viewPosition);
        this.jfields_RTSLayer();
        this.initInputProcessors();
        this.rootName = rootName;
        this.healthInterface = healthInterface;
        this.rtsFormInput = rtsFormInput;
        this.setPosition(x, y, this.z);
        this.verticleBuildAnimationInterface = jcast!(IndexedAnimation)(verticleBuildAnimationInterfaceFactoryInterface.getInstance(0));
        this.buildAnimationInterface = buildAnimationInterfaceFactoryInterface.getInstance(0);
        this.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance(0);
        this.emptyAnimationInterface = jcast!(IndexedAnimation)(emptyAnimationInterfaceFactoryInterface.getInstance(0));
        this.indexedButShouldBeRotationAnimationInterface = jcast!(IndexedAnimation)(animationInterfaceFactoryInterface.getInstance(0));
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface;
        this.destroyAnimationInterface = jcast!(IndexedAnimation)(proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation(this.indexedButShouldBeRotationAnimationInterface));
        Animation animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        this.rangeAnimation = animation;
        this.initRangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.initSensorRangeAnimation = animation;
        this.animationInterface = this.initAnimationInterface;
        this.geographicMapCellPositionAreaBase = new GeographicMapCellPositionArea(this);
    }
    

    override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        super.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = jcast!(GeographicMapCompositeInterface)(this.allBinaryGameLayerManagerP);
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        TileLayerPositionIntoViewPosition viewPosition2 = jcast!(TileLayerPositionIntoViewPosition)(this.getViewPosition());
        viewPosition2.setTiledLayer(tiledLayer);
        this.updateWaypointBehavior(geographicMapInterface);
    }
    

    void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
    {
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
    }
    

    void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
    {
        ViewPositionEventHandler.getInstance().addListener(jcast!(AllBinaryLayer)(this));
        this.animationInterface = this.buildAnimationInterface;
        this.hackVerticleBuild = 0;
    }
    

    void select()
    {
        this.rangeAnimation = this.initRangeAnimation;
        this.sensorRangeAnimation = this.initSensorRangeAnimation;
        this.setSelected(true);
    }
    

    void deselect()
    {
        Animation animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        this.rangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.setSelected(false);
    }
    

    void setSelected(bool selected)
    {
        this.selected = selected;
    }
    

    bool isSelected()
    {
        return this.selected;
    }
    

    int getPercentComplete()
    {
        return this.percentCompleteP;
    }
    

    ScrollSelectionForm getScrollSelectionForm()
    {
        return ScrollSelectionForm.getNullScrollSelectionForm();
    }
    

    void initInputProcessors()
    {
        GameInputProcessorUtil.init_(this.inputProcessorArray);
    }
    

    void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface;
    }
    

    override void processTick(AllBinaryLayerManager allBinaryLayerManager)
    {
        try {
            if (this.isCompleted()) {
                this.processBuiltTick(allBinaryLayerManager);
            } else {
                this.build();
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
        }
    }
    

    override void processInput(AllBinaryLayerManager layerManager)
    {
    }
    

    void reload()
    {
    }
    

    void onMovement(TrackingEvent trackingEvent)
    {
    }
    

    void onMovementFound(TrackingEvent trackingEvent)
    {
    }
    

    override void paint(Graphics graphics)
    {
        super.paintFirst(graphics);
        ViewPositionBase viewPosition = this.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        this.getAnimationInterface().paintXY(graphics, viewX, viewY);
    }
    

    override void damage(int damage, int damageType)
    {
    }
    

    int getSourceId()
    {
        return RTSLayer.id;
    }
    

    void downgrade()
    {
        this.rtsLayerUtil.downgrade(this);
    }
    

    void upgrade()
    {
        this.rtsLayerUtil.upgrade(this);
    }
    

    bool isCompleted()
    {
        if (this.hackVerticleBuild < this.BUILD_VALUE) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    private void build()
    {
        if (this.buildFrameTimeHelper.isTimeTNT()) {
            this.animationInterface = this.buildAnimationInterface;
            this.verticleBuildAnimationInterface.nextFrame();
            this.hackVerticleBuild++;
        }
        this.percentCompleteP = 100 * this.hackVerticleBuild / this.BUILD_VALUE;
        this.getHudPaintable().updateInfo();
    }
    

    bool isSelfUpgradeable()
    {
        return true;
    }
    

    int getCost()
    {
        return this.rtsLayerUtil.getCost(this);
    }
    

    int getDowngradeCost()
    {
        return this.rtsLayerUtil.getDowngradeCost(this);
    }
    

    int getUpgradeCost()
    {
        return this.rtsLayerUtil.getUpgradeCost(this);
    }
    

    bool isUpgradeable()
    {
        if (this.getLevel() < this.getMaxLevel()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    bool isDowngradeable()
    {
        if (this.getLevel() > 1) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    int getLevel()
    {
        return this.level;
    }
    

    void setLevel(int level)
    {
        this.level = level;
    }
    

    Animation getVerticleBuildAnimationInterface()
    {
        return this.verticleBuildAnimationInterface;
    }
    

    Animation getAnimationInterface()
    {
        return this.animationInterface;
    }
    

    void setAnimationInterface(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    void setTarget(PathFindingLayerInterface targetGameLayer)
    {
        int anotherTargetDistance = this.layerDistanceUtil.getDistance(jcast!(AllBinaryLayer)(this), jcast!(AllBinaryLayer)(targetGameLayer));
        WaypointBehaviorBase waypointBehaviorBase = this.getWaypointBehavior();
        waypointBehaviorBase.setTargetWithDistance(jcast!(PathFindingLayerInterface)(targetGameLayer), anotherTargetDistance);
    }
    

    SelectionHudPaintable createHudPaintable()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    SelectionHudPaintable getHudPaintable()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int getMaxLevel()
    {
        return this.maxLevel;
    }
    

    void setMaxLevel(int maxLevel)
    {
        this.maxLevel = maxLevel;
    }
    

    Health getHealthInterface()
    {
        return this.healthInterface;
    }
    

    void setHealthInterface(Health healthInterface)
    {
        this.healthInterface = healthInterface;
    }
    

    RTSFormInput getRTSFormInput()
    {
        return this.rtsFormInput;
    }
    

    override bool isDestroyed()
    {
        return this.destroyed;
    }
    

    void setDestroyed(bool destroyed)
    {
        this.destroyed = destroyed;
        if (this.isDestroyed()) {
            DestroyedLayerProcessor.getInstance().add(this);
            ViewPositionEventHandler.getInstance().removeListener(this);
        }
    }
    

    BasicArrayList getEndGeographicMapCellPositionList()
    {
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
    }
    

    GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea()
    {
        return this.geographicMapCellPositionAreaBase;
    }
    

    bool shouldHandleStartSameAsEnd()
    {
        return true;
    }
    

    void handleCost(PathFindingLayerInterface ownerLayer)
    {
    }
    

    WaypointBehaviorBase getWaypointBehavior()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    PathFindingLayerInterface getParentLayer()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    RTSLayer2LogHelper getRTSLayer2LogHelper()
    {
        return this.rtsLayer2LogHelper;
    }
    

    WaypointLogHelper getWaypointLogHelper()
    {
        return this.waypointLogHelperP;
    }
    

    Waypoint2LogHelper getWaypoint2LogHelper()
    {
        return this.waypoint2LogHelperP;
    }
    

    WaypointRunnableLogHelper getWaypointRunnableLogHelper()
    {
        return this.waypointRunnableLogHelperP;
    }
    

    bool shouldAddWaypointFromBuilding()
    {
        return false;
    }
    

    CaptionAnimationHelperBase getCaptionAnimationHelper()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool isShowMoreCaptionStates()
    {
        return this.showMoreCaptionStates;
    }
    

    void init_(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
    {
    }
    

    GeographicMapCellPosition getCurrentGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    GeographicMapCellPosition getTopLeftGeographicMapCellPosition()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
    {
    }
    

    void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
    {
    }
    

    void setLoad(int resource)
    {
    }
    

    BasicArrayList getSurroundingGeographicMapCellPositionList()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void trackTo(string reason)
    {
    }
    

    void trackToDXY(int dx, int dy)
    {
    }
    

    bool isWaypointListEmptyOrOnlyTargets()
    {
        return false;
    }
    

    TrackingEvent getTrackingEvent()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
    {
        return false;
    }
    

    void allStop()
    {
    }
    

    static int getMinStaticType()
    {
        return 1;
    }
    

    static int getMaxStaticType()
    {
        return 4;
    }
    

    static bool isRTSLayer(AllBinaryLayer layerInterface)
    {
        if (layerInterface.getType() >= RTSLayer.getMinStaticType() && layerInterface.getType() <= RTSLayer.getMaxStaticType()) {
            return true;
        }
        return false;
    }
    

    override bool implmentsTickableInterface()
    {
        return true;
    }
    

    override bool implmentsGameInputInterface()
    {
        return true;
    }
    

    string getRootName()
    {
        return this.rootName;
    }
    

    RotationAnimation getRotationAnimationInterface()
    {
        return jcast!(RotationAnimation)(this.indexedButShouldBeRotationAnimationInterface);
    }
    

    void setFrame(int index)
    {
        this.getRotationAnimationInterface().setFrame(index);
    }
    

    void setRotationAnimationInterface(RotationAnimation rotationAnimationInterface)
    {
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface;
    }
}

