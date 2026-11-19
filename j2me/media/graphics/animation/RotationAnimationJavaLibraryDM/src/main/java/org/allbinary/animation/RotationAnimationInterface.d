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
module org_allbinary_animation_RotationAnimationInterface;

import jall;
static import org_allbinary_direction_DirectionalInterface;
static import org_allbinary_math_AngleInfo;
static import org_allbinary_animation_IndexedAnimationInterface;

interface RotationAnimationInterface : JObject, org_allbinary_animation_IndexedAnimationInterface.IndexedAnimationInterface, org_allbinary_direction_DirectionalInterface.DirectionalInterface
{
    alias DirectionalInterface = org_allbinary_direction_DirectionalInterface.DirectionalInterface;
    alias AngleInfo = org_allbinary_math_AngleInfo.AngleInfo;
    alias IndexedAnimationInterface = org_allbinary_animation_IndexedAnimationInterface.IndexedAnimationInterface;
    AngleInfo getAngleInfoP();
    void nextRotation();
    void previousRotation();
}

