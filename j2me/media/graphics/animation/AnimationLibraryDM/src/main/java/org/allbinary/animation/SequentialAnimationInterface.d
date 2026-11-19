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
module org_allbinary_animation_SequentialAnimationInterface;

import jall;
static import org_allbinary_animation_AnimationInterface;
static import org_allbinary_animation_SequenceInterface;

interface SequentialAnimationInterface : JObject, org_allbinary_animation_AnimationInterface.AnimationInterface, org_allbinary_animation_SequenceInterface.SequenceInterface
{
    alias AnimationInterface = org_allbinary_animation_AnimationInterface.AnimationInterface;
    alias SequenceInterface = org_allbinary_animation_SequenceInterface.SequenceInterface;
    int getSize();
    void previousFrame();
}

