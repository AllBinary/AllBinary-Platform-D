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
module org_allbinary_game_paint_FullScreenPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_Paintable;

//SwtToJ2ME
class FullScreenPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    private DisplayInfoSingleton displayInfo;
    private MyFontProcessor myFontProcessor;
    private string FULLSCREEN_TEXT = "F11 - Toggle Fullscreen";
    private int anchor;
    private int Y;
    private int beginWidth;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_FullScreenPaintable()
{
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    static FullScreenPaintable getInstance()
    {
        return new FullScreenPaintable();
    }
    

    this()
    {
        this.jfields_FullScreenPaintable();
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.Y = 4 * font.getHeight();
        this.beginWidth = (font.stringWidth(this.FULLSCREEN_TEXT) >> 1);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int halfWidth = this.displayInfo.getLastHalfWidth();
        int height = this.displayInfo.getLastHeight();
        graphics.drawString(this.FULLSCREEN_TEXT, halfWidth - this.beginWidth, height - this.Y, this.anchor);
    }
}

