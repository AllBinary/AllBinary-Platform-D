// Generated Code Do Not Modify
module javax_microedition_lcdui_NullCommandListener;

import jall;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_Displayable;

class NullCommandListener : JObjectBase, javax_microedition_lcdui_CommandListener.CommandListener
{
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias Command = javax_microedition_lcdui_Command.Command;
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    private static __gshared NullCommandListener jcell_NULL_COMMAND_LISTENER;
    static ref NullCommandListener NULL_COMMAND_LISTENER() { jclinit(); return jcell_NULL_COMMAND_LISTENER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_COMMAND_LISTENER = new NullCommandListener();
}
    

    void commandAction(Command c, Displayable d)
    {
    }
}

