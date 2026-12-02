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
module org_allbinary_animation_IndexedAnimationBehavior;

import jall;
static import org_allbinary_animation_AnimationBehavior;

class IndexedAnimationBehavior : org_allbinary_animation_AnimationBehavior.AnimationBehavior
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    long frameDelayTime;
    int loopTotal;
    long elapsedTime;
    int loopIndex;
    static if (__traits(hasMember, org_allbinary_animation_AnimationBehavior.AnimationBehavior, "reset") && __traits(getOverloads, org_allbinary_animation_AnimationBehavior.AnimationBehavior, "reset").length > 0) alias reset = org_allbinary_animation_AnimationBehavior.AnimationBehavior.reset;
    

    this(int loopTotal, long frameDelayTime)
    {
        this.loopTotal = loopTotal;
        this.frameDelayTime = frameDelayTime;
    }
    

    override void reset()
    {
        this.loopIndex = 0;
    }
}

