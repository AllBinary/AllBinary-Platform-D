// Generated Code Do Not Modify
module org_allbinary_physics_movement_PreciseConstantVelocityMovement;

import jall;
static import org_allbinary_game_layer_AllBinaryGameLayer;
static import org_allbinary_game_physics_velocity_BasicVelocityProperties;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_logic_math_ScaleFactorFactory;
static import org_allbinary_physics_movement_BasicConstantVelocityMovement;

class PreciseConstantVelocityMovement : org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement
{
    alias AllBinaryGameLayer = org_allbinary_game_layer_AllBinaryGameLayer.AllBinaryGameLayer;
    alias BasicVelocityProperties = org_allbinary_game_physics_velocity_BasicVelocityProperties.BasicVelocityProperties;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias ScaleFactorFactory = org_allbinary_logic_math_ScaleFactorFactory.ScaleFactorFactory;
    alias BasicConstantVelocityMovement = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement;
    private int accumulatedX;
    private int accumulatedY;
    private int accumulatedZ;
    private int factorValue;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PreciseConstantVelocityMovement()
{
    this.factorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE;
}
    static if (__traits(hasMember, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "init_") && __traits(getOverloads, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "init_").length > 0) alias init_ = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement.init_;
    static if (__traits(hasMember, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process") && __traits(getOverloads, org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement, "process").length > 0) alias process = org_allbinary_physics_movement_BasicConstantVelocityMovement.BasicConstantVelocityMovement.process;
    

    this(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties)
    {
        super(basicDecimal, velocityProperties);
        this.jfields_PreciseConstantVelocityMovement();
    }
    

    override void init_(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
    {
    }
    

    override void process(AllBinaryGameLayer layer)
    {
        MathUtil mathUtil = MathUtil.getInstance();
        BasicVelocityProperties velocityProperties = this.getVelocityProperties();
        this.accumulatedX = cast(int) ((cast(long) (this.accumulatedX) + velocityProperties.getVelocityXBasicDecimalP().getUnscaled()));
        this.accumulatedY = cast(int) ((cast(long) (this.accumulatedY) + velocityProperties.getVelocityYBasicDecimalP().getUnscaled()));
        this.accumulatedZ = cast(int) ((cast(long) (this.accumulatedZ) + velocityProperties.getVelocityZBasicDecimalP().getUnscaled()));
        layer.moveDXYZ(this.accumulatedX / this.factorValue, this.accumulatedY / this.factorValue, this.accumulatedZ / this.factorValue);
        if (mathUtil.abs(this.accumulatedX) > this.factorValue) {
            this.accumulatedX = 0;
        }
        if (mathUtil.abs(this.accumulatedY) > this.factorValue) {
            this.accumulatedY = 0;
        }
        if (mathUtil.abs(this.accumulatedZ) > this.factorValue) {
            this.accumulatedZ = 0;
        }
    }
}

