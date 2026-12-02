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
module min3d_core_Renderer;

import jall;
static import javax_microedition_khronos_egl_EGLConfig;
static import javax_microedition_khronos_opengles_GL10;

interface Renderer : JObject
{
    alias EGLConfig = javax_microedition_khronos_egl_EGLConfig.EGLConfig;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    void onSurfaceCreated(GL10 gl, EGLConfig config);
    void onSurfaceChanged(GL10 gl, int width, int height);
    void onDrawFrame(GL10 gl);
}

