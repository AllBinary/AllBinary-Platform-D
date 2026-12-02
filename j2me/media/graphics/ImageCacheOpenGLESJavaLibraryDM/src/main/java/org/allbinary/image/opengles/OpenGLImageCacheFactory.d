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
module org_allbinary_image_opengles_OpenGLImageCacheFactory;

import jall;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_opengles_OpenGLImageCache;

//ImageCacheOpenGLESJavaLibrary
class OpenGLImageCacheFactory : JObjectBase
{
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias OpenGLImageCache = org_allbinary_image_opengles_OpenGLImageCache.OpenGLImageCache;
    private static __gshared ImageCache jcell_IMAGE_CACHE;
    private static ref ImageCache IMAGE_CACHE() { jclinit(); return jcell_IMAGE_CACHE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_IMAGE_CACHE = new OpenGLImageCache();
}
    

    static ImageCache getInstance()
    {
        return OpenGLImageCacheFactory.IMAGE_CACHE;
    }
    

    static void init_()
    {
    }
}

