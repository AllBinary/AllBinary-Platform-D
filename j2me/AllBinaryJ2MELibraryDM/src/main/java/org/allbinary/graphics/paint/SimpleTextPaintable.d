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
module org_allbinary_graphics_paint_SimpleTextPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_Paintable;

class SimpleTextPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    private DisplayInfoSingleton displayInfoSingleton;
    private MyFontProcessor updateMyFontProcessor;
    private MyFontProcessor myFontProcessor;
    private string text;
    private BasicColor basicColor;
    private int topScoresWidth = 0;
    private int fontHeight = 0;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SimpleTextPaintable()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_graphics_paint_Paintable.Paintable.setBasicColorP;
    

    this(string text, BasicColor basicColor)
    {
        this.jfields_SimpleTextPaintable();
        this.text = text;
        this.basicColor = basicColor;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.topScoresWidth = (font.stringWidth(this.text) >> 1);
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int width = this.displayInfoSingleton.getLast()[this.displayInfoSingleton.WIDTH];
        graphics.setColor(this.getBasicColorP().intValue());
        graphics.drawString(this.text, (width >> 1) - this.topScoresWidth, this.fontHeight, this.anchor);
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    private BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
    

    void setText(string text)
    {
        this.text = text;
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    string getText()
    {
        return this.text;
    }
}

