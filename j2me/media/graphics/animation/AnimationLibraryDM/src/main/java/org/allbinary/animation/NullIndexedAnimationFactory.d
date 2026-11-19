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
module org_allbinary_animation_NullIndexedAnimationFactory;

import jall;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullIndexedAnimationInner;
static import org_allbinary_animation_Animation;

class NullIndexedAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullIndexedAnimationInner = org_allbinary_animation_NullIndexedAnimationInner.NullIndexedAnimationInner;
    alias Animation = org_allbinary_animation_Animation.Animation;
    private Animation NULL_ANIMATION;
    private static __gshared IndexedAnimation[] jcell_NULL_INDEXED_ANIMATION_ARRAY;
    static ref IndexedAnimation[] NULL_INDEXED_ANIMATION_ARRAY() { jclinit(); return jcell_NULL_INDEXED_ANIMATION_ARRAY; }
    private static __gshared NullIndexedAnimationFactory jcell_NULL_INDEXED_ANIMATION_FACTORY;
    private static ref NullIndexedAnimationFactory NULL_INDEXED_ANIMATION_FACTORY() { jclinit(); return jcell_NULL_INDEXED_ANIMATION_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_INDEXED_ANIMATION_ARRAY = new IndexedAnimation[](0);
    jcell_NULL_INDEXED_ANIMATION_FACTORY = new NullIndexedAnimationFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_NullIndexedAnimationFactory()
{
    this.NULL_ANIMATION = new NullIndexedAnimationInner();
}
    

    this()
    {
        this.jfields_NullIndexedAnimationFactory();
    }
    

    static NullIndexedAnimationFactory getFactoryInstance()
    {
        return NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY;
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

