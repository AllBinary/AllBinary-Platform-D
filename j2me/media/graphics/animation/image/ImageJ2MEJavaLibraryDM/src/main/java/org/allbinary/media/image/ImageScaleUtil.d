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
module org_allbinary_media_image_ImageScaleUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_image_ImageCache;

class ImageScaleUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    private static __gshared ImageScaleUtil jcell_instance;
    private static ref ImageScaleUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageScaleUtil();
}
    

    static ImageScaleUtil getInstance()
    {
        return ImageScaleUtil.instance;
    }
    

    this()
    {
    }
    

    Image createImage2(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached)
    {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
    }
    

    Image createImage3(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached, bool mutable)
    {
        return originalImage;
    }
}

