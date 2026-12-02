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
module org_allbinary_physics_movement_CustomGravityConstantVelocityMovement;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_game_physics_acceleration_GravityUtil;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_physics_movement_BasicConstantVelocityMovement;

class CustomGravityConstantVelocityMovement : org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias GravityUtil = org_allbinary_game_physics_acceleration_GravityUtil.GravityUtil;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias BasicConstantVelocityMovement = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement;
    private int customGravity;
    private GravityUtil gravityUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomGravityConstantVelocityMovement()
{
    this.gravityUtil = GravityUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process") && __traits(getOverloads, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process").length > 0) alias process = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement.process;
    

    this(BasicDecimal speedBasicDecimal, int customGravity)
    {
        super(speedBasicDecimal, new VelocityProperties(cast(int) (speedBasicDecimal.getUnscaled()), cast(int) (speedBasicDecimal.getUnscaled())));
        this.jfields_CustomGravityConstantVelocityMovement();
        this.customGravity = customGravity;
    }
    

    override void process(AllBinaryGameLayer layer)
    {
        super.process(layer);
        this.gravityUtil.process(this.getVelocityProperties(), this.customGravity);
        VelocityProperties velocityProperties = jcast!(VelocityProperties)(this.getVelocityProperties());
        velocityProperties.limitMaxYForwardVelocity();
    }
}

