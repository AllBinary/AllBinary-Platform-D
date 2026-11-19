// Generated Code Do Not Modify
module org_allbinary_graphics_form_ScreenInfo;

import jall;

class ScreenInfo : JObjectBase
{
    int SMALL_WIDTH = 320;
    int SMALL_HEIGHT = 240;
    int MEDIUM_WIDTH = 800;
    int MEDIUM_HEIGHT = 600;
    private static __gshared ScreenInfo jcell_instance;
    private static ref ScreenInfo instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ScreenInfo();
}
    

    static ScreenInfo getInstance()
    {
        return ScreenInfo.instance;
    }
}

