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

//OpenGLESNullImageJavaLibrary
class OpenGLImageCacheFactory : JObjectBase
{
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    private static __gshared ImageCache jcell_IMAGE_CACHE;
    private static ref ImageCache IMAGE_CACHE() { jclinit(); return jcell_IMAGE_CACHE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_IMAGE_CACHE = ImageCache.NULL_IMAGE_CACHE;
}
    

    static ImageCache getInstance()
    {
        return OpenGLImageCacheFactory.IMAGE_CACHE;
    }
    

    static void init_()
    {
        if (OpenGLImageCacheFactory.IMAGE_CACHE is null) {
        }
    }
}

