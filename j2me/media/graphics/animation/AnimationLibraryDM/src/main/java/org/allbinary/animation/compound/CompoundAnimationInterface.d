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
module org_allbinary_animation_compound_CompoundAnimationInterface;

import jall;
static import org_allbinary_animation_AnimationInterface;
static import org_allbinary_animation_IndexedAnimation;

interface CompoundAnimationInterface : JObject, org_allbinary_animation_AnimationInterface.AnimationInterface
{
    alias AnimationInterface = org_allbinary_animation_AnimationInterface.AnimationInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    void nextAnimation();
    void previousAnimation();
    void setAnimation(int index);
    IndexedAnimation getCurrentAnimation();
}

