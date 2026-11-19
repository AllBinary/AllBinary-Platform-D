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
module org_allbinary_game_paint_ColorFillPaintableFactory;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_system_os_GenericOperatingSystem;
static import org_allbinary_logic_system_os_OperatingSystemFactory;
static import org_allbinary_game_paint_ColorFillPaintable;
static import org_allbinary_game_paint_OverScanColorFillPaintable;
static import org_allbinary_game_paint_ColorFillBasePaintable;

class ColorFillPaintableFactory : JObjectBase
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias GenericOperatingSystem = org_allbinary_logic_system_os_GenericOperatingSystem.GenericOperatingSystem;
    alias OperatingSystemFactory = org_allbinary_logic_system_os_OperatingSystemFactory.OperatingSystemFactory;
    alias ColorFillPaintable = org_allbinary_game_paint_ColorFillPaintable.ColorFillPaintable;
    alias OverScanColorFillPaintable = org_allbinary_game_paint_OverScanColorFillPaintable.OverScanColorFillPaintable;
    alias ColorFillBasePaintable = org_allbinary_game_paint_ColorFillBasePaintable.ColorFillBasePaintable;
    private static __gshared ColorFillPaintableFactory jcell_instance;
    private static ref ColorFillPaintableFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ColorFillPaintableFactory();
}
    

    static ColorFillPaintableFactory getInstance_jstatic()
    {
        return ColorFillPaintableFactory.instance;
    }
    

    ColorFillBasePaintable getInstance(BasicColor basicColor, bool forThreedCanvas)
    {
        GenericOperatingSystem operatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystem.isOverScan()) {
            return new OverScanColorFillPaintable(basicColor);
        } else {
            return new ColorFillPaintable(basicColor);
        }
        return null;
    }
}

