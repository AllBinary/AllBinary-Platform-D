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
module org_allbinary_game_paint_help_HelpPaintable;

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
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;

class HelpPaintable : org_allbinary_graphics_paint_Paintable.Paintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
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
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    DisplayInfoSingleton displayInfo;
    MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;
    int anchor;
    string title;
    string[] inputInfo;
    BasicColor basicColor;
    int titleBeginWidth;
    private int[] beginWidthArray;
    private int charHeight;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HelpPaintable()
{
    this.displayInfo = DisplayInfoSingleton.getInstance();
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.anchor = Anchor.TOP_LEFT;
    this.inputInfo = StringUtil.getInstance().getArrayInstance();
    this.beginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_Paintable.Paintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_Paintable.Paintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_Paintable.Paintable.paint;
    

    this(string title, BasicColor backgroundBasicColor, BasicColor basicColor)
    {
        this.jfields_HelpPaintable();
        this.title = title;
        this.basicColor = basicColor;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.titleBeginWidth = (font.stringWidth(this.title) >> 1);
        this.charHeight = font.getHeight();
        int size = cast(int) this.inputInfo.length;
        for (int index = 0; index < size; index++) {
            this.beginWidthArray[index] = (font.stringWidth(this.inputInfo[index]) >> 1);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void setInputInfoP(string[] inputInfo)
    {
        this.inputInfo = inputInfo;
        this.beginWidthArray = new int[](cast(int) this.inputInfo.length);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        int halfWidth = this.displayInfo.getLastHalfWidth();
        graphics.setColor(this.basicColor.intValue());
        graphics.drawString(this.title, halfWidth - this.titleBeginWidth, this.charHeight, this.anchor);
        int size = cast(int) this.inputInfo.length;
        for (int index = 0; index < size; index++) {
            graphics.drawString(this.inputInfo[index], halfWidth - this.beginWidthArray[index], (index + 3) * this.charHeight, this.anchor);
        }
    }
}

