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
module org_allbinary_graphics_opengles_renderer_AllBinaryRendererBase3;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class AllBinaryRendererBase3 : JObjectBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList list;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AllBinaryRendererBase3()
{
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_AllBinaryRendererBase3();
}
    

    void update(GL10 gl)
    {
        while (this.list.size() > 0) {
            OpenGLESImage openGLESImage = jcast!(OpenGLESImage)(this.list.removeAt(0));
            if (openGLESImage !is null) {
                openGLESImage.set(gl);
            }
        }
    }
    

    void add(Image image)
    {
        this.list.add(image);
    }
}

