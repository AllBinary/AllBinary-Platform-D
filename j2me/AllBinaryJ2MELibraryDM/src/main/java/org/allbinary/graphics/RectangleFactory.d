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
module org_allbinary_graphics_RectangleFactory;

import jall;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_PointFactory;

class RectangleFactory : JObjectBase
{
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    private static __gshared Rectangle jcell_SINGLETON;
    static ref Rectangle SINGLETON() { jclinit(); return jcell_SINGLETON; }
    private static __gshared Rectangle[][] jcell_ARRAY_OF_ARRAYS;
    static ref Rectangle[][] ARRAY_OF_ARRAYS() { jclinit(); return jcell_ARRAY_OF_ARRAYS; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0);
    jcell_ARRAY_OF_ARRAYS = new Rectangle[][](0, 0);
}
}

