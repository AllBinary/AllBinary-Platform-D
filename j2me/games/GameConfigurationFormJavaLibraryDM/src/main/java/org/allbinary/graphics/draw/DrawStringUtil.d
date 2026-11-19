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
module org_allbinary_graphics_draw_DrawStringUtil;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;

class DrawStringUtil : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private string EMPTY_STRING;
    private int anchor;
    private static __gshared DrawStringUtil jcell_instance;
    private static ref DrawStringUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DrawStringUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DrawStringUtil()
{
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
    this.anchor = Anchor.TOP_LEFT;
}

this()
{
    this.jfields_DrawStringUtil();
}
    

    static DrawStringUtil getInstance()
    {
        return DrawStringUtil.instance;
    }
    

    void drawCenterString(Graphics graphics, string string_, int offset, int length, int x, int y)
    {
        int width = (graphics.getFont().substringWidth(string_, offset, length) >> 1);
        try {
            graphics.drawSubstring(string_, offset, length, x - width, y, this.anchor);
        } catch (JException e) {
            PreLogUtil.put(jstr(new StringMaker().append("Exception: stringLength: ").appendint(jlength(string_)).append(" offset: ").appendint(offset).append(" currentLength: ").appendint(length)), this, "drawCenterString");
        }
    }
    

    void drawCenterStrings(Graphics graphics, string[] stringArray, int maxWidth, int charHeight, int x, int y)
    {
        int extraLines = 0;
        for (int index = 0; index < cast(int) stringArray.length; index++) {
            string string_ = stringArray[index];
            if (string_ != this.EMPTY_STRING) {
                int width = graphics.getFont().stringWidth(string_);
                int minTotalLines = 1;
                if (width > maxWidth) {
                    minTotalLines = (width / maxWidth) + 1;
                }
                int linePortion = jlength(string_) / minTotalLines;
                int offset = 0;
                int currentLength = linePortion;
                int size = jlength(string_);
                while (offset < size) {
                    if (offset + currentLength > size) {
                        currentLength = size - offset;
                    }
                    if (offset + currentLength != size) {
                        while (currentLength > 0 && jstring_charAt(stringArray[index], offset + currentLength) != cast(wchar) ' ') {
                            currentLength--;
                        }
                        if (currentLength <= 4) {
                            currentLength = linePortion;
                        }
                    }
                    this.drawCenterString(graphics, string_, offset, currentLength, x, y + ((index + extraLines++) * charHeight));
                    offset = offset + currentLength;
                    currentLength = linePortion;
                }
                extraLines--;
            }
        }
    }
}

