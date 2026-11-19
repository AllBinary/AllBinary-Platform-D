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
module org_allbinary_math_AngleFactory;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonPhoneStrings;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_math_Angle;
static import org_allbinary_math_NamedAngle;
static import org_allbinary_math_FrameUtil;

class AngleFactory : JObjectBase
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonPhoneStrings = org_allbinary_string_CommonPhoneStrings.CommonPhoneStrings;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Angle = org_allbinary_math_Angle.Angle;
    alias NamedAngle = org_allbinary_math_NamedAngle.NamedAngle;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    LogUtil logUtil;
    short TOTAL_ANGLE = 360;
    short QUARTER_TOTAL_ANGLE = 90;
    private Angle[] angleArray;
    private short NEGATIVE_ONE = cast(short) (-1);
    NamedAngle NOT_ANGLE;
    NamedAngle DOWN;
    NamedAngle UP;
    NamedAngle LEFT;
    NamedAngle RIGHT;
    private FrameUtil frameUtil;
    private static __gshared AngleFactory jcell_instance;
    private static ref AngleFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AngleFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AngleFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.angleArray = new Angle[](cast(int) (this.TOTAL_ANGLE));
    this.NOT_ANGLE = new NamedAngle(this.NEGATIVE_ONE, CommonStrings.getInstance().EMPTY);
    this.frameUtil = FrameUtil.getInstance();
}
    

    static AngleFactory getInstance()
    {
        return AngleFactory.instance;
    }
    

    this()
    {
        this.jfields_AngleFactory();
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        short total = cast(short) (cast(int) this.angleArray.length);
        this.UP = new NamedAngle(cast(short) (0), commonPhoneStrings.UP);
        this.angleArray[0] = this.UP;
        for (int index = 1; index < 90; index++) {
            this.angleArray[index] = new Angle(cast(short) (index));
        }
        this.RIGHT = new NamedAngle(cast(short) (90), commonPhoneStrings.RIGHT);
        this.angleArray[90] = this.RIGHT;
        for (int index = 91; index < 180; index++) {
            this.angleArray[index] = new Angle(cast(short) (index));
        }
        this.DOWN = new NamedAngle(cast(short) (180), commonPhoneStrings.DOWN);
        this.angleArray[180] = this.DOWN;
        for (int index = 181; index < 270; index++) {
            this.angleArray[index] = new Angle(cast(short) (index));
        }
        this.LEFT = new NamedAngle(cast(short) (270), commonPhoneStrings.LEFT);
        this.angleArray[270] = this.LEFT;
        for (int index = 271; index < cast(int) (total); index++) {
            this.angleArray[index] = new Angle(cast(short) (index));
        }
    }
    

    Angle getAt(int index)
    {
        int adjustedIndex = this.frameUtil.adjustAngleToFrameAngle(index);
        return this.angleArray[adjustedIndex];
    }
    

    Angle getClosestDirection(int angle)
    {
        if ((angle >= 315 && angle < 360) || (angle >= 0 && angle < 45)) {
            return this.UP;
        } else if (angle >= 45 && angle < 135) {
            return this.RIGHT;
        } else if (angle >= 135 && angle < 225) {
            return this.DOWN;
        } else if (angle >= 225 && angle < 315) {
            return this.LEFT;
        }
        throw jthrowable(new JRuntimeException());
    }
    

    Angle getGeneralDirection()
    {
        return this.NOT_ANGLE;
    }
    

    static void main(string[] args)
    {
        StringMaker stringMaker = new StringMaker();
        AngleFactory angleFactory = AngleFactory.getInstance();
        for (int index = 0; index < 360; index++) {
            stringMaker.appendint(index).append(CommonSeps.getInstance().FORWARD_SLASH).appendshort(angleFactory.getClosestDirection(index).getValue()).append(CommonSeps.getInstance().NEW_LINE);
        }
        LogUtil.getInstance().putF(jstr(stringMaker), jbox("main"), "main");
    }
}

