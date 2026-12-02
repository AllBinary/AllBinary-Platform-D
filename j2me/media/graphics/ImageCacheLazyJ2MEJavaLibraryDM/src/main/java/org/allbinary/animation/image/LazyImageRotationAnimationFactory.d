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
module org_allbinary_animation_image_LazyImageRotationAnimationFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_image_BaseImageAnimationFactory;
static import org_allbinary_animation_image_LazyImageRotationAnimation;

class LazyImageRotationAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias BaseImageAnimationFactory = org_allbinary_animation_image_BaseImageAnimationFactory.BaseImageAnimationFactory;
    alias LazyImageRotationAnimation = org_allbinary_animation_image_LazyImageRotationAnimation.LazyImageRotationAnimation;
    private int layoutIndex;
    private BaseImageAnimationFactory animationInterfaceFactoryInterface;
    ScaleProperties scaleProperties;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LazyImageRotationAnimationFactory()
{
    this.scaleProperties = ScaleProperties.instance;
}
    

    this(int layoutIndex, int associatedLazyAnimationId, BaseImageAnimationFactory animationInterfaceFactoryInterface)
    {
        this.jfields_LazyImageRotationAnimationFactory();
        this.layoutIndex = layoutIndex;
        this.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface;
        ImageCacheFactory.getInstance().hasAnyLazyAnimationFactories = true;
        if (this.animationInterfaceFactoryInterface.animationBehaviorFactory is AnimationBehaviorFactory.getInstance()) {
            ForcedLogUtil.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this);
        }
    }
    

    Animation getInstance(int instanceId)
    {
        if (this.animationInterfaceFactoryInterface.getImage().isReady()) {
            this.animationInterfaceFactoryInterface.setInitialScale(this.scaleProperties);
            return this.animationInterfaceFactoryInterface.getInstance(instanceId);
        } else {
            return new LazyImageRotationAnimation(this.layoutIndex, instanceId, this.scaleProperties, this.animationInterfaceFactoryInterface, this.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance());
        }
        return null;
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
        this.scaleProperties = scaleProperties;
    }
}

