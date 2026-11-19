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
module org_allbinary_graphics_paint_NullPaintable;

import jall;
static import org_allbinary_graphics_paint_Paintable;

class NullPaintable : org_allbinary_graphics_paint_Paintable.Paintable
{
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    private static __gshared NullPaintable jcell_SINGLETON;
    private static ref NullPaintable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NullPaintable();
}
    

    this()
    {
    }
    

    static Paintable getInstance()
    {
        return NullPaintable.SINGLETON;
    }
}

