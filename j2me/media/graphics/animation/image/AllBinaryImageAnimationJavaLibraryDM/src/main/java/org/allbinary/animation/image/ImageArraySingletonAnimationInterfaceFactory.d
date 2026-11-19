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
module org_allbinary_animation_image_ImageArraySingletonAnimationInterfaceFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_SingletonAnimationInterfaceFactory;
static import org_allbinary_animation_image_ImageArrayAnimation;

class ImageArraySingletonAnimationInterfaceFactory : org_allbinary_animation_SingletonAnimationInterfaceFactory.SingletonAnimationInterfaceFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SingletonAnimationInterfaceFactory = org_allbinary_animation_SingletonAnimationInterfaceFactory.SingletonAnimationInterfaceFactory;
    alias ImageArrayAnimation = org_allbinary_animation_image_ImageArrayAnimation.ImageArrayAnimation;
    

    this(Image[] imageArray)
    {
        super(new ImageArrayAnimation(imageArray, AnimationBehavior.getInstance()));
    }
}

