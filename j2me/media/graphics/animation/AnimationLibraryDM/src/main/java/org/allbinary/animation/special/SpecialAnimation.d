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
module org_allbinary_animation_special_SpecialAnimation;

import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_IndexedAnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimationInterface;

class SpecialAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation, org_allbinary_animation_special_SpecialAnimationInterface.SpecialAnimationInterface
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    alias SpecialAnimationInterface = org_allbinary_animation_special_SpecialAnimationInterface.SpecialAnimationInterface;
    private static __gshared SpecialAnimation jcell_NULL_SPECIAL_ANIMATION;
    private static ref SpecialAnimation NULL_SPECIAL_ANIMATION() { jclinit(); return jcell_NULL_SPECIAL_ANIMATION; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_SPECIAL_ANIMATION = new SpecialAnimation(new IndexedAnimationBehavior(1, 250));
}
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    

    static SpecialAnimation getInstance()
    {
        return SpecialAnimation.NULL_SPECIAL_ANIMATION;
    }
    

    this(AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
    }
    

    override void nextFrame()
    {
        IndexedAnimationBehavior indexedAnimationBehavior = (jcast!(IndexedAnimationBehavior)(this.animationBehaviorP));
        indexedAnimationBehavior.loopIndex++;
    }
    

    void setLastFrame()
    {
    }
    

    bool isComplete()
    {
        return false;
    }
    

    void open()
    {
    }
    

    void close()
    {
    }
    

    void process()
    {
    }
}

