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
module org_allbinary_math_AngleIncrementInfoFactory;

import jall;
static import org_allbinary_math_AngleIncrementInfo;
static import org_allbinary_math_AngleFactory;

class AngleIncrementInfoFactory : JObjectBase
{
    alias AngleIncrementInfo = org_allbinary_math_AngleIncrementInfo.AngleIncrementInfo;
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    private AngleIncrementInfo[] angleIncrementInfo;
    private static __gshared AngleIncrementInfoFactory jcell_instance;
    private static ref AngleIncrementInfoFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AngleIncrementInfoFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AngleIncrementInfoFactory()
{
    this.angleIncrementInfo = new AngleIncrementInfo[](cast(int) (AngleFactory.getInstance().TOTAL_ANGLE));
}

this()
{
    this.jfields_AngleIncrementInfoFactory();
}
    

    static AngleIncrementInfoFactory getInstance()
    {
        return AngleIncrementInfoFactory.instance;
    }
    

    AngleIncrementInfo getAt(short angleIncrement)
    {
        int halfAngleIncrement = (cast(int) (angleIncrement) >> 1);
        AngleIncrementInfo angleIncrementInfo;
        AngleIncrementInfo angleIncrementInfoCanBeNull = this.angleIncrementInfo[halfAngleIncrement];
        if (angleIncrementInfoCanBeNull is null) {
            angleIncrementInfo = new AngleIncrementInfo(angleIncrement);
            this.angleIncrementInfo[halfAngleIncrement] = angleIncrementInfo;
            return angleIncrementInfo;
        } else {
            angleIncrementInfo = angleIncrementInfoCanBeNull;
        }
        return angleIncrementInfo;
    }
}

