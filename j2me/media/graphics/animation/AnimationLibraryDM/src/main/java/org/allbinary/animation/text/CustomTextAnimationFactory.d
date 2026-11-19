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
module org_allbinary_animation_text_CustomTextAnimationFactory;

import jall;
static import javax_microedition_lcdui_Font;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_text_CustomTextAnimation;
static import org_allbinary_animation_text_AdjustCustomTextAnimation;

class CustomTextAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias CustomTextAnimation = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation;
    alias AdjustCustomTextAnimation = org_allbinary_animation_text_AdjustCustomTextAnimation.AdjustCustomTextAnimation;
    LogUtil logUtil;
    private AnimationBehaviorFactory animationBehaviorFactory;
    BasicColor basicColor;
    private string text;
    private int initScaleHeight;
    int dx = 0;
    int dy = 0;
    Font font;
    ScaleProperties scaleProperties;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_CustomTextAnimationFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.basicColor = BasicColorFactory.getInstance().BLACK;
}
    

    static CustomTextAnimationFactory createDXY(string text, int fontSize, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        CustomTextAnimationFactory customTextAnimationFactory = new CustomTextAnimationFactory(text, fontSize, animationBehaviorFactory);
        customTextAnimationFactory.dx = dx;
        customTextAnimationFactory.dy = dy;
        return customTextAnimationFactory;
    }
    

    this(string text, int fontSize, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.jfields_CustomTextAnimationFactory();
        this.scaleProperties = new ScaleProperties();
        this.text = text;
        this.scaleProperties.scaleHeight = fontSize - (fontSize / 4);
        this.initScaleHeight = this.scaleProperties.scaleHeight;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, this.initScaleHeight);
    }
    

    Animation getInstance(int instanceId)
    {
        CustomTextAnimation customTextAnimation;
        if (this.dx != 0 || this.dy != 0) {
            customTextAnimation = new AdjustCustomTextAnimation(this.text, this.scaleProperties.scaleHeight, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            customTextAnimation = new CustomTextAnimation(this.text, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
        }
        customTextAnimation.setBasicColorP(this.basicColor);
        return customTextAnimation;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
    

    int getWidth()
    {
        return this.font.stringWidth(this.text);
    }
    

    int getHeight()
    {
        return this.font.getHeight();
    }
}

