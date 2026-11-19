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
module org_allbinary_math_AngleIncrementInfo;

import jall;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_FrameUtil;

class AngleIncrementInfo : JObjectBase
{
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    private short angleIncrement;
    Integer DOWN_FRAME;
    Integer UP_FRAME;
    Integer LEFT_FRAME;
    Integer RIGHT_FRAME;
    private FrameUtil frameUtil;
    enum string INCREMENT = "Inc: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AngleIncrementInfo()
{
    this.frameUtil = FrameUtil.getInstance();
}
    

    this(short angleIncrement)
    {
        this.jfields_AngleIncrementInfo();
        this.angleIncrement = angleIncrement;
        AngleFactory angleFactory = AngleFactory.getInstance();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.DOWN_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.DOWN.getValue() / this.angleIncrement);
        this.UP_FRAME = smallIntegerSingletonFactory.getAt(cast(int) (angleFactory.UP.getValue()));
        this.LEFT_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.LEFT.getValue() / this.angleIncrement);
        this.RIGHT_FRAME = smallIntegerSingletonFactory.getAt(angleFactory.RIGHT.getValue() / this.angleIncrement);
    }
    

    int getFrameAngle(int frame)
    {
        return this.frameUtil.getFrameAngle(frame, cast(int) (this.angleIncrement));
    }
    

    short getAngleIncrement()
    {
        return this.angleIncrement;
    }
    

    override string toString()
    {
        return jstr(new StringMaker().append(AngleIncrementInfo.INCREMENT).appendshort(this.angleIncrement));
    }
    

    int getClosestGeneralDirection(short angle)
    {
        Integer closestDirection = SmallIntegerSingletonFactory.getInstance().getAt(360);
        if (this.UP_FRAME.intValue() - angle < closestDirection.intValue() - angle) {
            closestDirection = this.UP_FRAME;
        }
        if (this.DOWN_FRAME.intValue() - angle < closestDirection.intValue() - angle) {
            closestDirection = this.DOWN_FRAME;
        }
        if (this.LEFT_FRAME.intValue() - angle < closestDirection.intValue() - angle) {
            closestDirection = this.LEFT_FRAME;
        }
        if (this.RIGHT_FRAME.intValue() - angle < closestDirection.intValue() - angle) {
            closestDirection = this.RIGHT_FRAME;
        }
        return closestDirection.intValue();
    }
}

