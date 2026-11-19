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
module org_allbinary_graphics_color_BasicColorSetUtil;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;

class BasicColorSetUtil : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private static __gshared BasicColorSetUtil jcell_instance;
    private static ref BasicColorSetUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicColorSetUtil();
}
    

    static BasicColorSetUtil getInstance()
    {
        return BasicColorSetUtil.instance;
    }
    

    this()
    {
    }
    

    void setBasicColorP(Graphics graphics, BasicColor basicColor)
    {
        graphics.setColor(basicColor.intValue());
    }
    

    void setBasicColorP3(Graphics graphics, BasicColor basicColor, int value)
    {
        graphics.setColor(value);
    }
}

