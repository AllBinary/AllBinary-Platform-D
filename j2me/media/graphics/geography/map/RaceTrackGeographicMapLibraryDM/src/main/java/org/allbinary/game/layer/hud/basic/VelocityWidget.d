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
module org_allbinary_game_layer_hud_basic_VelocityWidget;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_opengles_OpenGLFeatureUtil;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_logic_math_MathUtil;
static import org_allbinary_logic_math_PrimitiveLongSingleton;
static import org_allbinary_logic_math_PrimitiveLongUtil;

class VelocityWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias OpenGLFeatureUtil = org_allbinary_graphics_opengles_OpenGLFeatureUtil.OpenGLFeatureUtil;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias MathUtil = org_allbinary_logic_math_MathUtil.MathUtil;
    alias PrimitiveLongSingleton = org_allbinary_logic_math_PrimitiveLongSingleton.PrimitiveLongSingleton;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    private wchar[] KILOMETERS_PER_HOUR_STR;
    private int totalChars;
    private int velocity;
    private int maxVelocity;
    private wchar[] string_;
    private int totalDigits = 1;
    private int powerOfTenVelocity;
    private PrimitiveLongUtil primitiveLongUtil;
    private int offset = 0;
    private int offset2 = 0;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_VelocityWidget()
{
    this.KILOMETERS_PER_HOUR_STR = jtyped(cast(wchar[])[cast(wchar) ' ', cast(wchar) 'k', cast(wchar) 'm', cast(wchar) '/', cast(wchar) 'h']);
    this.totalChars = cast(int) this.KILOMETERS_PER_HOUR_STR.length;
    this.string_ = PrimitiveLongSingleton.getInstance().ZERO;
}
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_graphics_hud_BasicHud.BasicHud.updateMeasurement;
    

    this(int powerOfTenVelocity, int location, int direction, BasicColor basicColor)
    {
        super(location, direction, 2, basicColor);
        this.jfields_VelocityWidget();
        this.powerOfTenVelocity = powerOfTenVelocity;
        this.maxVelocity = powerOfTenVelocity;
        this.velocity = 0;
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(powerOfTenVelocity);
        this.updateMaxHeight = 14;
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * (5 + MathUtil.getInstance().getTotalDigits(this.powerOfTenVelocity) + 1);
        super.updateMeasurement(graphics);
        this.offset = MyFontProcessor.defaultStringWidth(font, this.primitiveLongUtil.getMaxDigits()) + MyFontProcessor.defaultStringWidth(font, 2);
        this.offset2 = this.offset - MyFontProcessor.defaultStringWidth(font, this.totalDigits) - MyFontProcessor.defaultStringWidth(font, 2);
    }
    

    int get()
    {
        return this.velocity;
    }
    

    void add(int value)
    {
        this.set(this.velocity + value);
    }
    

    void set(int value)
    {
        int lastVelocity = this.velocity;
        this.velocity = value;
        if (this.velocity > this.maxVelocity) {
            this.velocity = 0;
        }
        if (lastVelocity != this.velocity) {
            this.string_ = this.primitiveLongUtil.getCharArray(this.velocity * 18);
            if (OpenGLFeatureUtil.getInstance().isAnyThreed()) {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits() + 1;
            } else {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
            }
            this.myFontProcessor = this.updateMyFontProcessor;
        }
    }
    

    void reduce(int value)
    {
        this.set(this.velocity - value);
    }
    

    void paint(Graphics graphics)
    {
        super.paintDXY(graphics, this.string_, 0, this.totalDigits, this.KILOMETERS_PER_HOUR_STR, 0, this.totalChars, this.offset2, this.offset);
    }
}

