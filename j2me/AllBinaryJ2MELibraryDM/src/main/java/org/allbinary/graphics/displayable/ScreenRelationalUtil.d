// Generated Code Do Not Modify
module org_allbinary_graphics_displayable_ScreenRelationalUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;

class ScreenRelationalUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    private static __gshared ScreenRelationalUtil jcell_instance;
    private static ref ScreenRelationalUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ScreenRelationalUtil();
}
    

    static ScreenRelationalUtil getInstance()
    {
        return ScreenRelationalUtil.instance;
    }
    

    float getScaleImage(Image image)
    {
        return this.getScaleWH(image.getWidth(), image.getHeight());
    }
    

    float getScaleWH(int aWidth, int aHeight)
    {
        return this.getScaleWHA(aWidth, aHeight, 20);
    }
    

    float getScaleWHA(int aWidth, int aHeight, int add)
    {
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        int[] last = displayInfoSingleton.getLast();
        float width = cast(float) (last[displayInfoSingleton.WIDTH]);
        float height = cast(float) (last[displayInfoSingleton.HEIGHT]);
        float largestSize = width;
        if (largestSize < height) {
            largestSize = height;
        }
        float scale = (largestSize) / cast(float) (aWidth);
        return scale;
    }
    

    int getScaledHeight(int aWidth, int aHeight)
    {
        return jdoubleToInt((this.getScaleWH(aWidth, aHeight) * cast(float) (aHeight)));
    }
    

    int getScaledHeightAdd(int aWidth, int aHeight, int add)
    {
        return jdoubleToInt((this.getScaleWHA(aWidth, aHeight, add) * cast(float) (aHeight)));
    }
}

