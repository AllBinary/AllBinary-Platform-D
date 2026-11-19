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
module org_allbinary_graphics_paint_NullInitUpdatePaintable;

import jall;
static import org_allbinary_graphics_paint_InitUpdatePaintable;

class NullInitUpdatePaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable
{
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    private static __gshared NullInitUpdatePaintable jcell_SINGLETON;
    private static ref NullInitUpdatePaintable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NullInitUpdatePaintable();
}
    

    this()
    {
    }
    

    static InitUpdatePaintable getInstance()
    {
        return NullInitUpdatePaintable.SINGLETON;
    }
}

