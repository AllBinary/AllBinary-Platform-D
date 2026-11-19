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
module org_allbinary_animation_AnimationInterfaceFactoryInterface;

import jall;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_Animation;

interface AnimationInterfaceFactoryInterface : JObject, org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface
{
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias Animation = org_allbinary_animation_Animation.Animation;
    Animation getInstance(int instanceId);
    void setInitialScale(ScaleProperties scaleProperties);
}

