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
module org_allbinary_animation_compound_SimultaneousCompoundIndexAnimationInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_compound_SimultaneousCompoundIndexAnimation;

class SimultaneousCompoundIndexAnimationInterfaceFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias SimultaneousCompoundIndexAnimation = org_allbinary_animation_compound_SimultaneousCompoundIndexAnimation.SimultaneousCompoundIndexAnimation;
    private AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray;
    private AnimationBehaviorFactory animationBehaviorFactory;
    

    this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
    }
    

    Animation getInstance(int instanceId)
    {
        int size = cast(int) this.basicAnimationInterfaceFactoryInterfaceArray.length;
        IndexedAnimation[] animationInterfaceArray = new IndexedAnimation[](size);
        for (int index = 0; index < size; index++) {
            animationInterfaceArray[index] = jcast!(IndexedAnimation)(this.basicAnimationInterfaceFactoryInterfaceArray[index].getInstance(instanceId));
        }
        return this.getOrCreate(animationInterfaceArray);
    }
    

    Animation getOrCreate(IndexedAnimation[] animationInterfaceArray)
    {
        return new SimultaneousCompoundIndexAnimation(animationInterfaceArray, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    AnimationInterfaceFactoryInterface[] getBasicAnimationInterfaceFactoryInterfaceArray()
    {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

