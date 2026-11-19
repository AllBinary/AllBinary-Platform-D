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
module org_allbinary_graphics_ScreenListenerHandler;

import jall;
static import org_allbinary_graphics_ScreenEmptyListener;
static import org_allbinary_graphics_ScreenListenerInterface;

class ScreenListenerHandler : JObjectBase
{
    alias ScreenEmptyListener = org_allbinary_graphics_ScreenEmptyListener.ScreenEmptyListener;
    alias ScreenListenerInterface = org_allbinary_graphics_ScreenListenerInterface.ScreenListenerInterface;
    private ScreenListenerInterface screenListenerInterface;
    private static __gshared ScreenListenerHandler jcell_instance;
    private static ref ScreenListenerHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ScreenListenerHandler();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ScreenListenerHandler()
{
    this.screenListenerInterface = new ScreenEmptyListener();
}

this()
{
    this.jfields_ScreenListenerHandler();
}
    

    static ScreenListenerHandler getInstance()
    {
        return ScreenListenerHandler.instance;
    }
    

    void setListener(ScreenListenerInterface screenListenerInterface)
    {
        this.screenListenerInterface = screenListenerInterface;
    }
    

    void fireWithState(bool isFullScreen)
    {
        this.screenListenerInterface.onFullScreen(isFullScreen);
    }
    

    void fire()
    {
        this.screenListenerInterface.onFullScreenDisplay();
    }
}

