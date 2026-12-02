// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABTextFieldItem;

import jall;
static import javax_microedition_lcdui_Canvas;
static import javax_microedition_lcdui_Font;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_visitor_Visitor;
static import org_allbinary_graphics_form_item_ABTextItem;

class ABTextFieldItem : org_allbinary_graphics_form_item_ABTextItem.ABTextItem
{
    alias Canvas = javax_microedition_lcdui_Canvas.Canvas;
    alias Font = javax_microedition_lcdui_Font.Font;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias Visitor = org_allbinary_logic_util_visitor_Visitor.Visitor;
    alias ABTextItem = org_allbinary_graphics_form_item_ABTextItem.ABTextItem;
    private Font font;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "getLabel") && __traits(getOverloads, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "getLabel").length > 0) alias getLabel = org_allbinary_graphics_form_item_ABTextItem.ABTextItem.getLabel;
    static if (__traits(hasMember, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "setLabel") && __traits(getOverloads, org_allbinary_graphics_form_item_ABTextItem.ABTextItem, "setLabel").length > 0) alias setLabel = org_allbinary_graphics_form_item_ABTextItem.ABTextItem.setLabel;
    

    this(Canvas canvas, Visitor visitor, string label, string value, int maxSize, int layout, string altText, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(label, layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.font = font;
    }
    

    override string getLabel()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    override void setLabel(string label)
    {
    }
    

    string getString()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    void setString(string string_)
    {
    }
    

    void setFocus(bool state)
    {
    }
    

    int getFontHeight()
    {
        return this.font.getHeight();
    }
    

    void setBackgroundBasicColorP(BasicColor basicColor)
    {
    }
    

    void setForegroundBasicColorP(BasicColor basicColor)
    {
    }
}

