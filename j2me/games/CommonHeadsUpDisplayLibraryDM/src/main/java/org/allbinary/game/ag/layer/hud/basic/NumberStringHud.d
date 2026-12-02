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
module org_allbinary_game_ag_layer_hud_basic_NumberStringHud;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_game_graphics_hud_BasicHudFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_logic_math_PrimitiveLongSingleton;
static import org_allbinary_logic_math_PrimitiveLongUtil;

class NumberStringHud : org_allbinary_game_graphics_hud_BasicHud.BasicHud, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicHudFactory = org_allbinary_game_graphics_hud_BasicHudFactory.BasicHudFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias PrimitiveLongSingleton = org_allbinary_logic_math_PrimitiveLongSingleton.PrimitiveLongSingleton;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    private PrimitiveLongUtil primitiveLongUtil;
    private string prependString;
    private wchar[] PREPEND_STRING;
    private int value;
    private int max;
    private int offset;
    private wchar[] valueString;
    private int valueTotalDigits;
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_graphics_hud_BasicHud.BasicHud.updateMeasurement;
    

    this(string prependString, int max, int location, int direction, int bufferZone, BasicColor basicColor)
    {
        super(location, direction, bufferZone, basicColor);
        this.prependString = prependString;
        this.PREPEND_STRING = jstring_toCharArray(prependString);
        this.valueString = PrimitiveLongSingleton.getInstance().NUMBER_CHAR_ARRAYS[0];
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(max + 1);
        this.max = max;
        this.value = 0;
        if (direction == 0) {
            throw jthrowable(new JRuntimeException(BasicHudFactory.getInstance().DIRECTION_EXCEPTION));
        }
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.offset = font.stringWidth(this.prependString) + MyFontProcessor.defaultCharWidth(font);
        super.updateMeasurement(graphics);
    }
    

    int get()
    {
        return this.value;
    }
    

    void add(int value)
    {
        this.set(this.value + value);
    }
    

    void set(int value)
    {
        this.value = value;
        if (this.value > this.max) {
            this.value = 0;
        }
        this.valueString = this.primitiveLongUtil.getCharArray(this.value);
        this.valueTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
    }
    

    void reduce(int value)
    {
        this.set(this.value - value);
    }
    

    void paint(Graphics graphics)
    {
        super.paintDX(graphics, this.PREPEND_STRING, 0, cast(int) this.PREPEND_STRING.length, this.valueString, 0, this.valueTotalDigits, this.offset);
    }
    

    void paintXY(Graphics graphics, int x, int y)
    {
        this.myFontProcessor.process(graphics);
        wchar[] charArray = this.PREPEND_STRING;
        int len = cast(int) this.PREPEND_STRING.length;
        wchar[] charArray2 = this.valueString;
        int len2 = this.valueTotalDigits;
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        graphics.drawChars(charArray, 0, len, x, y, 0);
        graphics.drawChars(charArray2, 0, len2, x - this.offset, y, 0);
    }
    

    void paintThreed(Graphics graphics)
    {
    }
}

