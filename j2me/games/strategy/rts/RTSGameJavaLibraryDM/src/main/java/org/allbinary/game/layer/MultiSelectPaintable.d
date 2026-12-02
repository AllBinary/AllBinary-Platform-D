/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
module org_allbinary_game_layer_MultiSelectPaintable;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_layer_SelectionHudPaintable;
static import org_allbinary_game_layer_RTSLayer;

class MultiSelectPaintable : org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias SelectionHudPaintable = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable;
    alias RTSLayer = org_allbinary_game_layer_RTSLayer.RTSLayer;
    private BasicArrayList rootNameList;
    private wchar[] totalCharArray;
    private string rootNamesString;
    private string TOTAL = "Total Selected: ";
    private int backgroundColor;
    private int totalWidth;
    private int textLine2Y;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_MultiSelectPaintable()
{
    this.rootNameList = new BasicArrayListD();
    this.totalCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY;
    this.rootNamesString = StringUtil.getInstance().EMPTY_STRING;
    this.backgroundColor = BasicColorFactory.getInstance().GREY.intValue();
}
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "updateMeasurement").length > 0) alias updateMeasurement = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.updateMeasurement;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "update") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "update").length > 0) alias update = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.update;
    static if (__traits(hasMember, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint") && __traits(getOverloads, org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable, "paint").length > 0) alias paint = org_allbinary_game_layer_SelectionHudPaintable.SelectionHudPaintable.paint;
    

    this()
    {
        this.jfields_MultiSelectPaintable();
    }
    

    override void updateMeasurement(Graphics graphics)
    {
        super.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.totalWidth = font.stringWidth(this.TOTAL);
        this.textLine2Y = (this.y + font.getHeight());
    }
    

    void update(BasicArrayList list)
    {
        this.clear();
        int size = list.size();
        this.totalCharArray = this.getPrimitiveLongUtil().getCharArray(size);
        for (int index = list.size() - 1; index >= 0; index--) {
            RTSLayer rtsLayer = jcast!(RTSLayer)(list.get(index));
            if (!this.rootNameList.contains(jbox(rtsLayer.getRootName()))) {
                this.rootNameList.add(jbox(rtsLayer.getRootName()));
            }
        }
        string COMMA_SEP = CommonSeps.getInstance().COMMA_SEP;
        StringMaker stringBuffer = new StringMaker();
        for (int index = this.rootNameList.size() - 1; index >= 0; index--) {
            string rootName = jstringOf(this.rootNameList.get(index));
            stringBuffer.append(rootName);
            if (index != 0) {
                stringBuffer.append(COMMA_SEP);
            }
        }
        this.rootNamesString = jstr(stringBuffer);
    }
    

    private void clear()
    {
        this.rootNameList.clear();
    }
    

    override void paint(Graphics graphics)
    {
        graphics.setColor(this.backgroundColor);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.TOTAL, this.textX, this.y, 0);
        graphics.drawChars(this.totalCharArray, 0, this.getPrimitiveLongUtil().getCurrentTotalDigits(), this.textX + this.totalWidth, this.y, 0);
        graphics.drawString(this.rootNamesString, this.textX, this.textLine2Y, 0);
    }
}

