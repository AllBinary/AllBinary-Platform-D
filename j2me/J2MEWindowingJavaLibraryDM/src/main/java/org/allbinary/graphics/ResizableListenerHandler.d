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
module org_allbinary_graphics_ResizableListenerHandler;

import jall;
static import org_allbinary_graphics_ResizableListenerInterface;

class ResizableListenerHandler : JObjectBase
{
    alias ResizableListenerInterface = org_allbinary_graphics_ResizableListenerInterface.ResizableListenerInterface;
    private static __gshared ResizableListenerHandler jcell_instance;
    private static ref ResizableListenerHandler instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ResizableListenerHandler();
}
    

    static ResizableListenerHandler getInstance()
    {
        return ResizableListenerHandler.instance;
    }
    

    void setListener(ResizableListenerInterface resizableListenerInterface)
    {
    }
    

    void fire(bool isFullScreen)
    {
    }
    

    void fireEvent(bool value)
    {
    }
}

