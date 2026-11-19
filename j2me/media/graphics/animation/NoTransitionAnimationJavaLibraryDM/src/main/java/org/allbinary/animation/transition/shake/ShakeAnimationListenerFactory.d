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
module org_allbinary_animation_transition_shake_ShakeAnimationListenerFactory;

import jall;
static import org_allbinary_animation_transition_shake_NoShakeAnimationListener;
static import org_allbinary_animation_transition_shake_ShakeAnimationListener;

class ShakeAnimationListenerFactory : JObjectBase
{
    alias NoShakeAnimationListener = org_allbinary_animation_transition_shake_NoShakeAnimationListener.NoShakeAnimationListener;
    alias ShakeAnimationListener = org_allbinary_animation_transition_shake_ShakeAnimationListener.ShakeAnimationListener;
    

    static ShakeAnimationListener getInstance()
    {
        return new NoShakeAnimationListener();
    }
}

