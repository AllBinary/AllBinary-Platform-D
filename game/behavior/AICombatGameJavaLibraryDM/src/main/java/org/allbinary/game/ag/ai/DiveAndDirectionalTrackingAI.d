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
module org_allbinary_game_ag_ai_DiveAndDirectionalTrackingAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_ai_ArtificialIntelligenceInterface;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionFactory;
static import org_allbinary_direction_DirectionalCompositeInterface;
static import org_allbinary_direction_DirectionalInterface;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_combat_destroy_event_DestroyedEvent;
static import org_allbinary_game_combat_destroy_event_DestroyedEventHandler;
static import org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_game_tracking_TrackingEvent;
static import org_allbinary_game_tracking_TrackingEventHandler;
static import org_allbinary_game_tracking_TrackingEventListenerInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_event_AllBinaryEventObject;
static import org_allbinary_logic_util_event_EventStrings;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class DiveAndDirectionalTrackingAI : org_allbinary_game_ai_BasicAI.BasicAI, org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface, org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface.DestroyedEventListenerInterface
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias ArtificialIntelligenceInterface = org_allbinary_ai_ArtificialIntelligenceInterface.ArtificialIntelligenceInterface;
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionFactory = org_allbinary_direction_DirectionFactory.DirectionFactory;
    alias DirectionalCompositeInterface = org_allbinary_direction_DirectionalCompositeInterface.DirectionalCompositeInterface;
    alias DirectionalInterface = org_allbinary_direction_DirectionalInterface.DirectionalInterface;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias DestroyedEvent = org_allbinary_game_combat_destroy_event_DestroyedEvent.DestroyedEvent;
    alias DestroyedEventHandler = org_allbinary_game_combat_destroy_event_DestroyedEventHandler.DestroyedEventHandler;
    alias DestroyedEventListenerInterface = org_allbinary_game_combat_destroy_event_DestroyedEventListenerInterface.DestroyedEventListenerInterface;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias TrackingEvent = org_allbinary_game_tracking_TrackingEvent.TrackingEvent;
    alias TrackingEventHandler = org_allbinary_game_tracking_TrackingEventHandler.TrackingEventHandler;
    alias TrackingEventListenerInterface = org_allbinary_game_tracking_TrackingEventListenerInterface.TrackingEventListenerInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryEventObject = org_allbinary_logic_util_event_AllBinaryEventObject.AllBinaryEventObject;
    alias EventStrings = org_allbinary_logic_util_event_EventStrings.EventStrings;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    private MathUtil mathUtil;
    private DirectionFactory directionFactory;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private TimeDelayHelper timeDelayHelper;
    private BasicArrayList list;
    private DirectionalInterface directionalInterface;
    private BasicVelocityProperties velocityInterface;
    private int[] directionToKeyMap;
    private bool initialDropped;
    private bool diveP;
    private Direction directionOfTarget;
    private int MIN_DISTANCE = 40;
    private AllBinaryLayer lastTrackingLayerInterface;
    private ArtificialIntelligenceInterface artificialIntelligenceInterface;
    private Visitor aiVistor;
    private Direction lastDirection;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DiveAndDirectionalTrackingAI()
{
    this.mathUtil = MathUtil.getInstance();
    this.directionFactory = DirectionFactory.getInstance();
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.timeDelayHelper = new TimeDelayHelper(500);
    this.list = new BasicArrayListD();
    this.directionToKeyMap = jtyped(cast(int[])[Canvas.LEFT, Canvas.DOWN, Canvas.UP, Canvas.RIGHT]);
    this.directionOfTarget = Direction.getInstance(0);
    this.lastTrackingLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
    this.lastDirection = DirectionFactory.getInstance().NO_DIRECTION;
}
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "processAI") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "processAI").length > 0) alias processAI = org_allbinary_game_ai_BasicAI.BasicAI.processAI;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "setLastKey") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "setLastKey").length > 0) alias setLastKey = org_allbinary_game_ai_BasicAI.BasicAI.setLastKey;
    static if (__traits(hasMember, org_allbinary_game_ai_BasicAI.BasicAI, "toString") && __traits(getOverloads, org_allbinary_game_ai_BasicAI.BasicAI, "toString").length > 0) alias toString = org_allbinary_game_ai_BasicAI.BasicAI.toString;
    

    this(AllBinaryLayer ownerLayerInterface, ArtificialIntelligenceInterface artificialIntelligenceInterface, GameInput gameInput, Visitor visitor)
    {
        super(ownerLayerInterface, gameInput);
        this.jfields_DiveAndDirectionalTrackingAI();
        this.aiVistor = visitor;
        this.artificialIntelligenceInterface = artificialIntelligenceInterface;
        DirectionalCompositeInterface directionalCompositeInterface = jcast!(DirectionalCompositeInterface)(this.getOwnerLayerInterface());
        this.directionalInterface = directionalCompositeInterface.getDirectionalInterface();
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = jcast!(VelocityInterfaceCompositeInterface)(this.getOwnerLayerInterface());
        this.velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties();
        DestroyedEventHandler.getInstance().addListenerInterface(this);
        this.init_();
    }
    

    override void processAI(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.isBeyondTarget()) {
            this.init_();
            this.velocityInterface.zero();
        }
        if (!this.diveP) {
            this.target(allBinaryLayerManager);
        } else {
            this.dive();
            this.attack();
        }
        this.list.clear();
    }
    

    private void init_()
    {
        this.diveP = false;
        this.directionOfTarget = DirectionFactory.getInstance().NOT_BORDERED_WITH;
        TrackingEventHandler.getInstance().addListenerInterface(this);
    }
    

    private void target(AllBinaryLayerManager allBinaryLayerManager)
    {
        if (this.list.size() == 0) {
            return;
        }
        TrackingEvent lastTrackingEvent = jcast!(TrackingEvent)(this.list.removeAt(0));
        this.lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface();
        AllBinaryLayer layerInterface = this.lastTrackingLayerInterface;
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        Group[] groupArray = layerInterface.getGroupInterface();
        Group[] ownerGroupArray = ownerLayerInterface.getGroupInterface();
        if (groupArray is ownerGroupArray) {
            return;
        }
        int x = this.lastTrackingLayerInterface.getXP();
        int y = this.lastTrackingLayerInterface.getYP();
        int yDistance = ownerLayerInterface.getYP() - y - ownerLayerInterface.getHeight();
        int xDistance = ownerLayerInterface.getXP() - x - ownerLayerInterface.getWidth();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (this.mathUtil.abs(yDistance) > this.mathUtil.abs(xDistance)) {
            if (yDistance > this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.UP;
            } else if (yDistance < -this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.DOWN;
            }
        } else {
            if (xDistance > this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.LEFT;
            } else if (xDistance < -this.MIN_DISTANCE) {
                this.directionOfTarget = directionFactory.RIGHT;
            }
        }
        if (!this.initialDropped && this.directionOfTarget !is directionFactory.NOT_BORDERED_WITH) {
            this.drop();
        }
        if (this.initialDropped) {
            if (this.directionOfTarget is directionFactory.UP || this.directionOfTarget is directionFactory.DOWN) {
                this.verticalTargeting(x);
            } else if (this.directionOfTarget is directionFactory.LEFT || this.directionOfTarget is directionFactory.RIGHT) {
                this.horizontalTargeting(y);
            } else {
                this.artificialIntelligenceInterface.processAI(allBinaryLayerManager);
            }
        }
    }
    

    private void verticalTargeting(int x)
    {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getXP() < x) {
            this.moveRight();
        }
        if (ownerLayerInterface.getXP() > x) {
            this.moveLeft();
        }
        if (ownerLayerInterface.getXP() > x - 3 && ownerLayerInterface.getXP() < x + 3) {
            this.setDive();
        }
    }
    

    private void horizontalTargeting(int y)
    {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getYP() < y) {
            this.moveDown();
        }
        if (ownerLayerInterface.getYP() > y) {
            this.moveUp();
        }
        if (ownerLayerInterface.getYP() > y - 3 && ownerLayerInterface.getYP() < y + 3) {
            this.setDive();
        }
    }
    

    private void setDive()
    {
        this.diveP = true;
        this.velocityInterface.zero();
        TrackingEventHandler.getInstance().removeListener(this);
    }
    

    private void moveRight()
    {
        this.setLastDirection(this.directionFactory.RIGHT);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
    }
    

    private void moveLeft()
    {
        this.setLastDirection(this.directionFactory.LEFT);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
    }
    

    private void moveDown()
    {
        this.setLastDirection(this.directionFactory.DOWN);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
    }
    

    private void moveUp()
    {
        this.setLastDirection(this.directionFactory.UP);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
    }
    

    private void dive()
    {
        this.directionalInterface.setFrameByDirection(this.directionOfTarget);
        this.aiVistor.visit(this);
    }
    

    private void attack()
    {
        super.processKeyAI(Canvas.KEY_NUM1);
    }
    

    private void drop()
    {
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            this.initialDropped = true;
            this.aiVistor.visit(this);
        }
    }
    

    private bool isBeyondTarget()
    {
        if (this.directionOfTarget is this.directionFactory.DOWN) {
            if (this.getOwnerLayerInterface().getYP() > this.lastTrackingLayerInterface.getYP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else if (this.directionOfTarget is this.directionFactory.UP) {
            if (this.getOwnerLayerInterface().getYP() < this.lastTrackingLayerInterface.getYP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else if (this.directionOfTarget is this.directionFactory.RIGHT) {
            if (this.getOwnerLayerInterface().getXP() > this.lastTrackingLayerInterface.getXP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else if (this.directionOfTarget is this.directionFactory.LEFT) {
            if (this.getOwnerLayerInterface().getXP() < this.lastTrackingLayerInterface.getXP() + this.MIN_DISTANCE) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }
        return false;
    }
    

    void onEvent(AllBinaryEventObject eventObject)
    {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }
    

    void onMovement(TrackingEvent trackingEvent)
    {
        this.list.add(trackingEvent);
    }
    

    void onDestroyed(DestroyedEvent destroyedEvent)
    {
        if (this.getOwnerLayerInterface() is destroyedEvent.getLayerInterface()) {
            TrackingEventHandler.getInstance().removeListener(this);
            DestroyedEventHandler.getInstance().removeListener(this);
        }
    }
    

    void setLastDirection(Direction lastDirection)
    {
        this.lastDirection = lastDirection;
        int value = this.getLastDirection().getValue();
        if (value < 4) {
            super.setLastKey(this.directionToKeyMap[value]);
        }
    }
    

    override void setLastKey(int lastKey)
    {
        super.setLastKey(lastKey);
        if (this.getLastKey() == Canvas.LEFT) {
            this.lastDirection = DirectionFactory.getInstance().LEFT;
        } else if (this.getLastKey() == Canvas.DOWN) {
            this.lastDirection = DirectionFactory.getInstance().DOWN;
        } else if (this.getLastKey() == Canvas.UP) {
            this.lastDirection = DirectionFactory.getInstance().UP;
        } else if (this.getLastKey() == Canvas.RIGHT) {
            this.lastDirection = DirectionFactory.getInstance().RIGHT;
        }
    }
    

    Direction getLastDirection()
    {
        return this.lastDirection;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(super.toString());
        stringBuffer.append(" LastDirection: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.getLastDirection()));
        return jstr(stringBuffer);
    }
}

