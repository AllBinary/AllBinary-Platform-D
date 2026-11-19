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
module org_allbinary_graphics_draw_KeyValueDrawString;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_logic_string_StringUtil;

class KeyValueDrawString : JObjectBase, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private MyFontProcessor myFontProcessor;
    private string LABEL;
    private int labelX;
    private int valueX;
    private string value;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_KeyValueDrawString()
{
    this.myFontProcessor = new UpdateMyFontProcessor(this);
    this.value = StringUtil.getInstance().EMPTY_STRING;
}
    

    this(string label, int x)
    {
        this.jfields_KeyValueDrawString();
        this.LABEL = label;
        this.labelX = x;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        int labelWidth = graphics.getFont().stringWidth(this.LABEL) - jlength(this.LABEL);
        this.valueX = labelWidth + this.labelX;
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    void paint(Graphics graphics, int y)
    {
        this.myFontProcessor.process(graphics);
        graphics.drawString(this.LABEL, this.labelX, y, 0);
        graphics.drawString(this.value, this.valueX, y, 0);
    }
    

    void update(string value)
    {
        this.value = value;
    }
}

