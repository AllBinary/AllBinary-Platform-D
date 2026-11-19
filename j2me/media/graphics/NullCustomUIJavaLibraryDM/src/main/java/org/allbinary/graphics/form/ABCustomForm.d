// Generated Code Do Not Modify
module org_allbinary_graphics_form_ABCustomForm;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_ABCustomItem;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_graphics_form_CustomScreen;

class ABCustomForm : org_allbinary_graphics_form_CustomScreen.CustomScreen
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias CustomScreen = org_allbinary_graphics_form_CustomScreen.CustomScreen;
    LogUtil logUtil;
    CommonStrings commonStrings;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ABCustomForm()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(string title, ABCustomItem[] items, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        this.jfields_ABCustomForm();
    }
    

    ABCustomItem[] getAllitems()
    {
        return new ABCustomItem[](0);
    }
    

    int size()
    {
        return 0;
    }
    

    void setSelectedIndex(int index)
    {
    }
    

    int getSelectedIndex()
    {
        return 0;
    }
    

    void deleteAll()
    {
    }
    

    void delete_(int itemNum)
    {
    }
    

    int append(ABCustomItem item)
    {
        return -1;
    }
    

    void insert(int itemNum, ABCustomItem item)
    {
    }
    

    void set(int itemNum, ABCustomItem item)
    {
    }
    

    ABCustomItem get(int itemNum)
    {
        return ABCustomItem.getNullInstance();
    }
    

    int getWidth()
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void paint(Graphics graphics)
    {
    }
    

    string getTitle()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
}

