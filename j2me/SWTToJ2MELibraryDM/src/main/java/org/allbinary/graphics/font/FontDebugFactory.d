/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_graphics_font_FontDebugFactory;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;

class FontDebugFactory : JObjectBase
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    private static __gshared FontDebugFactory jcell_instance;
    private static ref FontDebugFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FontDebugFactory();
}
    

    static FontDebugFactory getInstance()
    {
        return FontDebugFactory.instance;
    }
    

    void setFont(Font font, Graphics graphics)
    {
        graphics.setFont(font);
    }
}

