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
module org_allbinary_animation_transition_shake_NoShakeAnimationListener;

import jall;
static import org_allbinary_animation_transition_shake_ShakeAnimationListener;

class NoShakeAnimationListener : org_allbinary_animation_transition_shake_ShakeAnimationListener.ShakeAnimationListener
{
    alias ShakeAnimationListener = org_allbinary_animation_transition_shake_ShakeAnimationListener.ShakeAnimationListener;
    private static __gshared ShakeAnimationListener jcell_NO_SHAKE_ANIMATION_LISTENER;
    static ref ShakeAnimationListener NO_SHAKE_ANIMATION_LISTENER() { jclinit(); return jcell_NO_SHAKE_ANIMATION_LISTENER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NO_SHAKE_ANIMATION_LISTENER = new NoShakeAnimationListener();
}
}

