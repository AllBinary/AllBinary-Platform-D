/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_text_CustomTextBoxIndexedAnimation;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_game_input_event_RawKeyEventListener;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_font_UpdateMyFontInterface;
static import org_allbinary_graphics_form_item_CustomTextBox;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_animation_text_TextInterface;
static import org_allbinary_animation_text_TextChangeListener;

class CustomTextBoxIndexedAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener, org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface, org_allbinary_animation_text_TextInterface.TextInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias RawKeyEventListener = org_allbinary_game_input_event_RawKeyEventListener.RawKeyEventListener;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias UpdateMyFontInterface = org_allbinary_graphics_font_UpdateMyFontInterface.UpdateMyFontInterface;
    alias CustomTextBox = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias TextInterface = org_allbinary_animation_text_TextInterface.TextInterface;
    alias TextChangeListener = org_allbinary_animation_text_TextChangeListener.TextChangeListener;
    private CustomTextBox customTextBox;
    private string lastText;
    bool hasChanged = true;
    private TextChangeListener textChangeListener;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomTextBoxIndexedAnimation()
{
    this.lastText = StringUtil.getInstance().INIT_STRING;
    this.textChangeListener = TextChangeListener.getInstance();
}
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBasicColorP").length > 0) alias setBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBackgroundBasicColorP") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setBackgroundBasicColorP").length > 0) alias setBackgroundBasicColorP = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setBackgroundBasicColorP;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintThreedXYZ;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getWidth") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getWidth").length > 0) alias getWidth = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getWidth;
    

    this(CustomTextBox customTextBox)
    {
        super(AnimationBehavior.getInstance());
        this.jfields_CustomTextBoxIndexedAnimation();
        this.customTextBox = customTextBox;
    }
    

    override void setBasicColorP(BasicColor basicColor)
    {
        this.customTextBox.getTextFieldItem().setForegroundBasicColorP(basicColor);
    }
    

    override void setBackgroundBasicColorP(BasicColor basicColor)
    {
        this.customTextBox.getTextFieldItem().setBackgroundBasicColorP(basicColor);
    }
    

    void setTextWithOnMeasure(string text, TextChangeListener textChangeListener)
    {
        this.setText(text);
        this.textChangeListener = textChangeListener;
    }
    

    void updateMeasurement(Graphics graphics)
    {
        Font font = graphics.getFont();
        this.textChangeListener.onMeasure();
        this.textChangeListener = TextChangeListener.getInstance();
    }
    

    void setText(string text)
    {
        if (this.lastText != text) {
            this.hasChanged = true;
            this.lastText = text;
            this.customTextBox.getTextFieldItem().setString(text);
        }
    }
    

    string getText()
    {
        return this.customTextBox.getTextFieldItem().getString();
    }
    

    void onEventRaw(int keyCode, int deviceId, bool repeated)
    {
        this.customTextBox.onEventRaw(keyCode, deviceId, repeated);
    }
    

    int getFontHeight()
    {
        return this.customTextBox.getTextFieldItem().getFontHeight();
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        this.customTextBox.paintXY(graphics, x, y);
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }
    

    override int getWidth()
    {
        return super.getWidth();
    }
}

