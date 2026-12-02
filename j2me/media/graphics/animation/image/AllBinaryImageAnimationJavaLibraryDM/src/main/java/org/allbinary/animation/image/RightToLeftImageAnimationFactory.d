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
module org_allbinary_animation_image_RightToLeftImageAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_animation_image_RightToLeftImageAnimation;
static import org_allbinary_animation_image_AdjustedRightToLeftImageAnimation;

class RightToLeftImageAnimationFactory : org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias RightToLeftImageAnimation = org_allbinary_animation_image_RightToLeftImageAnimation.RightToLeftImageAnimation;
    alias AdjustedRightToLeftImageAnimation = org_allbinary_animation_image_AdjustedRightToLeftImageAnimation.AdjustedRightToLeftImageAnimation;
    static if (__traits(hasMember, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance") && __traits(getOverloads, org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory, "getInstance").length > 0) alias getInstance = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory.getInstance;
    

    this(Image image, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(image, PrimitiveIntUtil.getArrayInstance(), image.getWidth(), image.getHeight(), dx, dy, animationBehaviorFactory);
    }
    

    override Animation getInstance(int instanceId)
    {
        Image scaledImage = this.animationFactoryImageScaleUtil.createImage(this.getImage(), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight);
        if (this.animationFactoryInitializationVisitor.dx != 0 || this.animationFactoryInitializationVisitor.dy != 0) {
            this.animationFactoryImageScaleUtil.processAdjust(this);
            return new AdjustedRightToLeftImageAnimation(scaledImage, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return new RightToLeftImageAnimation(scaledImage, this.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
}

