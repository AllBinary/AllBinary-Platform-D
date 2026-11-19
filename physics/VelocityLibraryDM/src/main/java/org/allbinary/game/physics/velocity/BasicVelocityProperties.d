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
module org_allbinary_game_physics_velocity_BasicVelocityProperties;

import jall;
static import org_allbinary_direction_Direction;
static import org_allbinary_direction_DirectionUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_logic_math_vector_AxisMathVectorUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_math_Angle;
static import org_allbinary_math_PositionStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_game_physics_velocity_BasicVelocityInterface;

class BasicVelocityProperties : JObjectBase, org_allbinary_game_physics_velocity_BasicVelocityInterface.BasicVelocityInterface
{
    alias Direction = org_allbinary_direction_Direction.Direction;
    alias DirectionUtil = org_allbinary_direction_DirectionUtil.DirectionUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias AxisMathVectorUtil = org_allbinary_logic_math_vector_AxisMathVectorUtil.AxisMathVectorUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias PositionStrings = org_allbinary_math_PositionStrings.PositionStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicVelocityInterface = org_allbinary_game_physics_velocity_BasicVelocityInterface.BasicVelocityInterface;
    LogUtil logUtil;
    BasicDecimal velocityXBasicDecimal;
    BasicDecimal velocityYBasicDecimal;
    BasicDecimal velocityZBasicDecimal;
    private AxisMathVectorUtil axisMathVectorUtil;
    DirectionUtil directionUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicVelocityProperties()
{
    this.logUtil = LogUtil.getInstance();
    this.axisMathVectorUtil = AxisMathVectorUtil.getInstance();
    this.directionUtil = DirectionUtil.getInstance();
}
    

    this()
    {
        this.jfields_BasicVelocityProperties();
        this.velocityXBasicDecimal = new BasicDecimal(0);
        this.velocityYBasicDecimal = new BasicDecimal(0);
        this.velocityZBasicDecimal = new BasicDecimal(0);
    }
    

    void zero()
    {
        this.velocityXBasicDecimal.setint(0);
        this.velocityYBasicDecimal.setint(0);
        this.velocityZBasicDecimal.setint(0);
    }
    

    BasicDecimal getVelocityXBasicDecimalP()
    {
        return this.velocityXBasicDecimal;
    }
    

    BasicDecimal getVelocityYBasicDecimalP()
    {
        return this.velocityYBasicDecimal;
    }
    

    BasicDecimal getVelocityZBasicDecimalP()
    {
        return this.velocityZBasicDecimal;
    }
    

    void setVelocityWithBigDecimalAndDirection(BasicDecimal magnitudeBasicDecimal, Direction direction, Direction otherDirection)
    {
        Angle angle = this.directionUtil.getAngle(direction);
        Angle otherAngle = this.directionUtil.getAngle(otherDirection);
        this.setVelocityWithBigDecimal(magnitudeBasicDecimal, angle, otherAngle);
    }
    

    void setVelocityWithDirection(long magnitude, Direction direction, Direction otherDirection)
    {
        Angle angle = this.directionUtil.getAngle(direction);
        Angle otherAngle = this.directionUtil.getAngle(otherDirection);
        this.setVelocity(magnitude, angle, otherAngle);
    }
    

    void addVelocityWithBigDecimalAndDirection(BasicDecimal magnitudeBasicDecimal, Direction direction, Direction otherDirection)
    {
        Angle angle = this.directionUtil.getAngle(direction);
        Angle otherAngle = this.directionUtil.getAngle(otherDirection);
        this.addVelocityWithBigDecimal(magnitudeBasicDecimal, angle, otherAngle);
    }
    

    void addVelocityWithDirection(long magnitude, Direction direction, Direction otherDirection)
    {
        Angle angle = this.directionUtil.getAngle(direction);
        Angle otherAngle = this.directionUtil.getAngle(otherDirection);
        this.addVelocity(magnitude, angle, otherAngle);
    }
    

    void setVelocityWithBigDecimal(BasicDecimal magnitudeBasicDecimal, Angle angle, Angle otherAngle)
    {
        long magnitude = magnitudeBasicDecimal.getUnscaled();
        this.setVelocity(magnitude, angle, otherAngle);
    }
    

    void addVelocityWithBigDecimal(BasicDecimal magnitudeBasicDecimal, Angle angle, Angle otherAngle)
    {
        long magnitude = magnitudeBasicDecimal.getUnscaled();
        this.addVelocity(magnitude, angle, otherAngle);
    }
    

    void setVelocity(long magnitude, Angle angle, Angle otherAngle)
    {
        this.setVelocityi(magnitude, cast(int) (angle.getValue()), cast(int) (otherAngle.getValue()));
    }
    

    void addVelocity(long magnitude, Angle angle, Angle otherAngle)
    {
        this.addVelocityi(magnitude, cast(int) (angle.getValue()), cast(int) (otherAngle.getValue()));
    }
    

    void setVelocityi(long magnitude, int angle, int otherAngle)
    {
        long xVector = (this.axisMathVectorUtil.calculateX(magnitude, angle) / cast(long) (this.velocityXBasicDecimal.getScaledFactorValue()));
        long yVector = (this.axisMathVectorUtil.calculateY(magnitude, angle) / cast(long) (this.velocityYBasicDecimal.getScaledFactorValue()));
        long zVector = (this.axisMathVectorUtil.calculateZ(magnitude, otherAngle) / cast(long) (this.velocityZBasicDecimal.getScaledFactorValue()));
        this.velocityXBasicDecimal.setlong(xVector);
        this.velocityYBasicDecimal.setlong(yVector);
        this.velocityZBasicDecimal.setlong(zVector);
    }
    

    void addVelocityi(long magnitude, int angle, int otherAngle)
    {
        long xVector = (this.axisMathVectorUtil.calculateX(magnitude, angle) / cast(long) (this.velocityXBasicDecimal.getScaledFactorValue()));
        long yVector = (this.axisMathVectorUtil.calculateY(magnitude, angle) / cast(long) (this.velocityYBasicDecimal.getScaledFactorValue()));
        long zVector = (this.axisMathVectorUtil.calculateZ(magnitude, otherAngle) / cast(long) (this.velocityZBasicDecimal.getScaledFactorValue()));
        this.velocityXBasicDecimal.addlong(xVector);
        this.velocityYBasicDecimal.addlong(yVector);
        this.velocityZBasicDecimal.addlong(zVector);
    }
    

    override string toString()
    {
        CommonSeps commonSeps = CommonSeps.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append("Velocity ");
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.append(stringUtil.toString(this.velocityXBasicDecimal));
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.append(stringUtil.toString(this.velocityYBasicDecimal));
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.append(stringUtil.toString(this.velocityZBasicDecimal));
        return jstr(stringBuffer);
    }
}

