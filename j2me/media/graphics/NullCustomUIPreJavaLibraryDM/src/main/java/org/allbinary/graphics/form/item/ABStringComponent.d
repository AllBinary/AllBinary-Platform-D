// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABStringComponent;

import jall;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;

class ABStringComponent : JObjectBase
{
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    private static __gshared ABStringComponent jcell_NULL_STRING_COMPONENT;
    static ref ABStringComponent NULL_STRING_COMPONENT() { jclinit(); return jcell_NULL_STRING_COMPONENT; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_STRING_COMPONENT = new ABStringComponent(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
}
    

    BasicColor getBackgroundBasicColor()
    {
        return BasicColorFactory.getInstance().WHITE;
    }
    

    this(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
    }
    

    BasicColor getForegroundBasicColor()
    {
        return BasicColorFactory.getInstance().WHITE;
    }
    

    void setForegroundBasicColor(BasicColor foregroundBasicColor)
    {
    }
}

