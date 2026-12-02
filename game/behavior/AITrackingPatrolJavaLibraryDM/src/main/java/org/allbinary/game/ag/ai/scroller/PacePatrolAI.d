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
module org_allbinary_game_ag_ai_scroller_PacePatrolAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionCompositeInterface;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_game_tracking_TrackingEventListenerInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_layer_LayerInterface;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_ag_ai_scroller_BasePatrolAI;

class PacePatrolAI : org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionCompositeInterface = org_allbinary_direction_DirectionCompositeInterface.DirectionCompositeInterface;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias TrackingEventListenerInterface = org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias LayerInterface = org_allbinary_layer_LayerInterface.LayerInterface;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BasePatrolAI = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI;
    private BasicArrayList trackingList;
    private int firingDistance;
    bool isFollowLimitedByTerrain = false;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "processAI") && __traits(getOverloads, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "processAI").length > 0) alias processAI = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI.processAI;
    static if (__traits(hasMember, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "disable") && __traits(getOverloads, org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI, "disable").length > 0) alias disable = org_allbinary_game_ag_ai_scroller_BasePatrolAI.BasePatrolAI.disable;
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(hashtable, ownerLayerInterface, gameInput);
        TrackingEventHandler.getInstance().addListenerInterface(this);
        this.trackingList = new BasicArrayListD();
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        this.update();
        Direction direction = this.setFiringDirectionForTargetIfInRange();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (direction is directionFactory.LEFT) {
            if (this.lastKeyDirection != keyDirection || !this.isFollowLimitedByTerrain) {
                super.processKeyAI(Canvas.LEFT);
            }
            keyDirection = Canvas.LEFT;
            this.lastKeyDirection = keyDirection;
            xTotalDistance = 0;
            super.processKeyAI(Canvas.KEY_NUM1);
        } else if (direction is directionFactory.RIGHT) {
            if (this.lastKeyDirection != keyDirection || !this.isFollowLimitedByTerrain) {
                super.processKeyAI(Canvas.RIGHT);
            }
            keyDirection = Canvas.RIGHT;
            this.lastKeyDirection = keyDirection;
            xTotalDistance = 0;
            super.processKeyAI(Canvas.KEY_NUM1);
        } else {
            super.processKeyAI(this.keyDirection);
        }
    }
    

    private Direction setFiringDirectionForTargetIfInRange()
    {
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        Direction direction = directionFactory.NOT_BORDERED_WITH;
        TrackingEvent lastTrackingEvent;
        LayerInterface lastTrackingLayerInterface;
        DirectionCompositeInterface directionCompositeInterface;
        int size = this.trackingList.size();
        for (int index = 0; index < size; index++) {
            lastTrackingEvent = jcast!(TrackingEvent)(this.trackingList.get(0));
            lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface();
            int x = lastTrackingLayerInterface.getXP();
            int y = lastTrackingLayerInterface.getYP();
            int yDistance = ownerLayerInterface.getYP() - y - ownerLayerInterface.getHeight();
            int xDistance = ownerLayerInterface.getXP() - x - ownerLayerInterface.getWidth();
            int absXDistance = Math.abs(xDistance);
            int absYDistance = Math.abs(yDistance);
            if (absYDistance <= 100) {
                if (absXDistance < getFiringDistance() / 2) {
                    directionCompositeInterface = jcast!(DirectionCompositeInterface)(this.getOwnerLayerInterface());
                    if (xDistance < 0 && directionCompositeInterface.getDirection() is directionFactory.RIGHT) {
                        direction = directionFactory.RIGHT;
                    } else if (xDistance > 0 && directionCompositeInterface.getDirection() is directionFactory.LEFT) {
                        direction = directionFactory.LEFT;
                    }
                }
            }
        }
        return direction;
    }
    

    override void disable()
    {
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onMovement(TrackingEvent trackingEvent)
    {
        this.trackingList.clear();
        this.trackingList.add(trackingEvent);
    }
    

    int getFiringDistance()
    {
        return this.firingDistance;
    }
    

    void setFiringDistance(int firingDistance)
    {
        this.firingDistance = firingDistance;
    }
}

