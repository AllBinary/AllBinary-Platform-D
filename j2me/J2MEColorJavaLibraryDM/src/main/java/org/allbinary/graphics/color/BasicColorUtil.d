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
module org_allbinary_graphics_color_BasicColorUtil;

import jall;
static import org_allbinary_graphics_color_BasicColor;

class BasicColorUtil : JObjectBase
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    BasicColor[] ZERO_ARRAY;
    int ALPHA;
    bool isAlpha = true;
    bool ffOpaque = true;
    private static __gshared BasicColorUtil jcell_instance;
    private static ref BasicColorUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicColorUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicColorUtil()
{
    this.ZERO_ARRAY = new BasicColor[](0);
    this.ALPHA = cast(int) 0xFF000000;
}

this()
{
    this.jfields_BasicColorUtil();
}
    

    static BasicColorUtil getInstance()
    {
        return BasicColorUtil.instance;
    }
    

    int getRGB(int red, int green, int blue)
    {
        int value = 0;
        if (this.isAlpha) {
            if (this.ffOpaque) {
                value = this.ALPHA;
            }
        }
        value = (red << 16) | value;
        value = (green << 8) | value;
        value = blue | value;
        return value;
    }
    

    int getARGB(int alphaValue, int r, int g, int b)
    {
        return ((alphaValue << 24) & this.ALPHA) + ((r << 16) & 0x00FF0000) + ((g << 8) & 0x0000FF00) + (b & 0x000000FF);
    }
    

    int get(int alphaValue, int color)
    {
        return ((alphaValue << 24) & this.ALPHA) + color;
    }
    

    int invert(int color)
    {
        return (0xFFFFFF - color) | this.ALPHA;
    }
}

