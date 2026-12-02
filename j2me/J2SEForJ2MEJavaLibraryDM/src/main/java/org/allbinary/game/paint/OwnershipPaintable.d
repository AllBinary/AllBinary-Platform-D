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
module org_allbinary_game_paint_OwnershipPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_logic_communication_log_LogUtil;

//J2SEForJ2ME
class OwnershipPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    LogUtil logUtil;
    private DisplayInfoSingleton displayInfo;
    private MyFontProcessor myFontProcessor;
    private string COPYRIGHT = "AllBinary Copyright (c) 2011";
    private BasicColor basicColor;
    private int color;
    private int anchor;
    private int COPYRIGHT_Y;
    private int beginWidth;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OwnershipPaintable()
{
    this.logUtil = LogUtil.getInstance();
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.basicColor = BasicColorFactory.getInstance().WHITE;
    this.color = this.basicColor.intValue();
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_graphics_paint_Paintable.Paintable.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    static OwnershipPaintable getInstance()
    {
        return new OwnershipPaintable();
    }
    

    this()
    {
        this.jfields_OwnershipPaintable();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.COPYRIGHT_Y = 2 * font.getHeight();
        this.beginWidth = (font.stringWidth(this.COPYRIGHT) >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
        this.color = basicColor.intValue();
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.color);
        int halfWidth = this.displayInfo.getLastHalfWidth();
        int height = this.displayInfo.getLastHeight();
        graphics.drawString(this.COPYRIGHT, halfWidth - this.beginWidth, height - this.COPYRIGHT_Y, this.anchor);
    }
}

