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
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_image_ImageCopyUtil;

class ImageScaleUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ImageCopyUtil = org_allbinary_media_image_ImageCopyUtil.ImageCopyUtil;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private ImageCopyUtil imageCopyUtil;
    private GameFeatureFactory gameFeatureFactory;
    private Features features;
    private string NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    private static __gshared ImageScaleUtil jcell_instance;
    private static ref ImageScaleUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageScaleUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageScaleUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
}
    

    static ImageScaleUtil getInstance()
    {
        return ImageScaleUtil.instance;
    }
    

    this()
    {
        this.jfields_ImageScaleUtil();
    }
    

    Image createImage2(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached)
    {
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
    }
    

    Image createImage3(ImageCache imageCache, Image originalImage, float scaleNominatorX, float scaleDenominatorX, float scaleNominatorY, float scaleDenominatorY, bool cached, bool mutable)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        int width = originalImage.getWidth();
        int height = originalImage.getHeight();
        float scaleX = scaleNominatorX / scaleDenominatorX;
        float scaleY = scaleNominatorY / scaleDenominatorY;
        Image scaledImage = this.imageCopyUtil.createImageWH(originalImage, jdoubleToInt((scaleX * cast(float) (width))), jdoubleToInt((scaleY * cast(float) (height))), mutable);
        return scaledImage;
    }
    

    void scale2(Image originalImage, Image[] originalImageArray, Image[] ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
    {
        this.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true);
    }
    

    void scale(Image originalImage, Image[] originalImageArray, Image[] ximageToShowArray, int unused, float scaleX, float scaleY, float maxScaleX, float maxScaleY, bool mutable)
    {
        int width = originalImage.getWidth();
        int height = originalImage.getHeight();
        Image scaledImage = this.imageCopyUtil.createImageWH(originalImage, jdoubleToInt((scaleX * cast(float) (width))), jdoubleToInt((scaleY * cast(float) (height))), mutable);
        originalImageArray[0] = scaledImage;
    }
}

