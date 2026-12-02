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
module org_allbinary_image_opengles_OpenGLImageCache;

import jall;
static import java_io_InputStream;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_NullImage;
static import org_allbinary_device_NullGL10;
static import org_allbinary_graphics_opengles_renderer_AllBinaryRendererBase3;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_image_PreResourceImageUtil;
static import org_allbinary_thread_SynchObject;
static import org_allbinary_image_opengles_OpenGLESImage;

//ImageCacheOpenGLESJavaLibrary
class OpenGLImageCache : org_allbinary_image_ImageCache.ImageCache
{
    alias InputStream = java_io_InputStream.InputStream;
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias NullGL10 = org_allbinary_device_NullGL10.NullGL10;
    alias AllBinaryRendererBase3 = org_allbinary_graphics_opengles_renderer_AllBinaryRendererBase3.AllBinaryRendererBase3;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias PreResourceImageUtil = org_allbinary_image_PreResourceImageUtil.PreResourceImageUtil;
    alias SynchObject = org_allbinary_thread_SynchObject.SynchObject;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    private ImageCache imageCache;
    private PreResourceImageUtil preResourceImageUtil;
    private GL10 gl;
    private SynchObject lock;
    private BasicArrayList list;
    private AllBinaryRendererBase3 renderer;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLImageCache()
{
    this.imageCache = ImageCacheFactory.getInstance();
    this.preResourceImageUtil = PreResourceImageUtil.getInstance();
    this.gl = NullGL10.NULL_GL10;
    this.lock = new SynchObject();
    this.list = new BasicArrayListD();
    this.renderer = new AllBinaryRendererBase3();
}
    static if (__traits(hasMember, org_allbinary_image_ImageCache.ImageCache, "addListener") && __traits(getOverloads, org_allbinary_image_ImageCache.ImageCache, "addListener").length > 0) alias addListener = org_allbinary_image_ImageCache.ImageCache.addListener;
    static if (__traits(hasMember, org_allbinary_image_ImageCache.ImageCache, "createImage") && __traits(getOverloads, org_allbinary_image_ImageCache.ImageCache, "createImage").length > 0) alias createImage = org_allbinary_image_ImageCache.ImageCache.createImage;
    static if (__traits(hasMember, org_allbinary_image_ImageCache.ImageCache, "createImageFromInputStream") && __traits(getOverloads, org_allbinary_image_ImageCache.ImageCache, "createImageFromInputStream").length > 0) alias createImageFromInputStream = org_allbinary_image_ImageCache.ImageCache.createImageFromInputStream;
    static if (__traits(hasMember, org_allbinary_image_ImageCache.ImageCache, "init_") && __traits(getOverloads, org_allbinary_image_ImageCache.ImageCache, "init_").length > 0) alias init_ = org_allbinary_image_ImageCache.ImageCache.init_;
    

    this()
    {
        this.jfields_OpenGLImageCache();
    }
    

    override void addListener(JObject renderer)
    {
        this.renderer = jcast!(AllBinaryRendererBase3)(renderer);
    }
    

    void update(GL10 gl)
    {
        this.gl = gl;
        {
            for (int index = this.list.size() - 1; index >= 0; index--) {
                OpenGLESImage openGLESImage = (jcast!(OpenGLESImage)(this.list.objectArray[index]));
                if (openGLESImage !is OpenGLESImage.NULL_OPENGL_IMAGE) {
                    openGLESImage.set(gl);
                }
            }
        }
    }
    

    override Image createImage(string caller, int width, int height)
    {
        int textureSize = width;
        if (height > width) {
            textureSize = height;
        }
        while ((textureSize % 4) != 0) {
            textureSize++;
        }
        width = textureSize;
        height = textureSize;
        Image image2 = jcast!(Image)(this.imageCache.get(caller, width, height));
        Image image = this.preResourceImageUtil.encapsulate(image2);
        {
            if (image !is NullImage.NULL_IMAGE) {
                this.list.add(image);
            }
        }
        return image;
    }
    

    override Image createImageFromInputStream(JObject key, InputStream inputStream)
    {
        Image cachedImage = this.imageCache.getWithKey(key);
        Image image = this.preResourceImageUtil.encapsulate(cachedImage);
        {
            if (image !is NullImage.NULL_IMAGE) {
                this.list.add(image);
            }
        }
        return image;
    }
    

    GL10 getGlP()
    {
        return this.gl;
    }
    

    override void init_(Image image)
    {
        try {
            {
                if (this.list.contains(image)) {
                    throw jthrowable(new JRuntimeException());
                }
                this.list.add(image);
            }
            this.renderer.add(image);
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
    }
}

