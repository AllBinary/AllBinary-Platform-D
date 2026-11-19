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
module org_allbinary_animation_image_ImageAnimationSingletonInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_SingletonAnimationInterfaceFactory;
static import org_allbinary_image_AnimationFrameToImageUtil;
static import org_allbinary_animation_image_ImageAnimation;

class ImageAnimationSingletonInterfaceFactory : org_allbinary_animation_SingletonAnimationInterfaceFactory.SingletonAnimationInterfaceFactory
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SingletonAnimationInterfaceFactory = org_allbinary_animation_SingletonAnimationInterfaceFactory.SingletonAnimationInterfaceFactory;
    alias AnimationFrameToImageUtil = org_allbinary_image_AnimationFrameToImageUtil.AnimationFrameToImageUtil;
    alias ImageAnimation = org_allbinary_animation_image_ImageAnimation.ImageAnimation;
    

    this(Animation animationInterface, int width, int height)
    {
        super(new ImageAnimation(AnimationFrameToImageUtil.getInstance().getInstanceWH(width, height, animationInterface), AnimationBehavior.getInstance()));
    }
}

