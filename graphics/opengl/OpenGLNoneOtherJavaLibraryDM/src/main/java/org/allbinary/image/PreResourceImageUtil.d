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
module org_allbinary_image_PreResourceImageUtil;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;

class PreResourceImageUtil : JObjectBase
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    private static __gshared PreResourceImageUtil jcell_instance;
    private static ref PreResourceImageUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PreResourceImageUtil();
}
    

    static PreResourceImageUtil getInstance()
    {
        return PreResourceImageUtil.instance;
    }
    

    Image encapsulate(Image image)
    {
        return image;
    }
    

    void updateGL(GL gl, Image image)
    {
    }
    

    void update(Graphics graphics, Image image)
    {
    }
}

