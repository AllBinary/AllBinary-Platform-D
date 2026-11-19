/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_view_NullEmulatorView;

import jall;
static import javax_microedition_lcdui_Displayable;
static import javax_microedition_midlet_MIDlet;
static import org_allbinary_view_EmulatorViewInterface;

class NullEmulatorView : JObjectBase, org_allbinary_view_EmulatorViewInterface.EmulatorViewInterface
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias EmulatorViewInterface = org_allbinary_view_EmulatorViewInterface.EmulatorViewInterface;
    private static __gshared NullEmulatorView jcell_NULL_EMULATOR_VIEW;
    static ref NullEmulatorView NULL_EMULATOR_VIEW() { jclinit(); return jcell_NULL_EMULATOR_VIEW; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_EMULATOR_VIEW = new NullEmulatorView();
}
    

    void setMidlet(MIDlet midlet)
    {
    }
    

    void onEmulatorInitComplete(JObject midletActivity)
    {
    }
    

    void onSetDisplayable(Displayable displayable)
    {
    }
}

