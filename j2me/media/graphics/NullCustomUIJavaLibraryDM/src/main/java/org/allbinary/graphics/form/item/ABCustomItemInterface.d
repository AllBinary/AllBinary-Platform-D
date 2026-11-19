// Generated Code Do Not Modify
module org_allbinary_graphics_form_item_ABCustomItemInterface;

import jall;
static import javax_microedition_lcdui_Graphics;

interface ABCustomItemInterface : JObject
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    int getMinimumWidth();
    int getMinimumHeight();
    string getLabel();
    void paintXY(Graphics graphics, int x, int y);
    void paintUnselected(Graphics graphics, int x, int y);
}

