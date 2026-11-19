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
module org_allbinary_image_GameFeatureImageCacheFactory;

import jall;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_image_ImageCache;

class GameFeatureImageCacheFactory : JObjectBase
{
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    

    static ImageCache getInstance()
    {
        return ImageCacheFactory.getInstance();
    }
    

    static void init_()
    {
        ImageCacheFactory.init_();
    }
    

    static void releaseAll()
    {
        ImageCacheFactory.getInstance().releaseAll();
    }
}

