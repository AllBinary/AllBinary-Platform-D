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
module org_allbinary_image_opengles_ModifierOpenGLESImageProcessor;

import jall;
static import org_allbinary_image_opengles_OpenGLESImageProcessor;

class ModifierOpenGLESImageProcessor : org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor
{
    alias OpenGLESImageProcessor = org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor;
    private static __gshared ModifierOpenGLESImageProcessor jcell_instanceC;
    private static ref ModifierOpenGLESImageProcessor instanceC() { jclinit(); return jcell_instanceC; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instanceC = new ModifierOpenGLESImageProcessor();
}
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor, "getInstance") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor, "getInstance").length > 0) alias getInstance = org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor.getInstance;
    

    static ModifierOpenGLESImageProcessor getInstance()
    {
        return ModifierOpenGLESImageProcessor.instanceC;
    }
}

