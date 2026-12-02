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
module org_allbinary_animation_image_ImageArrayRotationAnimationCacheable;

import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_util_cache_CacheableInterface;
static import org_allbinary_animation_image_AdjustedImageArrayRotationAnimation;
static import org_allbinary_animation_image_ImageArrayRotationAnimationInfo;

class ImageArrayRotationAnimationCacheable : org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation, org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    alias AdjustedImageArrayRotationAnimation = org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation;
    alias ImageArrayRotationAnimationInfo = org_allbinary_animation_image_ImageArrayRotationAnimationInfo.ImageArrayRotationAnimationInfo;
    static if (__traits(hasMember, org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation, "toString") && __traits(getOverloads, org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation, "toString").length > 0) alias toString = org_allbinary_animation_image_AdjustedImageArrayRotationAnimation.AdjustedImageArrayRotationAnimation.toString;
    

    this(JObject anyType, AnimationBehavior animationBehavior)
    {
        super((jcast!(ImageArrayRotationAnimationInfo)(anyType)).getImageArray(), (jcast!(ImageArrayRotationAnimationInfo)(anyType)).getAngleInfoP(), (jcast!(ImageArrayRotationAnimationInfo)(anyType)).getTotalAngle(), (jcast!(ImageArrayRotationAnimationInfo)(anyType)).getDx(), (jcast!(ImageArrayRotationAnimationInfo)(anyType)).getDy(), animationBehavior);
    }
    

    JObject getKey()
    {
        return jboxAny(NullUtil.getInstance().NULL_OBJECT);
    }
    

    override string toString()
    {
        return StringUtil.getInstance().EMPTY_STRING;
    }
}

