// Generated Code Do Not Modify
module org_allbinary_animation_NullIndexedAnimation;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_AnimationBehavior;

class NullIndexedAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getAnimationSize;
    

    this(AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
    }
    

    override int getAnimationSize()
    {
        return 0;
    }
}

