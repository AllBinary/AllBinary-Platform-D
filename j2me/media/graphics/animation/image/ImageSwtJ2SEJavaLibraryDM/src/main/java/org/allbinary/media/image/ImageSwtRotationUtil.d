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
module org_allbinary_media_image_ImageSwtRotationUtil;

import jall;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_graphics_GC;
static import org_eclipse_swt_graphics_ImageData;
static import org_eclipse_swt_graphics_Image;
static import org_allbinary_media_image_ImageUtil;

class ImageSwtRotationUtil : JObjectBase
{
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias GC = org_eclipse_swt_graphics_GC.GC;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias Image = org_eclipse_swt_graphics_Image.Image;
    alias ImageUtil = org_allbinary_media_image_ImageUtil.ImageUtil;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private ImageUtil imageUtil;
    private GameFeatureFactory gameFeatureFactory;
    private Features features;
    private string NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    private static __gshared ImageSwtRotationUtil jcell_instance;
    private static ref ImageSwtRotationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageSwtRotationUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageSwtRotationUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.imageUtil = ImageUtil.getInstance();
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
}
    

    static ImageSwtRotationUtil getInstance()
    {
        return ImageSwtRotationUtil.instance;
    }
    

    this()
    {
        this.jfields_ImageSwtRotationUtil();
    }
    

    Image getRotatedImage(Image bufferedImage, int totalAngle)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    private Image getRotatedImage2(Image bufferedImage, Image newBufferedImage, GC gc, float angle)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    Image rotateImage(Image originalSwtImage, Image newSwtImage, GC gc, int totalAngle)
    {
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle);
    }
    

    Image getRotatedImageSWT(Image bufferedImage, Image newSwtImage, GC gc, int totalAngle)
    {
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle);
    }
    

    Image[] getRotatedImages(Image bufferedImage, int numberOfFrames, int totalAngle)
    {
        Image[] bufferedImageArray = new Image[](numberOfFrames);
        int angle;
        int size = cast(int) bufferedImageArray.length;
        for (int index = 0; index < size; index++) {
            angle = (totalAngle / size) * index;
            bufferedImageArray[index] = this.getRotatedImage(bufferedImage, angle);
        }
        return bufferedImageArray;
    }
    

    Image createSpriteImage(Image[] bufferedImageArray)
    {
        int columns = 9;
        int rows = 0;
        int size = cast(int) bufferedImageArray.length;
        if (size < columns) {
            columns = size;
        }
        rows = (size / columns);
        if (size % columns != 0) {
            rows++;
        }
        Image firstBufferedImage = bufferedImageArray[0];
        ImageData imageData = firstBufferedImage.getImageData();
        Image bufferedImage = this.imageUtil.create(imageData.width * columns, imageData.height * rows);
        GC gc = new GC(bufferedImage);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        int columnIndex = 0;
        int rowIndex = 0;
        Image nextBufferedImage;
        for (int index = 0; index < size; index++) {
            if (index / 9 != 0 && index % 9 == 0) {
                rowIndex++;
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index];
            imageData = nextBufferedImage.getImageData();
            gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, imageData.width * columnIndex, imageData.height * rowIndex, imageData.width, imageData.height);
            columnIndex++;
        }
        gc.dispose();
        return bufferedImage;
    }
}

