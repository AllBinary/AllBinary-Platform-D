// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABTextItem;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_CustomCustomItem;
static import org_allbinary_graphics_form_item_ABCustomItemInterface;
static import org_allbinary_graphics_form_item_ABStringComponent;

class ABTextItem : org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, org_allbinary_graphics_form_item_ABCustomItemInterface.ABCustomItemInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias CustomCustomItem = org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem;
    alias ABCustomItemInterface = org_allbinary_graphics_form_item_ABCustomItemInterface.ABCustomItemInterface;
    alias ABStringComponent = org_allbinary_graphics_form_item_ABStringComponent.ABStringComponent;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "paintUnselected") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "paintUnselected").length > 0) alias paintUnselected = org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem.paintUnselected;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "getMinimumWidth") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "getMinimumWidth").length > 0) alias getMinimumWidth = org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem.getMinimumWidth;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "getMinimumHeight") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "getMinimumHeight").length > 0) alias getMinimumHeight = org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem.getMinimumHeight;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "getLabel") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "getLabel").length > 0) alias getLabel = org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem.getLabel;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "paintXY") && __traits(getOverloads, org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem, "paintXY").length > 0) alias paintXY = org_allbinary_graphics_form_item_CustomCustomItem.CustomCustomItem.paintXY;
    

    this(string label, int layout, string altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(label, backgroundBasicColor, foregroundBasicColor);
    }
    

    void keyPressed(int keyCode)
    {
    }
    

    override void paintUnselected(Graphics graphics, int x, int y)
    {
    }
    

    ABStringComponent getLabelStringComponent()
    {
        return ABStringComponent.NULL_STRING_COMPONENT;
    }
    

    override int getMinimumWidth()
    {
        return super.getMinimumWidth();
    }
    

    override int getMinimumHeight()
    {
        return super.getMinimumHeight();
    }
    

    override string getLabel()
    {
        return super.getLabel();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        super.paintXY(graphics, x, y);
    }
}

