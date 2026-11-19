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
module org_allbinary_graphics_PointFactory;

import jall;
static import org_allbinary_graphics_GPoint;

class PointFactory : JObjectBase
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    GPoint ZERO_ZERO;
    private static __gshared PointFactory jcell_instance;
    private static ref PointFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PointFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PointFactory()
{
    this.ZERO_ZERO = this.createXYZ(0, 0, 0);
}
    

    static PointFactory getInstance()
    {
        return PointFactory.instance;
    }
    

    void init_()
    {
    }
    

    this()
    {
        this.jfields_PointFactory();
    }
    

    GPoint createXY(int x, int y)
    {
        return new GPoint(x, y, 0);
    }
    

    GPoint createXYZ(int x, int y, int z)
    {
        return new GPoint(x, y, z);
    }
}

