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
module org_allbinary_animation_NullSpecialAnimationFactory;

import jall;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_Animation;

class NullSpecialAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private static __gshared NullSpecialAnimationFactory jcell_NULL_SPECIAL_ANIMATION_FACTORY;
    private static ref NullSpecialAnimationFactory NULL_SPECIAL_ANIMATION_FACTORY() { jclinit(); return jcell_NULL_SPECIAL_ANIMATION_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_SPECIAL_ANIMATION_FACTORY = new NullSpecialAnimationFactory();
}
    

    this()
    {
    }
    

    static NullSpecialAnimationFactory getFactoryInstance()
    {
        return NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY;
    }
    

    Animation getInstance(int instanceId)
    {
        return SpecialAnimation.getInstance();
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return SpecialAnimation.getInstance();
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

