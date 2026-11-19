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
module org_allbinary_math_FrameUtil;

import jall;
static import org_allbinary_math_AngleFactory;

class FrameUtil : JObjectBase
{
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    private static __gshared FrameUtil jcell_instance;
    private static ref FrameUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FrameUtil();
}
    

    static FrameUtil getInstance()
    {
        return FrameUtil.instance;
    }
    

    this()
    {
    }
    

    int getFrameForAngle(short angle, int angleIncrement)
    {
        return this.adjustAngleToFrameAngle(cast(int) (angle)) / angleIncrement;
    }
    

    int getFrameAngle(int frame, int angleIncrement)
    {
        int frameAngle = angleIncrement * frame - 90;
        return this.adjustAngleToFrameAngle(frameAngle);
    }
    

    int adjustAngleToFrameAngle(int currentAngle)
    {
        AngleFactory angleFactory = AngleFactory.getInstance();
        if (currentAngle > 359) {
            currentAngle = (currentAngle - cast(int) (angleFactory.TOTAL_ANGLE));
            while (currentAngle > 359) {
                currentAngle = (currentAngle - cast(int) (angleFactory.TOTAL_ANGLE));
            }
        }
        if (currentAngle < 0) {
            currentAngle = (currentAngle + cast(int) (angleFactory.TOTAL_ANGLE));
            while (currentAngle < 0) {
                currentAngle = (currentAngle + cast(int) (angleFactory.TOTAL_ANGLE));
            }
        }
        return currentAngle;
    }
}

