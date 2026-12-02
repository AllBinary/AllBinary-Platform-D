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
module org_allbinary_animation_text_TextAnimation;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_graphics_font_MyFontProcessor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_font_UpdateMyFontProcessor;
static import org_allbinary_graphics_threed_SWTJOGLProcessor;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_animation_text_TextChangeListener;

class TextAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias MyFontProcessor = org_allbinary_graphics_font_MyFontProcessor.MyFontProcessor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias UpdateMyFontProcessor = org_allbinary_graphics_font_UpdateMyFontProcessor.UpdateMyFontProcessor;
    alias SWTJOGLProcessor = org_allbinary_graphics_threed_SWTJOGLProcessor.SWTJOGLProcessor;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias TextChangeListener = org_allbinary_animation_text_TextChangeListener.TextChangeListener;
    private MyFontProcessor updateMyFontProcessor;
    MyFontProcessor myFontProcessor;
    string[] textArrayP;
    private int anchor;
    private int fontHeight = 0;
    private int offsetY = 0;
    private TextChangeListener textChangeListener;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TextAnimation()
{
    this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
    this.myFontProcessor = this.updateMyFontProcessor;
    this.textArrayP = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
    this.anchor = Anchor.TOP_LEFT;
    this.textChangeListener = TextChangeListener.getInstance();
}
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    

    this(string text, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.jfields_TextAnimation();
        this.setText(text);
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        int adjustedFontHeight = jdoubleToInt(-(cast(double) (this.fontHeight) * 2.00));
        this.offsetY = (SWTJOGLProcessor.getInstance().isJOGL() ? adjustedFontHeight : 0);
        this.textChangeListener.onMeasure();
        this.textChangeListener = TextChangeListener.getInstance();
        this.myFontProcessor = MyFontProcessor.getInstance();
    }
    

    override void nextFrame()
    {
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.myFontProcessor.process(graphics);
        this.paintXYNoUpdate(graphics, x, y);
    }
    

    void paintXYNoUpdate(Graphics graphics, int x, int y)
    {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        int size = cast(int) this.textArrayP.length;
        for (int index = 0; index < size; index++) {
            graphics.drawString(this.textArrayP[index], x, y + this.offsetY + (index * this.fontHeight), this.anchor);
        }
    }
    

    void setTextWithOnMeasure(string text, TextChangeListener textChangeListener)
    {
        this.setText(text);
        this.textChangeListener = textChangeListener;
    }
    

    void setText(string text)
    {
        BasicArrayList list = new BasicArrayListD();
        if (jlength(text) > 0) {
            int index = 0;
            int startIndex = 0;
            int endIndex = 0;
            while (index >= 0) {
                startIndex = index;
                index = jstring_indexOf(text, cast(wchar) '\n', startIndex);
                endIndex = index;
                if (index < 0) {
                    endIndex = jlength(text);
                }
                list.add(jbox(jstring_substring(text, startIndex, endIndex)));
                if (index < 0) {
                    break;
                }
                index++;
            }
        }
        if (list.size() > 0) {
            string[] textArray = new string[](list.size());
            int size = list.size();
            for (int index = 0; index < size; index++) {
                textArray[index] = jstringOf(list.get(index));
            }
            this.textArrayP = textArray;
        } else {
            this.textArrayP = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
        }
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    string[] getTextArray()
    {
        return this.textArrayP;
    }
    

    int getFontHeight()
    {
        return this.fontHeight;
    }
}

