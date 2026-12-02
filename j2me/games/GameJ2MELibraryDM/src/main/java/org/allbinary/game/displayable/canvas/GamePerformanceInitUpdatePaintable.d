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
module org_allbinary_game_displayable_canvas_GamePerformanceInitUpdatePaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_canvas_GameStatisticsFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_InitUpdatePaintable;

class GamePerformanceInitUpdatePaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GameStatisticsFactory = org_allbinary_canvas_GameStatisticsFactory.GameStatisticsFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    private int halfHeight;
    private int[] yArray;
    private MyFontProcessor myFontProcessor;
    private wchar[][] baseRefreshHelperCharArray;
    private int defaultStringWidth;
    private int RED;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GamePerformanceInitUpdatePaintable()
{
    this.halfHeight = DisplayInfoSingleton.getInstance().getLastHalfHeight();
    this.yArray = jtyped(cast(int[])[this.halfHeight + 30, this.halfHeight + 30, this.halfHeight + 30 + 15, this.halfHeight + 30 + 15, this.halfHeight + 30 + 30, this.halfHeight + 30 + 30, this.halfHeight + 30 + 45, this.halfHeight + 30 + 45]);
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.baseRefreshHelperCharArray = jnewArray!(wchar[][])(0, 0);
    this.RED = BasicColorFactory.getInstance().RED.intValue();
}

this()
{
    this.jfields_GamePerformanceInitUpdatePaintable();
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "init_") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "init_").length > 0) alias init_ = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.init_;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update").length > 0) alias update = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.update;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.defaultStringWidth = MyFontProcessor.defaultStringWidth(font, 2);
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void init_()
    {
    }
    

    override void update()
    {
        this.baseRefreshHelperCharArray = GameStatisticsFactory.getInstance().to2DCharArray();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.RED);
        wchar[] charArray;
        wchar[] charArray2;
        int size2;
        int size3;
        int size = cast(int) this.baseRefreshHelperCharArray.length - 2;
        for (int index = size; index >= 0; index -= 2) {
            charArray = this.baseRefreshHelperCharArray[index];
            charArray2 = this.baseRefreshHelperCharArray[index + 1];
            size2 = cast(int) charArray.length;
            size3 = cast(int) charArray2.length;
            graphics.drawChars(charArray, 0, size2, 0, this.yArray[index], 0);
            graphics.drawChars(charArray2, 0, size3, size2 * this.defaultStringWidth, this.yArray[index + 1], 0);
        }
    }
}

