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
module org_allbinary_image_opengles_OpenGLESImageTranslate;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import org_allbinary_image_opengles_OpenGLESImage;

class OpenGLESImageTranslate : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    private static __gshared OpenGLESImageTranslate jcell_instance;
    private static ref OpenGLESImageTranslate instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLESImageTranslate();
}
    

    static OpenGLESImageTranslate getInstance()
    {
        return OpenGLESImageTranslate.instance;
    }
    

    void translate(GL10 gl, OpenGLESImage openGLESImage, float x, float y)
    {
        openGLESImage.imageProcessor.translate(gl, x, y);
    }
    

    void translate2(GL10 gl, OpenGLESImage openGLESImage)
    {
    }
}

