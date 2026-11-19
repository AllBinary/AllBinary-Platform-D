/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
module org_allbinary_graphics_font_MyFontProcessor;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;

class MyFontProcessor : JObjectBase
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    private static __gshared MyFontProcessor jcell_instance;
    private static ref MyFontProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new MyFontProcessor();
}
    

    static int defaultCharWidth(Font font)
    {
        return font.charWidth(cast(wchar) 'C');
    }
    

    static int defaultStringWidth(Font font, int size)
    {
        return MyFontProcessor.defaultCharWidth(font) * size;
    }
    

    static MyFontProcessor getInstance()
    {
        return MyFontProcessor.instance;
    }
    

    void process(Graphics graphics)
    {
    }
}

