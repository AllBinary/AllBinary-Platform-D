/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_graphics_displayable_screen_DisplayPointScalar;

import jall;
static import org_allbinary_graphics_GPoint;

class DisplayPointScalar : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    private static __gshared DisplayPointScalar jcell_instance;
    private static ref DisplayPointScalar instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DisplayPointScalar();
}
    

    static DisplayPointScalar getInstance()
    {
        return DisplayPointScalar.instance;
    }
    

    this()
    {
    }
    

    int processX(int value)
    {
        return value;
    }
    

    int processY(int value)
    {
        return value;
    }
    

    GPoint process(GPoint point)
    {
        return point;
    }
}

