/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_animation_IndexedAnimationBehaviorFactory;

import jall;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_IndexedAnimationBehavior;
static import org_allbinary_animation_AnimationBehavior;

class IndexedAnimationBehaviorFactory : org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory
{
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    long frameDelayTime;
    int loopTotal;
    static if (__traits(hasMember, org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory, "getOrCreateInstance") && __traits(getOverloads, org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory, "getOrCreateInstance").length > 0) alias getOrCreateInstance = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory.getOrCreateInstance;
    

    this(int loopTotal, long frameDelayTime)
    {
        this.loopTotal = loopTotal;
        this.frameDelayTime = frameDelayTime;
    }
    

    override AnimationBehavior getOrCreateInstance()
    {
        return new IndexedAnimationBehavior(this.loopTotal, this.frameDelayTime);
    }
}

