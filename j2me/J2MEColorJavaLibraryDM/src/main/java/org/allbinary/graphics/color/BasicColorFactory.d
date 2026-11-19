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
module org_allbinary_graphics_color_BasicColorFactory;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorUtil;

class BasicColorFactory : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    BasicColor NULL_COLOR;
    BasicColor TAN;
    BasicColor SKIN_PINK;
    BasicColor RED;
    BasicColor LIGHT_RED;
    BasicColor DARK_GREEN;
    BasicColor GREEN;
    BasicColor LIGHT_GREEN;
    BasicColor PURPLE;
    BasicColor BLUE;
    BasicColor LIGHT_BLUE;
    BasicColor VERY_LIGHT_BLUE;
    BasicColor PUCE;
    BasicColor AQUA;
    BasicColor YELLOW;
    BasicColor PINK;
    BasicColor BLACK;
    BasicColor GREY;
    BasicColor LIGHT_GREY;
    BasicColor DARK_GREY;
    BasicColor ORANGE;
    BasicColor BROWN;
    BasicColor WHITE;
    BasicColor TRANSPARENT_COLOR;
    BasicColor TRANSPARENT_GREY;
    BasicColor TRANSPARENT_BLACK;
    BasicColor TRANSPARENT_RED;
    BasicColor CLEAR_COLOR;
    BasicColor BORDER_COLOR;
    private static __gshared BasicColorFactory jcell_instance;
    private static ref BasicColorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BasicColorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicColorFactory()
{
    this.NULL_COLOR = this.createInstanceARGB(255, 255, 255, 255, "null color");
    this.TAN = this.createInstance(0xE9D8B5);
    this.SKIN_PINK = this.createInstance(0xFDCECE);
    this.RED = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xFF0000, "red");
    this.LIGHT_RED = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xFFA0A0, "light red");
    this.DARK_GREEN = this.createInstance(0x00FF00);
    this.GREEN = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x00DD00, "green");
    this.LIGHT_GREEN = this.createInstance(0x007700);
    this.PURPLE = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x400040, "purple");
    this.BLUE = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x0000FF, "blue");
    this.LIGHT_BLUE = this.createInstance(0x00aaff);
    this.VERY_LIGHT_BLUE = this.createInstance(0x000033);
    this.PUCE = this.createInstance(0xFF00AA);
    this.AQUA = this.createInstance(0x00FFFF);
    this.YELLOW = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xFFFF00, "yellow");
    this.PINK = this.createInstance(0xFF00FF);
    this.BLACK = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0x000000, "black");
    this.GREY = this.createInstanceAN(BasicColorUtil.getInstance().ALPHA, 0xAAAAAA, "grey");
    this.LIGHT_GREY = this.createInstance(0xC0C0C0);
    this.DARK_GREY = this.createInstance(0x404040);
    this.ORANGE = this.createInstance(0xe07718);
    this.BROWN = this.createInstance(0x956B00);
    this.WHITE = this.createInstance(0xFFFFFF);
    this.TRANSPARENT_COLOR = this.createInstanceAN(0x00000000, 0x000000, StringUtil.getInstance().EMPTY_STRING);
    this.TRANSPARENT_GREY = this.createInstanceAN(0x52000000, 0xECECEC, StringUtil.getInstance().EMPTY_STRING);
    this.TRANSPARENT_BLACK = this.createInstanceAN(0x52000000, 0x000000, StringUtil.getInstance().EMPTY_STRING);
    this.TRANSPARENT_RED = this.createInstanceAN(0x52000000, 0xFF0000, StringUtil.getInstance().EMPTY_STRING);
    this.CLEAR_COLOR = this.BLACK;
    this.BORDER_COLOR = this.WHITE;
}

this()
{
    this.jfields_BasicColorFactory();
}
    

    static BasicColorFactory getInstance()
    {
        return BasicColorFactory.instance;
    }
    

    BasicColor createInstance(int value)
    {
        return new BasicColor(BasicColorUtil.getInstance().ALPHA, value, StringUtil.getInstance().EMPTY_STRING);
    }
    

    BasicColor createInstanceA(int alphaValue, int value)
    {
        return new BasicColor(alphaValue, value, StringUtil.getInstance().EMPTY_STRING);
    }
    

    BasicColor createInstanceAN(int alphaValue, int value, string name)
    {
        return new BasicColor(alphaValue, value, name);
    }
    

    BasicColor createInstanceARGB(int alphaValue, int r, int g, int b, string name)
    {
        int ALPHA_MASK = cast(int) 0xFF000000;
        return new BasicColor(alphaValue, ((alphaValue << 24) & ALPHA_MASK) + ((r << 16) & 0x00FF0000) + ((g << 8) & 0x0000FF00) + (b & 0x000000FF), StringUtil.getInstance().EMPTY_STRING);
    }
}

