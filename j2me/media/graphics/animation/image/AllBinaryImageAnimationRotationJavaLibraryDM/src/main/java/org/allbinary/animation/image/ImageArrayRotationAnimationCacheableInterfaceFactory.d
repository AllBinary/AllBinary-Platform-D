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
module org_allbinary_animation_image_ImageArrayRotationAnimationCacheableInterfaceFactory;

import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_logic_util_cache_CacheableInterface;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_animation_image_ImageArrayRotationAnimationCacheable;

class ImageArrayRotationAnimationCacheableInterfaceFactory : JObjectBase, org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias ImageArrayRotationAnimationCacheable = org_allbinary_animation_image_ImageArrayRotationAnimationCacheable.ImageArrayRotationAnimationCacheable;
    

    CacheableInterface getInstance(JObject key)
    {
        return new ImageArrayRotationAnimationCacheable(key, AnimationBehavior.getInstance());
    }
}

