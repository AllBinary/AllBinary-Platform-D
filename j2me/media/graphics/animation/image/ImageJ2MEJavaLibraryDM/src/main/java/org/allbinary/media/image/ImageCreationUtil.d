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
module org_allbinary_media_image_ImageCreationUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_image_GameFeatureImageCacheFactory;

class ImageCreationUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GameFeatureImageCacheFactory = org_allbinary_image_GameFeatureImageCacheFactory.GameFeatureImageCacheFactory;
    private static __gshared ImageCreationUtil jcell_instance;
    private static ref ImageCreationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageCreationUtil();
}
    

    static ImageCreationUtil getInstance()
    {
        return ImageCreationUtil.instance;
    }
    

    this()
    {
    }
    

    Image createImageWH(int width, int height)
    {
        Image image = jcast!(Image)(GameFeatureImageCacheFactory.getInstance().get(jclassName(this), width, height));
        return image;
    }
    

    Image createImage(int width, int height, float maxScaleX, float maxScaleY)
    {
        Image image = jcast!(Image)(GameFeatureImageCacheFactory.getInstance().get(jclassName(this), jdoubleToInt((cast(float) (width) * maxScaleX)) + 1, jdoubleToInt((cast(float) (height) * maxScaleY)) + 1));
        return image;
    }
}

