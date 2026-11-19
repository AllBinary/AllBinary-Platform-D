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
module org_allbinary_image_opengles_OpenGLImageFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;

class OpenGLImageFactory : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    private static __gshared OpenGLImageFactory jcell_NULL_OPENGL_IMAGE_FACTORY;
    static ref OpenGLImageFactory NULL_OPENGL_IMAGE_FACTORY() { jclinit(); return jcell_NULL_OPENGL_IMAGE_FACTORY; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_OPENGL_IMAGE_FACTORY = new OpenGLImageFactory();
}
    

    Image getInstance(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
    {
        throw jthrowable(new JRuntimeException());
    }
}

