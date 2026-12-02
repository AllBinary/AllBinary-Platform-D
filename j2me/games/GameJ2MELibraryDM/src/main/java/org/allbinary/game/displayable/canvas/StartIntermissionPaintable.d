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
module org_allbinary_game_displayable_canvas_StartIntermissionPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_font_FontDebugFactory;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_paint_InitUpdatePaintable;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;

class StartIntermissionPaintable : org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias FontDebugFactory = org_allbinary_graphics_font_FontDebugFactory.FontDebugFactory;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias InitUpdatePaintable = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    FontDebugFactory fontDebugFactory;
    BasicColorSetUtil basicSetColorUtil;
    AllBinaryGameCanvas gameCanvas;
    string[] stringArray;
    int fontSize;
    Font font;
    int[] lastWidth;
    private MyFontProcessor updateMyFontProcessor;
    private MyFontProcessor myFontProcessor;
    private BasicColor basicColor;
    private int color;
    int[] lineYOffsetArray;
    private bool hasChanged = true;
    private int anchor;
    int fontHeightP;
    private string BEGIN_LEVEL = "Begin Level ";
    private string EMPTY_STRING;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_StartIntermissionPaintable()
{
    this.fontDebugFactory = FontDebugFactory.getInstance();
    this.basicSetColorUtil = BasicColorSetUtil.getInstance();
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.basicColor = BasicColorFactory.getInstance().BLACK;
    this.lineYOffsetArray = NullUtil.getInstance().NULL_INT_ARRAY;
    this.anchor = Anchor.TOP_LEFT;
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
}
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "paint").length > 0) alias paint = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.paint;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "update").length > 0) alias update = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.update;
    static if (__traits(hasMember, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "setBasicColorP") && __traits(getOverloads, org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_graphics_paint_InitUpdatePaintable.InitUpdatePaintable.setBasicColorP;
    

    this(AllBinaryGameCanvas gameCanvas, string[] stringArray, BasicColor basicColor, Font font)
    {
        this.jfields_StartIntermissionPaintable();
        this.gameCanvas = gameCanvas;
        this.stringArray = stringArray;
        this.lastWidth = new int[](cast(int) this.stringArray.length);
        this.setBasicColorP(basicColor);
        this.color = basicColor.intValue();
        this.fontSize = font.getSize();
        this.font = font;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeightP = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void paint(Graphics graphics)
    {
        this.myFontProcessor.process(graphics);
        Font existingFont = graphics.getFont();
        this.fontDebugFactory.setFont(this.font, graphics);
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.basicColor, this.color);
        int beginWidth;
        for (int index = cast(int) this.lineYOffsetArray.length - 1; index >= 0; index--) {
            if (this.hasChanged) {
                this.lastWidth[index] = (graphics.getFont().stringWidth(this.stringArray[index]) >> 1);
            }
            beginWidth = this.lastWidth[index];
            graphics.drawString(this.stringArray[index], displayInfo.getLastHalfWidth() - beginWidth, displayInfo.getLastHalfHeight() - this.lineYOffsetArray[index], this.anchor);
        }
        this.hasChanged = false;
        this.fontDebugFactory.setFont(existingFont, graphics);
    }
    

    override void update()
    {
        int level = this.gameCanvas.getLayerManager().getGameInfo().getCurrentLevel();
        this.stringArray[0] = jstr(new StringMaker().append(this.BEGIN_LEVEL).appendint(level));
        for (int index = cast(int) this.stringArray.length - 1; index >= 1; index--) {
            this.stringArray[index] = this.EMPTY_STRING;
        }
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.basicColor = basicColor;
    }
    

    BasicColor getBasicColorP()
    {
        return this.basicColor;
    }
}

