// Generated Code Do Not Modify
module org_allbinary_graphics_font_FontDebugBase;

import jall;
static import javax_microedition_lcdui_Font;
static import org_allbinary_logic_string_StringMaker;

//OpenGLESBaseJ2MEJavaLibrary
class FontDebugBase : JObjectBase
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    string SET_FONT = "setFont";
    private static __gshared FontDebugBase jcell_instanceBase;
    private static ref FontDebugBase instanceBase() { jclinit(); return jcell_instanceBase; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceBase = new FontDebugBase();
}
    

    static FontDebugBase getInstance()
    {
        return FontDebugBase.instanceBase;
    }
    

    void debugMetrics(Font currentFont, float convertedTextSize, JObject displayMetrics, StringMaker stringBuffer)
    {
    }
    

    void debugDpi(int densityDpi, StringMaker stringBuffer)
    {
    }
    

    void debugDimension(Font currentFont, float convertedTextSize, int longestDimensionTotalPixels, StringMaker stringBuffer)
    {
    }
}

