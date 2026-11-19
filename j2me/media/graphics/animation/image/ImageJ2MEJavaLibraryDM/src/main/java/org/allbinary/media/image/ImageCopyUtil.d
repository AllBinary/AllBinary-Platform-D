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
module org_allbinary_media_image_ImageCopyUtil;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_graphics_Anchor;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_image_ImageCreationUtil;

class ImageCopyUtil : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ImageCreationUtil = org_allbinary_media_image_ImageCreationUtil.ImageCreationUtil;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private ImageCreationUtil imageCreationUtil;
    private int anchor;
    private GameFeatureFactory gameFeatureFactory;
    private Features features;
    private string NO_COPY = "J2ME does not need to copy images after initial loading";
    private static __gshared ImageCopyUtil jcell_instance;
    private static ref ImageCopyUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageCopyUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageCopyUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.imageCreationUtil = ImageCreationUtil.getInstance();
    this.anchor = Anchor.TOP_LEFT;
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
}
    

    static ImageCopyUtil getInstance()
    {
        return ImageCopyUtil.instance;
    }
    

    this()
    {
        this.jfields_ImageCopyUtil();
    }
    

    Image createImageForRotation(Image originalImage)
    {
        return this.createImage(originalImage);
    }
    

    Image createImage(Image originalImage)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.put(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR, new JException());
            return originalImage;
        }
        Image image = this.imageCreationUtil.createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable()) {
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            throw jthrowable(new JException("Not Mutable"));
        }
        return null;
    }
    

    Image createImageScale(Image originalImage, float canvasScale, bool resize)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.put(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR, new JException());
            return originalImage;
        }
        int newWidth = jdoubleToInt((cast(float) (originalImage.getWidth()) * canvasScale));
        int newHeight = jdoubleToInt((cast(float) (originalImage.getHeight()) * canvasScale));
        if (resize) {
            if (newWidth < newHeight) {
                newWidth = newHeight;
            }
            if (newHeight < newWidth) {
                newHeight = newWidth;
            }
        }
        Image image = this.imageCreationUtil.createImageWH(newWidth, newHeight);
        if (image.isMutable()) {
            int halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            Graphics graphics = image.getGraphics();
            graphics.drawImage(originalImage, halfWidthDelta, halfHeightDelta, this.anchor);
            return image;
        } else {
            throw jthrowable(new JException("Not Mutable"));
        }
        return null;
    }
}

