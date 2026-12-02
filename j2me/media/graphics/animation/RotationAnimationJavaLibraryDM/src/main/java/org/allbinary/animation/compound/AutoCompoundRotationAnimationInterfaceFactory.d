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
module org_allbinary_animation_compound_AutoCompoundRotationAnimationInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_compound_CompoundAnimationInterfaceFactory;
static import org_allbinary_animation_compound_AutoCompoundRotationAnimation;

class AutoCompoundRotationAnimationInterfaceFactory : org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias CompoundAnimationInterfaceFactory = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory;
    alias AutoCompoundRotationAnimation = org_allbinary_animation_compound_AutoCompoundRotationAnimation.AutoCompoundRotationAnimation;
    static if (__traits(hasMember, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createArray") && __traits(getOverloads, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createArray").length > 0) alias createArray = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory.createArray;
    static if (__traits(hasMember, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createAnimation") && __traits(getOverloads, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createAnimation").length > 0) alias createAnimation = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory.createAnimation;
    

    this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
    }
    

    override Animation[] createArray(int size)
    {
        return new RotationAnimation[](size);
    }
    

    override Animation createAnimation(Animation[] animationInterfaceArray)
    {
        return new AutoCompoundRotationAnimation(jarrayOf!(RotationAnimation[])(animationInterfaceArray), this.animationBehaviorFactory.getOrCreateInstance());
    }
}

