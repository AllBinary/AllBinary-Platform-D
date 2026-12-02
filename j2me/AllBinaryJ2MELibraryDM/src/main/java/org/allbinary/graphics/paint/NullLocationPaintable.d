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
module org_allbinary_graphics_paint_NullLocationPaintable;

import jall;
static import org_allbinary_graphics_paint_LocationPaintable;

class NullLocationPaintable : org_allbinary_graphics_paint_LocationPaintable.LocationPaintable
{
    alias LocationPaintable = org_allbinary_graphics_paint_LocationPaintable.LocationPaintable;
    private static __gshared NullLocationPaintable jcell_instanceC;
    private static ref NullLocationPaintable instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new NullLocationPaintable();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_LocationPaintable.LocationPaintable, "getInstance") && __traits(getOverloads, org_allbinary_graphics_paint_LocationPaintable.LocationPaintable, "getInstance").length > 0) alias getInstance = org_allbinary_graphics_paint_LocationPaintable.LocationPaintable.getInstance;
    

    static NullLocationPaintable getInstance()
    {
        return NullLocationPaintable.instanceC;
    }
}

