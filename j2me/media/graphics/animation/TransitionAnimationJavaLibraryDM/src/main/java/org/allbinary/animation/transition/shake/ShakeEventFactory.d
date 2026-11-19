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
module org_allbinary_animation_transition_shake_ShakeEventFactory;

import jall;
static import org_allbinary_animation_transition_shake_ShakeEvent;

class ShakeEventFactory : JObjectBase
{
    alias ShakeEvent = org_allbinary_animation_transition_shake_ShakeEvent.ShakeEvent;
    ShakeEvent MICRO;
    ShakeEvent SMALL;
    ShakeEvent MEDIUM;
    ShakeEvent LARGE;
    private static __gshared ShakeEventFactory jcell_instance;
    private static ref ShakeEventFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ShakeEventFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ShakeEventFactory()
{
    this.MICRO = new ShakeEvent();
    this.SMALL = new ShakeEvent();
    this.MEDIUM = new ShakeEvent();
    this.LARGE = new ShakeEvent();
}

this()
{
    this.jfields_ShakeEventFactory();
}
    

    static ShakeEventFactory getInstance()
    {
        return ShakeEventFactory.instance;
    }
    

    void init_()
    {
    }
}

