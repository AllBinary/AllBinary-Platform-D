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
module org_allbinary_logic_math_vector_AxisMathVectorUtil;

import jall;
static import org_allbinary_math_NoDecimalTrigTable;

class AxisMathVectorUtil : JObjectBase
{
    alias NoDecimalTrigTable = org_allbinary_math_NoDecimalTrigTable.NoDecimalTrigTable;
    private NoDecimalTrigTable noDecimalTrigTable;
    private static __gshared AxisMathVectorUtil jcell_instance;
    private static ref AxisMathVectorUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AxisMathVectorUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AxisMathVectorUtil()
{
    this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
}

this()
{
    this.jfields_AxisMathVectorUtil();
}
    

    static AxisMathVectorUtil getInstance()
    {
        return AxisMathVectorUtil.instance;
    }
    

    long calculateX(long magnitude, int angle)
    {
        return magnitude * this.noDecimalTrigTable.cos(angle) / 10L;
    }
    

    long calculateY(long magnitude, int angle)
    {
        return magnitude * this.noDecimalTrigTable.sin(angle) / 10L;
    }
    

    long calculateZ(long magnitude, int otherAngle)
    {
        return magnitude * this.noDecimalTrigTable.sin(otherAngle) / 10L;
    }
}

