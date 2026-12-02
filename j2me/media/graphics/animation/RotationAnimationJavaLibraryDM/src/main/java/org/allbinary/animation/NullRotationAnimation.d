// Generated Code Do Not Modify
module org_allbinary_animation_NullRotationAnimation;

import jall;
static import org_allbinary_math_AngleFactory;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_util_CircularIndexUtil;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_animation_AnimationBehavior;

class NullRotationAnimation : org_allbinary_animation_RotationAnimation.RotationAnimation
{
    alias AngleFactory = org_allbinary_math_AngleFactory.AngleFactory;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    static if (__traits(hasMember, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize") && __traits(getOverloads, org_allbinary_animation_RotationAnimation.RotationAnimation, "getAnimationSize").length > 0) alias getAnimationSize = org_allbinary_animation_RotationAnimation.RotationAnimation.getAnimationSize;
    

    static NullRotationAnimation createTotalAngle(AngleInfo angleInfo, short totalAngle, AnimationBehavior animationBehavior)
    {
        return new NullRotationAnimation(angleInfo, CircularIndexUtil.createInstance(totalAngle / angleInfo.getAngleIncrementInfo().getAngleIncrement()), animationBehavior);
    }
    

    static NullRotationAnimation createQuarter(AnimationBehavior animationBehavior)
    {
        return new NullRotationAnimation(AngleInfo.getInstance(AngleFactory.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance(4), animationBehavior);
    }
    

    this(AngleInfo angleInfo, CircularIndexUtil circularIndexUtil, AnimationBehavior animationBehavior)
    {
        super(angleInfo, circularIndexUtil, animationBehavior);
    }
    

    override int getAnimationSize()
    {
        return 0;
    }
}

