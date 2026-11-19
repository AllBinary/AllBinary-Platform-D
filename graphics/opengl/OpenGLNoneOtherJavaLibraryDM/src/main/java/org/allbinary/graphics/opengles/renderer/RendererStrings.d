/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_graphics_opengles_renderer_RendererStrings;

import jall;

class RendererStrings : JObjectBase
{
    string ON_SURFACE_CREATED = "onSurfaceCreated";
    string ON_SURFACE_CHANGED = "onSurfaceChanged";
    string ON_DRAW_FRAME = "onDrawFrame";
    string ON_DRAW_FRAME_THREED = "onDrawFrameThreed";
    string ON_DRAW_FRAME_2D = "onDrawFrame2d";
    private static __gshared RendererStrings jcell_instance;
    private static ref RendererStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RendererStrings();
}
    

    static RendererStrings getInstance()
    {
        return RendererStrings.instance;
    }
}

