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
module org_allbinary_graphics_opengles_OrthogonalLightingOpenGLProcessorFactory;

import jall;
static import org_allbinary_graphics_opengles_NullOpenGLProcessorFactory;
static import org_allbinary_graphics_opengles_OpenGLProcessor;

class OrthogonalLightingOpenGLProcessorFactory : JObjectBase
{
    alias NullOpenGLProcessorFactory = org_allbinary_graphics_opengles_NullOpenGLProcessorFactory.NullOpenGLProcessorFactory;
    alias OpenGLProcessor = org_allbinary_graphics_opengles_OpenGLProcessor.OpenGLProcessor;
    OpenGLProcessor sceneLightingOrthogonalModeOpenGLProcessor;
    OpenGLProcessor sceneLightsOrthogonalModeOpenGLProcessor;
    private static __gshared OrthogonalLightingOpenGLProcessorFactory jcell_instance;
    private static ref OrthogonalLightingOpenGLProcessorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OrthogonalLightingOpenGLProcessorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OrthogonalLightingOpenGLProcessorFactory()
{
    this.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
    this.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
}

this()
{
    this.jfields_OrthogonalLightingOpenGLProcessorFactory();
}
    

    static OrthogonalLightingOpenGLProcessorFactory getInstance()
    {
        return OrthogonalLightingOpenGLProcessorFactory.instance;
    }
}

