// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABCustomGaugeItem;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_graphics_form_item_ABCustomItem;

class ABCustomGaugeItem : org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    private static __gshared ABCustomGaugeItem jcell_NULL_GAUGE_ITEM;
    static ref ABCustomGaugeItem NULL_GAUGE_ITEM() { jclinit(); return jcell_NULL_GAUGE_ITEM; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_GAUGE_ITEM = new ABCustomGaugeItem(StringUtil.getInstance().EMPTY_STRING, 1, 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
}
    

    this(string label, int maxValue, int initialValue, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(label, backgroundBasicColor, foregroundBasicColor);
    }
}

