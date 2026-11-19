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
module org_allbinary_math_DistanceUtil;

import jall;
static import org_allbinary_logic_math_MathUtil;

class DistanceUtil : JObjectBase
{
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    private MathUtil mathUtil;
    private static __gshared DistanceUtil jcell_instance;
    private static ref DistanceUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DistanceUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DistanceUtil()
{
    this.mathUtil = MathUtil.getInstance();
}

this()
{
    this.jfields_DistanceUtil();
}
    

    static DistanceUtil getInstance()
    {
        return DistanceUtil.instance;
    }
    

    int getDistance(int x1, int y1, int x2, int y2)
    {
        int dx = x1 - x2;
        int dy = y1 - y2;
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
    }
}

