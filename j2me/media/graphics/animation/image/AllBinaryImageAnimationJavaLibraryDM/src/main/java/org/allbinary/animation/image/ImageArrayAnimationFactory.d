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
module org_allbinary_animation_image_ImageArrayAnimationFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_image_ImageArrayAnimation;
static import org_allbinary_animation_image_AdjustedImageArrayAnimation;

class ImageArrayAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias ImageArrayAnimation = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation;
    alias AdjustedImageArrayAnimation = org_allbinary_animation_image_AdjustedImageArrayAnimation.AdjustedImageArrayAnimation;
    private int dx = 0;
    private int dy = 0;
    private Image[] imageArray;
    private AnimationBehaviorFactory animationBehaviorFactory;
    

    this(Image[] imageArray, int dx, int dy, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.imageArray = imageArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.dx = dx;
        this.dy = dy;
    }
    

    Animation getInstance(int instanceId)
    {
        if (this.dx != 0 || this.dy != 0) {
            return new AdjustedImageArrayAnimation(this.imageArray, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance());
        } else {
            return new ImageArrayAnimation(this.imageArray, AnimationBehavior.getInstance());
        }
        return null;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

