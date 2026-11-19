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
module org_allbinary_animation_RotationAnimationInterfaceCompositeInterface;

import jall;
static import org_allbinary_animation_IndexedAnimationInterfaceCompositeInterface;
static import org_allbinary_animation_RotationAnimation;

interface RotationAnimationInterfaceCompositeInterface : JObject, org_allbinary_animation_IndexedAnimationInterfaceCompositeInterface.IndexedAnimationInterfaceCompositeInterface
{
    alias IndexedAnimationInterfaceCompositeInterface = org_allbinary_animation_IndexedAnimationInterfaceCompositeInterface.IndexedAnimationInterfaceCompositeInterface;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    RotationAnimation getRotationAnimationInterface();
    void setFrame(int index);
}

