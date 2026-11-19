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
module org_allbinary_game_ag_ai_scroller_BasePatrolAI;

import jall;
static import javax_microedition_lcdui_Canvas;
static import org_allbinary_game_ai_BasicAI;
static import org_allbinary_game_input_GameInput;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_util_ABHashtable;

class BasePatrolAI : org_allbinary_game_ai_BasicAI.BasicAI
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias BasicAI = org_allbinary_game_ai_BasicAI.BasicAI;
    alias GameInput = org_allbinary_game_input_GameInput.GameInput;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    Integer maxDistance;
    int currentDistance;
    int xTotalDistance;
    int lastKeyDirection;
    int keyDirection;
    private static __gshared Integer jcell_MAX_DISTANCE;
    static ref Integer MAX_DISTANCE() { jclinit(); return jcell_MAX_DISTANCE; }
    private static __gshared Integer jcell_DIRECTION_ARRAY;
    static ref Integer DIRECTION_ARRAY() { jclinit(); return jcell_DIRECTION_ARRAY; }
    private static __gshared Integer jcell_FIRING_DISTANCE;
    static ref Integer FIRING_DISTANCE() { jclinit(); return jcell_FIRING_DISTANCE; }
    private static __gshared Integer jcell_SPEED;
    static ref Integer SPEED() { jclinit(); return jcell_SPEED; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_MAX_DISTANCE = SmallIntegerSingletonFactory.getInstance().getAt(2);
    jcell_DIRECTION_ARRAY = SmallIntegerSingletonFactory.getInstance().getAt(3);
    jcell_FIRING_DISTANCE = SmallIntegerSingletonFactory.getInstance().getAt(4);
    jcell_SPEED = SmallIntegerSingletonFactory.getInstance().getAt(5);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasePatrolAI()
{
    this.lastKeyDirection = Canvas.RIGHT;
    this.keyDirection = Canvas.RIGHT;
}
    

    this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
    {
        super(ownerLayerInterface, gameInput);
        this.jfields_BasePatrolAI();
        this.maxDistance = jcast!(Integer)(hashtable.get(BasePatrolAI.MAX_DISTANCE));
        this.currentDistance = this.maxDistance.intValue();
    }
    

    void update()
    {
        this.updateTotalDistance();
        this.changeDirectionIfReachedPacingAreaMax();
    }
    

    private void updateTotalDistance()
    {
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = jcast!(VelocityInterfaceCompositeInterface)(this.getOwnerLayerInterface());
        BasicVelocityProperties velocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties();
        this.xTotalDistance += velocityProperties.getVelocityXBasicDecimalP().getScaled();
    }
    

    private void changeDirectionIfReachedPacingAreaMax()
    {
        MathUtil mathUtil = MathUtil.getInstance();
        int totalDistance = mathUtil.abs(this.xTotalDistance);
        if (totalDistance > this.currentDistance) {
            this.nextDirection();
        }
    }
    

    void nextDirection()
    {
        if (this.lastKeyDirection == Canvas.LEFT) {
            this.keyDirection = Canvas.RIGHT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        } else if (this.lastKeyDirection == Canvas.RIGHT) {
            this.keyDirection = Canvas.LEFT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        }
    }
    

    void disable()
    {
    }
}

