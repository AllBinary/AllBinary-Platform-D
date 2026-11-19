// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABCustomItem;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Screen;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;

class ABCustomItem : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Screen = javax_microedition_lcdui_Screen.Screen;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private static __gshared JObject jcell_NULL_CUSTOM_ITEM;
    static ref JObject NULL_CUSTOM_ITEM() { jclinit(); return jcell_NULL_CUSTOM_ITEM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CUSTOM_ITEM = NullUtil.getInstance().NULL_OBJECT;
}
    

    static ABCustomItem getNullInstance()
    {
        if (ABCustomItem.NULL_CUSTOM_ITEM is NullUtil.getInstance().NULL_OBJECT) {
            ABCustomItem.NULL_CUSTOM_ITEM = new ABCustomItem(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return jcast!(ABCustomItem)(ABCustomItem.NULL_CUSTOM_ITEM);
    }
    

    this(string label, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
    }
    

    void setOwner(Screen owner)
    {
    }
    

    void paintXY(Graphics graphics, int x, int y)
    {
    }
    

    void paintUnselected(Graphics graphics, int x, int y)
    {
    }
    

    bool isFocusable()
    {
        return false;
    }
    

    string getLabel()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
    

    void setLabel(string label)
    {
    }
    

    int getHeight()
    {
        return 0;
    }
    

    void setHeight(int height)
    {
    }
    

    float getValue()
    {
        return 0.0f;
    }
    

    void setValue(float value)
    {
    }
    

    int getMinimumWidth()
    {
        return 0;
    }
    

    int getMinimumHeight()
    {
        return 0;
    }
    

    void preMeasurement(Graphics graphics)
    {
    }
}

