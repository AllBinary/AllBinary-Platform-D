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
module org_allbinary_image_opengles_OpenGLESGL11ExtImageFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;
static import org_allbinary_image_opengles_OpenGLImageFactory;
static import org_allbinary_image_opengles_OpenGLESGL11ExtImage;

class OpenGLESGL11ExtImageFactory : org_allbinary_image_opengles_OpenGLImageFactory.OpenGLImageFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    alias OpenGLImageFactory = org_allbinary_image_opengles_OpenGLImageFactory.OpenGLImageFactory;
    alias OpenGLESGL11ExtImage = org_allbinary_image_opengles_OpenGLESGL11ExtImage.OpenGLESGL11ExtImage;
    static if (__traits(hasMember, org_allbinary_image_opengles_OpenGLImageFactory.OpenGLImageFactory, "getInstance") && __traits(getOverloads, org_allbinary_image_opengles_OpenGLImageFactory.OpenGLImageFactory, "getInstance").length > 0) alias getInstance = org_allbinary_image_opengles_OpenGLImageFactory.OpenGLImageFactory.getInstance;
    

    override Image getInstance(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
    {
        return new OpenGLESGL11ExtImage(image, bitmapFactory, textureFactory);
    }
}

