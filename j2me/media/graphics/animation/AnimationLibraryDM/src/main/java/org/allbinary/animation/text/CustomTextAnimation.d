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
module org_allbinary_animation_text_CustomTextAnimation;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_graphics_font_FontDebugFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_animation_text_TextAnimation;
static import org_allbinary_animation_text_TextInterface;
static import org_allbinary_animation_text_TextChangeListener;

class CustomTextAnimation : org_allbinary_animation_text_TextAnimation.TextAnimation, org_allbinary_animation_text_TextInterface.TextInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias FontDebugFactory = org_allbinary_graphics_font_FontDebugFactory.FontDebugFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias TextAnimation = org_allbinary_animation_text_TextAnimation.TextAnimation;
    alias TextInterface = org_allbinary_animation_text_TextInterface.TextInterface;
    alias TextChangeListener = org_allbinary_animation_text_TextChangeListener.TextChangeListener;
    FontDebugFactory fontDebugFactory;
    int fontSize;
    Font font;
    private string lastText;
    bool hasChanged = true;
    private int textWidth;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomTextAnimation()
{
    this.fontDebugFactory = FontDebugFactory.getInstance();
    this.lastText = StringUtil.getInstance().INIT_STRING;
}
    static if (__traits(hasMember, org_allbinary_animation_text_TextAnimation.TextAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_text_TextAnimation.TextAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_text_TextAnimation.TextAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_text_TextAnimation.TextAnimation, "setScale") && __traits(getOverloads, org_allbinary_animation_text_TextAnimation.TextAnimation, "setScale").length > 0) alias setScale = org_allbinary_animation_text_TextAnimation.TextAnimation.setScale;
    static if (__traits(hasMember, org_allbinary_animation_text_TextAnimation.TextAnimation, "setTextWithOnMeasure") && __traits(getOverloads, org_allbinary_animation_text_TextAnimation.TextAnimation, "setTextWithOnMeasure").length > 0) alias setTextWithOnMeasure = org_allbinary_animation_text_TextAnimation.TextAnimation.setTextWithOnMeasure;
    static if (__traits(hasMember, org_allbinary_animation_text_TextAnimation.TextAnimation, "setText") && __traits(getOverloads, org_allbinary_animation_text_TextAnimation.TextAnimation, "setText").length > 0) alias setText = org_allbinary_animation_text_TextAnimation.TextAnimation.setText;
    static if (__traits(hasMember, org_allbinary_animation_text_TextAnimation.TextAnimation, "getWidth") && __traits(getOverloads, org_allbinary_animation_text_TextAnimation.TextAnimation, "getWidth").length > 0) alias getWidth = org_allbinary_animation_text_TextAnimation.TextAnimation.getWidth;
    static if (__traits(hasMember, org_allbinary_animation_text_TextAnimation.TextAnimation, "getFontHeight") && __traits(getOverloads, org_allbinary_animation_text_TextAnimation.TextAnimation, "getFontHeight").length > 0) alias getFontHeight = org_allbinary_animation_text_TextAnimation.TextAnimation.getFontHeight;
    

    this(string text, int fontSize, AnimationBehavior animationBehavior)
    {
        super(text, animationBehavior);
        this.jfields_CustomTextAnimation();
        this.fontSize = fontSize;
        this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, fontSize);
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.myFontProcessor.process(graphics);
        Font existingFont = graphics.getFont();
        this.fontDebugFactory.setFont(this.font, graphics);
        super.paintXYNoUpdate(graphics, x, y);
        this.fontDebugFactory.setFont(existingFont, graphics);
    }
    

    override void setScale(float scaleX, float scaleY)
    {
        if (scaleX != scaleY) {
            throw jthrowable(new JRuntimeException());
        }
        this.hasChanged = true;
        this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, jdoubleToInt((cast(float) (this.fontSize) * scaleX)));
    }
    

    override void setTextWithOnMeasure(string text, TextChangeListener textChangeListener)
    {
        super.setTextWithOnMeasure(text, textChangeListener);
    }
    

    override void setText(string text)
    {
        if (this.lastText != text) {
            this.hasChanged = true;
            this.lastText = text;
            super.setText(text);
        }
    }
    

    string getText()
    {
        return this.lastText;
    }
    

    override int getWidth()
    {
        if (this.hasChanged) {
            this.textWidth = this.font.stringWidth(this.textArrayP[0]);
            this.hasChanged = false;
        }
        return this.textWidth;
    }
    

    override int getFontHeight()
    {
        return this.font.getHeight();
    }
}

