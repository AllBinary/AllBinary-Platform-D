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
module org_allbinary_game_ag_layer_hud_basic_level_LevelHudWidget;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_paint_PaintableInterface;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_math_PrimitiveLongUtil;

class LevelHudWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud, org_allbinary_graphics_paint_PaintableInterface.PaintableInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias PaintableInterface = org_allbinary_graphics_paint_PaintableInterface.PaintableInterface;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PrimitiveLongUtil = org_allbinary_logic_math_PrimitiveLongUtil.PrimitiveLongUtil;
    private int level;
    private int maxlevel;
    private wchar[] levelString;
    private wchar[] levelNumberCharArray;
    private int levelNumberTotalDigits;
    private int offset;
    private PrimitiveLongUtil primitiveLongUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LevelHudWidget()
{
    this.levelNumberCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_graphics_hud_BasicHud.BasicHud.updateMeasurement;
    

    static LevelHudWidget createHud(int maxlevel, int location, int direction)
    {
        return new LevelHudWidget(maxlevel, location, direction);
    }
    

    this(int maxlevel, int location, int direction)
    {
        super(location, direction, 2, BasicColorFactory.getInstance().GREY);
        this.jfields_LevelHudWidget();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(1000);
        string LEVEL = "Lv ";
        this.levelString = jstring_toCharArray(LEVEL);
        this.maxlevel = maxlevel;
        this.level = maxlevel;
        this.update();
        this.updateMaxHeight = 14;
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.updateMaxWidth = font.getSize() * 4;
        this.offset = font.charsWidth(this.levelString, 0, cast(int) this.levelString.length) + font.getSize();
        super.updateMeasurement(graphics);
    }
    

    private void update()
    {
        this.levelNumberCharArray = this.primitiveLongUtil.getCharArray(this.level);
        this.levelNumberTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
    }
    

    void setLevel(int level)
    {
        this.level = level;
        this.update();
    }
    

    void nextLevel()
    {
        this.level++;
        this.update();
    }
    

    void previousLevel()
    {
        this.level--;
        if (this.level < 0) {
            this.level = 0;
        }
        this.update();
    }
    

    bool isComplete()
    {
        if (this.level <= this.maxlevel) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    void paint(Graphics graphics)
    {
        super.paintDX(graphics, this.levelString, 0, cast(int) this.levelString.length, this.levelNumberCharArray, 0, this.levelNumberTotalDigits, this.offset);
    }
    

    void paintThreed(Graphics graphics)
    {
    }
}

