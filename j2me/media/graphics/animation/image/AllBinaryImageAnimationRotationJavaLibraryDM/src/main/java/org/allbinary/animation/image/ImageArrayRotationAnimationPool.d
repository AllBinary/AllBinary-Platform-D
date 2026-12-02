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
module org_allbinary_animation_image_ImageArrayRotationAnimationPool;

import jall;
static import org_allbinary_logic_util_cache_BasicArrayListResetablePool;
static import org_allbinary_logic_util_cache_CacheableInterface;
static import org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface;
static import org_allbinary_logic_util_cache_PoolInterface;
static import org_allbinary_animation_image_ImageArrayRotationAnimationCacheableInterfaceFactory;
static import org_allbinary_animation_image_ImageArrayRotationAnimationInfo;
static import org_allbinary_animation_image_ImageArrayRotationAnimationCacheable;

class ImageArrayRotationAnimationPool : org_allbinary_logic_util_cache_BasicArrayListResetablePool.BasicArrayListResetablePool
{
    alias BasicArrayListResetablePool = org_allbinary_logic_util_cache_BasicArrayListResetablePool.BasicArrayListResetablePool;
    alias CacheableInterface = org_allbinary_logic_util_cache_CacheableInterface.CacheableInterface;
    alias CacheableInterfaceFactoryInterface = org_allbinary_logic_util_cache_CacheableInterfaceFactoryInterface.CacheableInterfaceFactoryInterface;
    alias PoolInterface = org_allbinary_logic_util_cache_PoolInterface.PoolInterface;
    alias ImageArrayRotationAnimationCacheableInterfaceFactory = org_allbinary_animation_image_ImageArrayRotationAnimationCacheableInterfaceFactory.ImageArrayRotationAnimationCacheableInterfaceFactory;
    alias ImageArrayRotationAnimationInfo = org_allbinary_animation_image_ImageArrayRotationAnimationInfo.ImageArrayRotationAnimationInfo;
    alias ImageArrayRotationAnimationCacheable = org_allbinary_animation_image_ImageArrayRotationAnimationCacheable.ImageArrayRotationAnimationCacheable;
    private static __gshared PoolInterface jcell_IMAGE_ROTATION_ANIMATION_POOL;
    private static ref PoolInterface IMAGE_ROTATION_ANIMATION_POOL() { jclinit(); return jcell_IMAGE_ROTATION_ANIMATION_POOL; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_IMAGE_ROTATION_ANIMATION_POOL = new ImageArrayRotationAnimationPool(new ImageArrayRotationAnimationCacheableInterfaceFactory());
}
    static if (__traits(hasMember, org_allbinary_logic_util_cache_BasicArrayListResetablePool.BasicArrayListResetablePool, "remove") && __traits(getOverloads, org_allbinary_logic_util_cache_BasicArrayListResetablePool.BasicArrayListResetablePool, "remove").length > 0) alias remove = org_allbinary_logic_util_cache_BasicArrayListResetablePool.BasicArrayListResetablePool.remove;
    

    this(CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface)
    {
        super(cacheableInterfaceFactoryInterface);
    }
    

    static PoolInterface getInstance()
    {
        return ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL;
    }
    

    override CacheableInterface remove(JObject key)
    {
        CacheableInterface cacheableInterface = jcast!(CacheableInterface)(super.remove(key));
        ImageArrayRotationAnimationInfo allBinaryImageRotationAnimationInfo = jcast!(ImageArrayRotationAnimationInfo)(key);
        ImageArrayRotationAnimationCacheable imageArrayRotationAnimationCacheable = (jcast!(ImageArrayRotationAnimationCacheable)(cacheableInterface));
        imageArrayRotationAnimationCacheable.setImageArray(allBinaryImageRotationAnimationInfo.getImageArray());
        return cacheableInterface;
    }
}

