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
module org_allbinary_game_paint_AboutPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_displayable_CanvasStrings;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_Paintable;

//J2MEForJ2ME
class AboutPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias CanvasStrings = org_allbinary_graphics_displayable_CanvasStrings.CanvasStrings;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    private DisplayInfoSingleton displayInfoSingleton;
    private string ABOUT;
    private string[] info;
    private string[] developers;
    private Paintable[] paintableArray;
    private MyFontProcessor myFontProcessor;
    private int charHeight;
    private int aboutBeginWidth;
    private int[] infoBeginWidth;
    private int[] developersBeginWidth;
    private int anchor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AboutPaintable()
{
    this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
    this.ABOUT = CanvasStrings.getInstance().ABOUT;
    this.paintableArray = jtyped(cast(Paintable[])[this]);
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.anchor = Anchor.TOP_LEFT;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    static AboutPaintable getInstance(string[] info, string[] developers)
    {
        return new AboutPaintable(info, developers);
    }
    

    this(string[] info, string[] developers)
    {
        this.jfields_AboutPaintable();
        this.info = info;
        this.infoBeginWidth = new int[](cast(int) this.info.length);
        this.developers = developers;
        this.developersBeginWidth = new int[](cast(int) this.developers.length);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.aboutBeginWidth = (font.stringWidth(this.ABOUT) >> 1);
        int infoSize = cast(int) this.info.length;
        for (int index = 0; index < infoSize; index++) {
            this.infoBeginWidth[index] = (font.stringWidth(this.info[index]) >> 1);
        }
        int size = cast(int) this.developers.length;
        for (int index = 0; index < size; index++) {
            this.developersBeginWidth[index] = (font.stringWidth(this.developers[index]) >> 1);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    Paintable[] getPaintableArrayInstance()
    {
        return this.paintableArray;
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int halfWidth = this.displayInfoSingleton.getLastHalfWidth();
        graphics.drawString(this.ABOUT, halfWidth - this.aboutBeginWidth, 2 * this.charHeight, this.anchor);
        int infoSize = cast(int) this.info.length;
        for (int index = 0; index < infoSize; index++) {
            graphics.drawString(this.info[index], halfWidth - this.infoBeginWidth[index], (4 + index) * this.charHeight, this.anchor);
        }
        int size = cast(int) this.developers.length;
        for (int index = 0; index < size; index++) {
            graphics.drawString(this.developers[index], halfWidth - this.developersBeginWidth[index], (5 + infoSize + index) * this.charHeight, this.anchor);
        }
    }
}

