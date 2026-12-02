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
module org_allbinary_game_layer_hud_basic_PositionWidget;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_graphics_hud_BasicHud;
static import org_allbinary_graphics_color_BasicColor;

//super.paint(graphics, positionString, currentPostString, offset2, offset);
class PositionWidget : org_allbinary_game_graphics_hud_BasicHud.BasicHud
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicHud = org_allbinary_game_graphics_hud_BasicHud.BasicHud;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    private int position;
    private string positionString;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PositionWidget()
{
    this.positionString = StringUtil.getInstance().EMPTY_STRING;
}
    static if (__traits(hasMember, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "toString") && __traits(getOverloads, org_allbinary_game_graphics_hud_BasicHud.BasicHud, "toString").length > 0) alias toString = org_allbinary_game_graphics_hud_BasicHud.BasicHud.toString;
    

    this(int position, int location, int direction, BasicColor basicColor)
    {
        super(location, direction, 2, basicColor);
        this.jfields_PositionWidget();
        this.updateMaxHeight = 10;
        this.updateMaxWidth = 40;
    }
    

    int get()
    {
        return this.position;
    }
    

    void set(int position)
    {
        this.position = position;
        this.positionString = PositionWidget.toString(this.get());
    }
    

    void paint(Graphics graphics)
    {
        super.paintString(graphics, this.positionString);
    }
    

    static string toString(int position)
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(Integer.toString(position));
        if (position == 1) {
            stringBuffer.append("st");
        } else if (position == 2) {
            stringBuffer.append("nd");
        } else if (position == 3) {
            stringBuffer.append("rd");
        } else {
            stringBuffer.append("th");
        }
        return jstr(stringBuffer);
    }
}

