// Generated Code Do Not Modify
module org_allbinary_view_EmulatorViewInterface;

import jall;
static import javax_microedition_lcdui_Displayable;
static import javax_microedition_midlet_MIDlet;

interface EmulatorViewInterface : JObject
{
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    void setMidlet(MIDlet midlet);
    void onEmulatorInitComplete(JObject midletActivity);
    void onSetDisplayable(Displayable displayable);
}

