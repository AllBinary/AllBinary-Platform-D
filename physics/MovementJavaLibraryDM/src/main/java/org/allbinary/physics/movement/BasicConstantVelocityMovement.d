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
module org_allbinary_physics_movement_BasicConstantVelocityMovement;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_logic_math_vector_AxisMathVectorUtil;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_physics_movement_Movement;

class BasicConstantVelocityMovement : org_allbinary_physics_movement_Movement.Movement, org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias VelocityInterfaceCompositeInterface = org_allbinary_game_physics_velocity_VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias AxisMathVectorUtil = org_allbinary_logic_math_vector_AxisMathVectorUtil.AxisMathVectorUtil;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias Movement = org_allbinary_physics_movement_Movement.Movement;
    private BasicVelocityProperties velocityProperties;
    private BasicDecimal speedBasicDecimal;
    private AxisMathVectorUtil axisMathVectorUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicConstantVelocityMovement()
{
    this.speedBasicDecimal = BasicDecimal.ZERO_BIGDECIMAL;
    this.axisMathVectorUtil = AxisMathVectorUtil.getInstance();
}
    static if (__traits(hasMember, org_allbinary_physics_movement_Movement.Movement, "init_") && __traits(getOverloads, org_allbinary_physics_movement_Movement.Movement, "init_").length > 0) alias init_ = org_allbinary_physics_movement_Movement.Movement.init_;
    static if (__traits(hasMember, org_allbinary_physics_movement_Movement.Movement, "process") && __traits(getOverloads, org_allbinary_physics_movement_Movement.Movement, "process").length > 0) alias process = org_allbinary_physics_movement_Movement.Movement.process;
    static if (__traits(hasMember, org_allbinary_physics_movement_Movement.Movement, "stop") && __traits(getOverloads, org_allbinary_physics_movement_Movement.Movement, "stop").length > 0) alias stop = org_allbinary_physics_movement_Movement.Movement.stop;
    

    this(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties)
    {
        this.jfields_BasicConstantVelocityMovement();
        this.setSpeedBasicDecimal(basicDecimal);
        this.velocityProperties = velocityProperties;
    }
    

    override void init_(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
    {
        this.speedBasicDecimal = speedBasicDecimal;
        AngleFactory angleFactory = AngleFactory.getInstance();
        this.velocityProperties.setVelocityWithBigDecimal(speedBasicDecimal, angleFactory.getAt(angle), angleFactory.getAt(otherAngle));
    }
    

    void moveOutsideRadius(AllBinaryLayer layer, long radius, int angle, int otherAngle)
    {
        int scaleFactorValue = this.speedBasicDecimal.getScaledFactorValue();
        int xVector = cast(int) ((this.axisMathVectorUtil.calculateX(radius, angle) / cast(long) (scaleFactorValue)));
        int yVector = cast(int) ((this.axisMathVectorUtil.calculateY(radius, angle) / cast(long) (scaleFactorValue)));
        int zVector = cast(int) ((this.axisMathVectorUtil.calculateZ(radius, otherAngle) / cast(long) (scaleFactorValue)));
        layer.moveDXYZ(xVector, yVector, zVector);
    }
    

    override void process(AllBinaryGameLayer layer)
    {
        layer.moveDXYZ(this.velocityProperties.getVelocityXBasicDecimalP().getScaled(), this.velocityProperties.getVelocityYBasicDecimalP().getScaled(), this.velocityProperties.getVelocityZBasicDecimalP().getScaled());
    }
    

    override string toString()
    {
        return jstr(this.velocityProperties);
    }
    

    override void stop()
    {
        this.velocityProperties.zero();
    }
    

    BasicVelocityProperties getVelocityProperties()
    {
        return this.velocityProperties;
    }
    

    void setVelocityProperties(BasicVelocityProperties velocityProperties)
    {
        this.velocityProperties = velocityProperties;
    }
    

    void setSpeedBasicDecimal(BasicDecimal speedBasicDecimal)
    {
        this.speedBasicDecimal = speedBasicDecimal;
    }
    

    BasicDecimal getSpeedBasicDecimal()
    {
        return this.speedBasicDecimal;
    }
}

