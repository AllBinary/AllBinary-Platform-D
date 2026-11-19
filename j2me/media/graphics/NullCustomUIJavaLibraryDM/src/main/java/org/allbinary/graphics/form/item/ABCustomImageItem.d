// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABCustomImageItem;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_form_item_ABCustomItem;

class ABCustomImageItem : org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias ABCustomItem = org_allbinary_graphics_form_item_ABCustomItem.ABCustomItem;
    int yOffset = 0;
    

    this(string label, Image image, int layout, string altText, BasicColor basicColor, int yOffset)
    {
        super(label, basicColor, basicColor);
    }
    

    Image getImage()
    {
        return NullImage.NULL_IMAGE;
    }
}

