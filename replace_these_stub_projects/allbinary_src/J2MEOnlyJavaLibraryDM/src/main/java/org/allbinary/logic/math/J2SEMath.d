/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_logic_math_J2SEMath;

import jall;

class J2SEMath : JObjectBase
{
    private static __gshared J2SEMath jcell_instance;
    private static ref J2SEMath instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new J2SEMath();
}
    

    static J2SEMath getInstance()
    {
        return J2SEMath.instance;
    }
    

    int round(float value)
    {
        return jdoubleToInt(value);
    }
    

    float abs(float value)
    {
        return ((value < 0.0f) ? -value : value);
    }
    

    double absdouble(double value)
    {
        return ((value < 0.0) ? -value : value);
    }
}

