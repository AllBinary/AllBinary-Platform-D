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
module org_allbinary_image_opengles_OpenGLESImage;

import jall;
static import javax_microedition_khronos_opengles_GL;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_platform_graphics_PlatformBitmapBase;
static import org_allbinary_platform_graphics_PlatformBitmapBaseFactory;
static import org_allbinary_platform_opengles_PlatformTextureBaseFactory;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_image_opengles_OpenGLSurfaceChangedInterface;
static import org_allbinary_image_opengles_OpenGLESImageProperties;
static import org_allbinary_image_opengles_OpenGLESImageProcessor;
static import org_allbinary_image_opengles_OpenGLESImageTranslate;

//OpenGLESNullImageJavaLibrary
class OpenGLESImage : javax_microedition_lcdui_Image.Image, org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface
{
    alias GL = javax_microedition_khronos_opengles_GL.GL;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias PlatformBitmapBase = org_allbinary_platform_graphics_PlatformBitmapBase.PlatformBitmapBase;
    alias PlatformBitmapBaseFactory = org_allbinary_platform_graphics_PlatformBitmapBaseFactory.PlatformBitmapBaseFactory;
    alias PlatformTextureBaseFactory = org_allbinary_platform_opengles_PlatformTextureBaseFactory.PlatformTextureBaseFactory;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias OpenGLSurfaceChangedInterface = org_allbinary_image_opengles_OpenGLSurfaceChangedInterface.OpenGLSurfaceChangedInterface;
    alias OpenGLESImageProperties = org_allbinary_image_opengles_OpenGLESImageProperties.OpenGLESImageProperties;
    alias OpenGLESImageProcessor = org_allbinary_image_opengles_OpenGLESImageProcessor.OpenGLESImageProcessor;
    alias OpenGLESImageTranslate = org_allbinary_image_opengles_OpenGLESImageTranslate.OpenGLESImageTranslate;
    CommonStrings commonStrings;
    PlatformTextureBaseFactory textureFactory;
    PlatformBitmapBase openGLBitmap;
    OpenGLESImageProperties openGLESImageProperties;
    OpenGLESImageProcessor imageProcessor;
    OpenGLESImageTranslate openGLESImageTranslate;
    private static __gshared OpenGLESImage jcell_NULL_OPENGL_IMAGE;
    static ref OpenGLESImage NULL_OPENGL_IMAGE() { jclinit(); return jcell_NULL_OPENGL_IMAGE; }
    private static __gshared BasicArrayList jcell_texture2dList;
    static ref BasicArrayList texture2dList() { jclinit(); return jcell_texture2dList; }
    enum int TYPE = 4;
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_OPENGL_IMAGE = new OpenGLESImage(NullImage.NULL_IMAGE, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY);
    jcell_texture2dList = new BasicArrayListD();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESImage()
{
    this.commonStrings = CommonStrings.getInstance();
    this.openGLESImageProperties = new OpenGLESImageProperties();
    this.imageProcessor = OpenGLESImageProcessor.getInstance();
    this.openGLESImageTranslate = OpenGLESImageTranslate.getInstance();
}
    static if (__traits(hasMember, javax_microedition_lcdui_Image.Image, "getType") && __traits(getOverloads, javax_microedition_lcdui_Image.Image, "getType").length > 0) alias getType = javax_microedition_lcdui_Image.Image.getType;
    

    this(Image image, PlatformBitmapBaseFactory bitmapFactory, PlatformTextureBaseFactory textureFactory)
    {
        this.jfields_OpenGLESImage();
        this.openGLBitmap = bitmapFactory.createBitmap(image);
        this.textureFactory = textureFactory;
    }
    

    void set(GL gl)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    bool initTexture(GL10 gl)
    {
        return false;
    }
    

    void drawRegion(GL10 gl, int viewHeight, float x_src, float y_src, float width, float height, int x, int y, int z)
    {
    }
    

    void draw(GL10 gl, int x, int y, int z)
    {
    }
    

    override int getType()
    {
        return OpenGLESImage.TYPE;
    }
}

