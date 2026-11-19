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
module org_allbinary_animation_compound_CompoundAnimationInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_media_ScaleProperties;

class CompoundAnimationInterfaceFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArrayP;
    AnimationBehaviorFactory animationBehaviorFactory;
    

    this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
    {
        this.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
    }
    

    Animation getInstance(int instanceId)
    {
        int size = cast(int) this.basicAnimationInterfaceFactoryInterfaceArrayP.length;
        Animation[] animationInterfaceArray = this.createArray(size);
        for (int index = 0; index < size; index++) {
            animationInterfaceArray[index] = this.basicAnimationInterfaceFactoryInterfaceArrayP[index].getInstance(instanceId);
        }
        return this.createAnimation(animationInterfaceArray);
    }
    

    Animation[] createArray(int size)
    {
        return NullAnimationFactory.getFactoryInstance().EMPTY_ARRAY;
    }
    

    Animation createAnimation(Animation[] animationInterfaceArray)
    {
        return NullAnimationFactory.getFactoryInstance().getInstance(0);
    }
    

    AnimationInterfaceFactoryInterface[] getBasicAnimationInterfaceFactoryInterfaceArray()
    {
        return this.basicAnimationInterfaceFactoryInterfaceArrayP;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
        int size = cast(int) this.basicAnimationInterfaceFactoryInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.basicAnimationInterfaceFactoryInterfaceArrayP[index].setInitialScale(scaleProperties);
        }
    }
}

