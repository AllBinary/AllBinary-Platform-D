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
module org_allbinary_graphics_paint_LocationPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_paint_LocationPaintableInterface;

class LocationPaintable : JObjectBase, org_allbinary_graphics_paint_LocationPaintableInterface.LocationPaintableInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias LocationPaintableInterface = org_allbinary_graphics_paint_LocationPaintableInterface.LocationPaintableInterface;
    private static __gshared LocationPaintable jcell_instance;
    private static ref LocationPaintable instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LocationPaintable();
}
    

    static LocationPaintable getInstance()
    {
        return LocationPaintable.instance;
    }
    

    void paintXY(Graphics graphics, int x, int y)
    {
    }
}

