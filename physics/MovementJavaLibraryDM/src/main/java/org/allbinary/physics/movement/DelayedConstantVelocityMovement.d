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
module org_allbinary_physics_movement_DelayedConstantVelocityMovement;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_time_TimeDelayHelper;
static import org_allbinary_physics_movement_BasicConstantVelocityMovement;

class DelayedConstantVelocityMovement : org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    alias BasicConstantVelocityMovement = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement;
    private TimeDelayHelper timeDelayHelper;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DelayedConstantVelocityMovement()
{
    this.timeDelayHelper = new TimeDelayHelper(60);
}
    static if (__traits(hasMember, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "init_") && __traits(getOverloads, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "init_").length > 0) alias init_ = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement.init_;
    static if (__traits(hasMember, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process") && __traits(getOverloads, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process").length > 0) alias process = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement.process;
    

    this(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties)
    {
        super(basicDecimal, velocityProperties);
        this.jfields_DelayedConstantVelocityMovement();
    }
    

    override void init_(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
    {
    }
    

    override void process(AllBinaryGameLayer layer)
    {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)) {
            super.process(layer);
        }
    }
}

