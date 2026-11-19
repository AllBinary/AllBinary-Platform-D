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
module org_allbinary_graphics_ScreenCaptureFactory;

import jall;
static import org_allbinary_graphics_ScreenCaptureNoneFactory;
static import org_allbinary_graphics_ScreenCapture;

class ScreenCaptureFactory : JObjectBase
{
    alias ScreenCaptureNoneFactory = org_allbinary_graphics_ScreenCaptureNoneFactory.ScreenCaptureNoneFactory;
    alias ScreenCapture = org_allbinary_graphics_ScreenCapture.ScreenCapture;
    private static __gshared ScreenCapture jcell_instance;
    private static ref ScreenCapture instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = ScreenCaptureNoneFactory.getInstance();
}
    

    static ScreenCapture getInstance()
    {
        return ScreenCaptureFactory.instance;
    }
}

