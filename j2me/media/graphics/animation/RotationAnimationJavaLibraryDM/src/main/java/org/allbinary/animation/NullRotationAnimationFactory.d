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
module org_allbinary_animation_NullRotationAnimationFactory;

import jall;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_NullRotationAnimation2;
static import org_allbinary_animation_Animation;

class NullRotationAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias NullRotationAnimation2 = org_allbinary_animation_NullRotationAnimation2.NullRotationAnimation2;
    alias Animation = org_allbinary_animation_Animation.Animation;
    RotationAnimation[] NULL_ROTATION_ANIMATION_ARRAY;
    private Animation NULL_ANIMATION;
    private static __gshared NullRotationAnimationFactory jcell_NULL_ROTATION_ANIMATION_FACTORY;
    private static ref NullRotationAnimationFactory NULL_ROTATION_ANIMATION_FACTORY() { jclinit(); return jcell_NULL_ROTATION_ANIMATION_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_ROTATION_ANIMATION_FACTORY = new NullRotationAnimationFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullRotationAnimationFactory()
{
    this.NULL_ROTATION_ANIMATION_ARRAY = new RotationAnimation[](0);
    this.NULL_ANIMATION = new NullRotationAnimation2();
}
    

    this()
    {
        this.jfields_NullRotationAnimationFactory();
    }
    

    static NullRotationAnimationFactory getFactoryInstance()
    {
        return NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY;
    }
    

    Animation getInstance(int instanceId)
    {
        return this.NULL_ANIMATION;
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.NULL_ANIMATION;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

