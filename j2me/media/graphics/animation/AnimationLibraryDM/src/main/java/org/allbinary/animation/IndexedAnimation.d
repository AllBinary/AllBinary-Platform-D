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
module org_allbinary_animation_IndexedAnimation;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_IndexedAnimationInterface;
static import org_allbinary_animation_AnimationBehavior;

class IndexedAnimation : org_allbinary_animation_Animation.Animation, org_allbinary_animation_IndexedAnimationInterface.IndexedAnimationInterface
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias IndexedAnimationInterface = org_allbinary_animation_IndexedAnimationInterface.IndexedAnimationInterface;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    LogUtil logUtil;
    CommonStrings commonStrings;
    AnimationBehavior animationBehaviorP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_IndexedAnimation()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}
    

    this(AnimationBehavior animationBehavior)
    {
        this.jfields_IndexedAnimation();
        this.animationBehaviorP = animationBehavior;
    }
    

    AnimationBehavior getAnimationBehavior()
    {
        return this.animationBehaviorP;
    }
    

    void reset()
    {
        this.animationBehaviorP.reset();
        this.setFrame(0);
    }
    

    void setFrame(int index)
    {
    }
    

    int getFrame()
    {
        return 0;
    }
    

    int getAnimationSize()
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    int getSize()
    {
        return 0;
    }
    

    void previousFrame()
    {
    }
    

    bool isLastFrame()
    {
        if (this.getFrame() == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void setSequence(int[] sequence)
    {
    }
    

    int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    void setState(IndexedAnimation indexedAnimation)
    {
        this.setFrame(indexedAnimation.getFrame());
        this.setDx(indexedAnimation.getDx());
        this.setDy(indexedAnimation.getDy());
    }
    

    int getWidth()
    {
        return 0;
    }
    

    int getHeight()
    {
        return 0;
    }
}

