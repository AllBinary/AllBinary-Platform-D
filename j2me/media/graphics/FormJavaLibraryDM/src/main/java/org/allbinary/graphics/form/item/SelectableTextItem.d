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
module org_allbinary_graphics_form_item_SelectableTextItem;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_ABTextItem;
static import org_allbinary_graphics_form_item_ABStringComponent;

class SelectableTextItem : org_allbinary_graphics_form_item_ABTextItem.ABTextItem
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ABTextItem = org_allbinary_graphics_form_item_ABTextItem.ABTextItem;
    alias ABStringComponent = org_allbinary_graphics_form_item_ABStringComponent.ABStringComponent;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "isFocusable") && __traits(getOverloads, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "isFocusable").length > 0) alias isFocusable = org_allbinary_graphics_form_item_ABTextItem.ABTextItem.isFocusable;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "paintXY") && __traits(getOverloads, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "paintXY").length > 0) alias paintXY = org_allbinary_graphics_form_item_ABTextItem.ABTextItem.paintXY;
    

    this(string label, int layout, string altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(label, layout, altText, backgroundBasicColor, foregroundBasicColor);
    }
    

    override bool isFocusable()
    {
        return true;
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.myFontProcessor.process(graphics);
        ABStringComponent stringComponent = this.getLabelStringComponent();
        if (stringComponent !is null) {
            graphics.setColor(stringComponent.getForegroundBasicColor().intValue());
        }
        graphics.drawString(this.getLabel(), x + 2, y, 0);
    }
}

