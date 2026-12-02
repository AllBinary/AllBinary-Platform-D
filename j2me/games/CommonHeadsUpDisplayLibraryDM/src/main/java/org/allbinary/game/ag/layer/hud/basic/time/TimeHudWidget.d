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
module org_allbinary_game_ag_layer_hud_basic_time_TimeHudWidget;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_logic_math_PrimitiveLongSingleton;
static import org_allbinary_game_ag_layer_hud_basic_time_HudTimer;

class TimeHudWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias PrimitiveLongSingleton = org_allbinary_logic_math_PrimitiveLongSingleton.PrimitiveLongSingleton;
    alias HudTimer = org_allbinary_game_ag_layer_hud_basic_time_HudTimer.HudTimer;
    private string TIME_STRING = "Time ";
    private wchar[] TIME_CHAR_ARRAY;
    private int offset;
    private wchar[] string_;
    private int totalDigits = 1;
    private HudTimer timer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TimeHudWidget()
{
    this.TIME_CHAR_ARRAY = jtyped(cast(wchar[])[cast(wchar) 'T', cast(wchar) 'i', cast(wchar) 'm', cast(wchar) 'e', cast(wchar) ' ']);
    this.string_ = PrimitiveLongSingleton.getInstance().ZERO;
}
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_graphics_hud_BasicHud.BasicHud.updateMeasurement;
    

    static TimeHudWidget getInstance(int location, int direction, BasicColor basicColor, HudTimer timer)
    {
        return new TimeHudWidget(location, direction, 2, basicColor, timer);
    }
    

    this(int location, int direction, int bufferZone, BasicColor basicColor, HudTimer timer)
    {
        super(location, direction, bufferZone, basicColor);
        this.jfields_TimeHudWidget();
        this.timer = timer;
        this.set();
        this.updateMaxHeight = 14;
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * 5;
        this.offset = font.stringWidth(this.TIME_STRING) + MyFontProcessor.defaultStringWidth(font, 3);
        super.updateMeasurement(graphics);
    }
    

    void update()
    {
        this.timer.update();
        this.set();
    }
    

    private void set()
    {
        this.string_ = this.timer.getTimeChars();
        this.totalDigits = this.timer.getCurrentTotalDigits();
    }
    

    HudTimer getTimer()
    {
        return this.timer;
    }
    

    void paint(Graphics graphics)
    {
        super.paintDX(graphics, this.TIME_CHAR_ARRAY, 0, cast(int) this.TIME_CHAR_ARRAY.length, this.string_, 0, this.totalDigits, this.offset);
    }
}

