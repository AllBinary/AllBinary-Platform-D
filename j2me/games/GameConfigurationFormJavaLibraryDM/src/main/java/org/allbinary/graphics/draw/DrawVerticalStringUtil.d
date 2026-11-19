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
module org_allbinary_graphics_draw_DrawVerticalStringUtil;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_AndroidUtil;
static import org_allbinary_J2MEUtil;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_opengles_OpenGLFeatureUtil;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;

class DrawVerticalStringUtil : JObjectBase
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AndroidUtil = org_allbinary_AndroidUtil.AndroidUtil;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias OpenGLFeatureUtil = org_allbinary_graphics_opengles_OpenGLFeatureUtil.OpenGLFeatureUtil;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    private string EMPTY_STRING;
    private int anchor;
    private int charHeight;
    private int offsetY;
    private int[] offsetXArray;
    private static __gshared DrawVerticalStringUtil jcell_instance;
    private static ref DrawVerticalStringUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DrawVerticalStringUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DrawVerticalStringUtil()
{
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
    this.anchor = Anchor.TOP_LEFT;
    this.offsetXArray = NullUtil.getInstance().NULL_INT_ARRAY;
}

this()
{
    this.jfields_DrawVerticalStringUtil();
}
    

    static DrawVerticalStringUtil getInstance()
    {
        return DrawVerticalStringUtil.instance;
    }
    

    void updateMeasurement(Graphics graphics, string string_)
    {
        OpenGLFeatureUtil openGLFeatureUtil = OpenGLFeatureUtil.getInstance();
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.offsetY = 0;
        if (J2MEUtil.isHTML()) {
            this.charHeight += 1;
        } else if (openGLFeatureUtil.isAnyThreed()) {
            this.charHeight += 2;
            if (AndroidUtil.isAndroid()) {
            } else {
                this.offsetY = 2 + (this.charHeight * 2 / 3);
            }
        }
        int size = jlength(string_);
        wchar aChar;
        int[] offsetXArray = new int[](size);
        for (int index = size - 1; index >= 0; index--) {
            aChar = jstring_charAt(string_, index);
            if (openGLFeatureUtil.isAnyThreed()) {
                offsetXArray[index] = font.charWidth(aChar) / 2;
            }
        }
        this.offsetXArray = offsetXArray;
    }
    

    void paintVerticle(Graphics graphics, string string_, int x, int y, int anchor)
    {
        int size = jlength(string_);
        wchar aChar;
        for (int index = size - 1; index >= 0; index--) {
            aChar = jstring_charAt(string_, index);
            graphics.drawChar(aChar, x + this.offsetXArray[index], y + (this.charHeight * index) + this.offsetY, anchor);
        }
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
    

    void drawCenterStrings(Graphics graphics, string[] stringArray, int maxWidth, int x, int y)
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
                    this.drawCenterString(graphics, string_, offset, currentLength, x, y + ((index + extraLines++) * this.charHeight));
                    offset = offset + currentLength;
                    currentLength = linePortion;
                }
                extraLines--;
            }
        }
    }
}

