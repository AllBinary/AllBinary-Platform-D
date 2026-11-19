// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_CustomCustomItem;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_form_item_ABCustomItem;

class CustomCustomItem : org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomCustomItem()
{
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
}
    

    this(string label, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
    {
        super(label, backgroundBasicColor, foregroundBasicColor);
        this.jfields_CustomCustomItem();
    }
    

    void updateMeasurement(Graphics graphics)
    {
    }
}

