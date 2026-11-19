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
module org_allbinary_animation_text_CustomTextBoxIndexedAnimationFactory;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_lcdui_TextField;
static import org_allbinary_graphics_form_item_CustomTextBox;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_game_canvas_ABToGBUtil;
static import org_allbinary_game_displayable_canvas_AllBinaryGameCanvas;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_text_CustomTextBox2;
static import org_allbinary_animation_text_CustomTextBoxIndexedAnimation;

class CustomTextBoxIndexedAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias TextField = javax_microedition_lcdui_TextField.TextField;
    alias CustomTextBox = org_allbinary_graphics_form_item_CustomTextBox.CustomTextBox;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ABToGBUtil = org_allbinary_game_canvas_ABToGBUtil.ABToGBUtil;
    alias AllBinaryGameCanvas = org_allbinary_game_displayable_canvas_AllBinaryGameCanvas.AllBinaryGameCanvas;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias CustomTextBox2 = org_allbinary_animation_text_CustomTextBox2.CustomTextBox2;
    alias CustomTextBoxIndexedAnimation = org_allbinary_animation_text_CustomTextBoxIndexedAnimation.CustomTextBoxIndexedAnimation;
    LogUtil logUtil;
    ScaleProperties scaleProperties;
    private int maxLength;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomTextBoxIndexedAnimationFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(int fontSize, int maxLength)
    {
        this.jfields_CustomTextBoxIndexedAnimationFactory();
        this.scaleProperties = new ScaleProperties();
        this.scaleProperties.scaleHeight = fontSize;
        this.maxLength = maxLength;
    }
    

    Animation getInstance(int instanceId)
    {
        ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        AllBinaryGameCanvas abCanvas = jcast!(AllBinaryGameCanvas)(abToGBUtil.abCanvas);
        Font font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, this.scaleProperties.scaleHeight);
        CustomTextBox customTextBox = new CustomTextBox2(abCanvas.getCustomCommandListener(), StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, this.maxLength, TextField.ANY, font, abCanvas.getLayerManager().getBackgroundBasicColor(), abCanvas.getLayerManager().getForegroundBasicColor());
        return new CustomTextBoxIndexedAnimation(customTextBox);
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
        int fontSize = this.scaleProperties.scaleHeight;
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.scaleHeight < 6) {
            this.scaleProperties.scaleHeight = fontSize;
        }
    }
}

