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
module org_allbinary_math_AngleInfo;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_math_AngleIncrementInfo;
static import org_allbinary_math_AngleIncrementInfoFactory;
static import org_allbinary_math_FrameUtil;

class AngleInfo : JObjectBase
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias AngleIncrementInfo = org_allbinary_math_AngleIncrementInfo.AngleIncrementInfo;
    alias AngleIncrementInfoFactory = org_allbinary_math_AngleIncrementInfoFactory.AngleIncrementInfoFactory;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    private AngleIncrementInfo angleIncrementInfo;
    private short angle = 0;
    private FrameUtil frameUtil;
    enum string ANGLE = "Angle: ";

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AngleInfo()
{
    this.frameUtil = FrameUtil.getInstance();
}
    

    static AngleInfo getInstance(short angleIncrement)
    {
        return new AngleInfo(AngleIncrementInfoFactory.getInstance().getAt(angleIncrement));
    }
    

    this(AngleIncrementInfo angleIncrementInfo)
    {
        this.jfields_AngleInfo();
        this.angleIncrementInfo = angleIncrementInfo;
    }
    

    void adjustAngle(int frame)
    {
        int newAngle = cast(int) (this.angleIncrementInfo.getAngleIncrement()) * frame - 90;
        this.setAngle(cast(short) (this.frameUtil.adjustAngleToFrameAngle(newAngle)));
    }
    

    short getAngle()
    {
        return this.angle;
    }
    

    void setAngle(short angle)
    {
        this.angle = angle;
    }
    

    AngleIncrementInfo getAngleIncrementInfo()
    {
        return this.angleIncrementInfo;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(AngleInfo.ANGLE);
        stringBuffer.appendshort(this.angle);
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(StringUtil.getInstance().toString(this.getAngleIncrementInfo()));
        return jstr(stringBuffer);
    }
}

