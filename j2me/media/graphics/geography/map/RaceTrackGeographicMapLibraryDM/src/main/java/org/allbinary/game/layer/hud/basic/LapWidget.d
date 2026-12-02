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
module org_allbinary_game_layer_hud_basic_LapWidget;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_game_layer_hud_LapInfo;
static import org_allbinary_graphics_color_BasicColor;

class LapWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias LapInfo = org_allbinary_game_layer_hud_LapInfo.LapInfo;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private string LAP_STR = "Lap ";
    private string OF_STR = " of ";
    private string string_;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LapWidget()
{
    this.string_ = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(int location, int direction, BasicColor basicColor)
    {
        super(location, direction, 2, basicColor);
        this.jfields_LapWidget();
        this.updateMaxHeight = 15;
        this.updateMaxWidth = 40;
    }
    

    void update(LapInfo lapInfo)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.LAP_STR);
        stringBuffer.appendint(lapInfo.getCurrentLap());
        stringBuffer.append(this.OF_STR);
        stringBuffer.appendint(lapInfo.getTotalLaps());
        this.string_ = jstr(stringBuffer);
    }
    

    void paint(Graphics graphics)
    {
        super.paintString(graphics, this.string_);
    }
}

