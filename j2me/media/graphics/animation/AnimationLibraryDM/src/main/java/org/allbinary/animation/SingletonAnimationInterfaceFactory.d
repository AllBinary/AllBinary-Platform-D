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
module org_allbinary_animation_SingletonAnimationInterfaceFactory;

import jall;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_Animation;

class SingletonAnimationInterfaceFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private Animation animationInterface;
    

    this(Animation animationInterface)
    {
        this.animationInterface = animationInterface;
    }
    

    Animation getInstance(int instanceId)
    {
        return this.animationInterface;
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.animationInterface;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

