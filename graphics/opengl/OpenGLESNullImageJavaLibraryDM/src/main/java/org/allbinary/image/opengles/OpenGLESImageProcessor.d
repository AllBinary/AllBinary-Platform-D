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
module org_allbinary_image_opengles_OpenGLESImageProcessor;

import jall;
static import javax_microedition_khronos_opengles_GL10;

class OpenGLESImageProcessor : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    private static __gshared OpenGLESImageProcessor jcell_instance;
    private static ref OpenGLESImageProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLESImageProcessor();
}
    

    static OpenGLESImageProcessor getInstance()
    {
        return OpenGLESImageProcessor.instance;
    }
    

    void translate(GL10 gl, float translateX, float translateY)
    {
    }
    

    void rotate(GL10 gl, float angle)
    {
    }
    

    void scale(GL10 gl, float scaleX, float scaleY)
    {
    }
    

    void colorMask(GL10 gl, float red, float green, float blue, float alpha)
    {
    }
}

