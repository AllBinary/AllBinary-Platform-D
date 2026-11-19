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
module org_allbinary_graphics_draw_CanvasDrawLineString;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_draw_DrawStringUtil;

class CanvasDrawLineString : JObjectBase, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias DrawStringUtil = org_allbinary_graphics_draw_DrawStringUtil.DrawStringUtil;
    private DrawStringUtil drawStringUtil;
    private MyFontProcessor myFontProcessor;
    private int x;
    private int y;
    private int fontHeight = 0;
    private static __gshared CanvasDrawLineString jcell_NULL_CANVAS_DRAW_LINE_STRING;
    static ref CanvasDrawLineString NULL_CANVAS_DRAW_LINE_STRING() { jclinit(); return jcell_NULL_CANVAS_DRAW_LINE_STRING; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_CANVAS_DRAW_LINE_STRING = new CanvasDrawLineString(0, 0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CanvasDrawLineString()
{
    this.drawStringUtil = DrawStringUtil.getInstance();
    this.myFontProcessor = new UpdateMyFontProcessor(this);
}
    

    this(int x, int y)
    {
        this.jfields_CanvasDrawLineString();
        this.x = x;
        this.y = y;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void paint(Graphics graphics, string string_, int line)
    {
        this.myFontProcessor.process(graphics);
        this.drawStringUtil.drawCenterString(graphics, string_, 0, jlength(string_), this.x, this.y + (line * this.fontHeight));
    }
}

