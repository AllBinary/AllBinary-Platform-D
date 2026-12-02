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
module org_allbinary_graphics_opengles_OpenGLVUtil;

import jall;
static import org_allbinary_graphics_opengles_OpenGLVUtilBase;

class OpenGLVUtil : org_allbinary_graphics_opengles_OpenGLVUtilBase.OpenGLVUtilBase
{
    alias OpenGLVUtilBase = org_allbinary_graphics_opengles_OpenGLVUtilBase.OpenGLVUtilBase;
    private static __gshared OpenGLVUtil jcell_instance;
    private static ref OpenGLVUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLVUtil();
}
    

    static OpenGLVUtil getInstance()
    {
        return OpenGLVUtil.instance;
    }
}

