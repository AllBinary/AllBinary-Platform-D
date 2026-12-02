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
module org_allbinary_image_opengles_OpenGLESImageDraw;

import jall;
static import javax_microedition_khronos_opengles_GL10;

class OpenGLESImageDraw : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    private static __gshared OpenGLESImageDraw jcell_instance;
    private static ref OpenGLESImageDraw instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLESImageDraw();
}
    

    static OpenGLESImageDraw getInstance()
    {
        return OpenGLESImageDraw.instance;
    }
    

    void drawRegion(GL10 gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
    }
    

    void draw(GL10 gl, int x, int y, int z)
    {
    }
}

