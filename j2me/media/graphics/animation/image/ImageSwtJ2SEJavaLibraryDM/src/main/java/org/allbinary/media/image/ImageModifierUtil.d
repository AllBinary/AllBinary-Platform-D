/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_media_image_ImageModifierUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_image_opengles_ModifierOpenGLESImageProcessor;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_eclipse_swt_graphics_ImageData;
static import org_microemu_device_swt_SwtImmutableImage;
static import org_microemu_device_swt_SwtMutableImage;
static import org_allbinary_media_image_ImageCopyUtil;
static import org_allbinary_media_image_SwtOpenGLESImageBridge;

class ImageModifierUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias ModifierOpenGLESImageProcessor = org_allbinary_image_opengles_ModifierOpenGLESImageProcessor.ModifierOpenGLESImageProcessor;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias SwtImmutableImage = org_microemu_device_swt_SwtImmutableImage.SwtImmutableImage;
    alias SwtMutableImage = org_microemu_device_swt_SwtMutableImage.SwtMutableImage;
    alias ImageCopyUtil = org_allbinary_media_image_ImageCopyUtil.ImageCopyUtil;
    alias SwtOpenGLESImageBridge = org_allbinary_media_image_SwtOpenGLESImageBridge.SwtOpenGLESImageBridge;
    LogUtil logUtil;
    private ImageCopyUtil imageCopyUtil;
    private Features features;
    private static __gshared ImageModifierUtil jcell_instance;
    private static ref ImageModifierUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageModifierUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageModifierUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.imageCopyUtil = ImageCopyUtil.getInstance();
    this.features = Features.getInstance();
}

this()
{
    this.jfields_ImageModifierUtil();
}
    

    static ImageModifierUtil getInstanceOrCreate()
    {
        return ImageModifierUtil.instance;
    }
    

    void setBasicColorP(BasicColor basicColor)
    {
    }
    

    void setColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
    {
        org_eclipse_swt_graphics_Image.Image newBufferedImage;
        if (image.isMutable()) {
            SwtMutableImage swtImage = jcast!(SwtMutableImage)(image);
            newBufferedImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
        } else {
            SwtImmutableImage swtImage = jcast!(SwtImmutableImage)(image);
            newBufferedImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
        }
        short r = basicColor.red;
        short g = basicColor.green;
        short b = basicColor.blue;
        int width = image.getWidth();
        int height = image.getHeight();
        ImageData imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int rx;
            int gx;
            int bx;
            int index3;
            for (int index = 0; index < width; index++) {
                for (int index2 = 0; index2 < height; index2++) {
                    index3 = (index2 * imageData.bytesPerLine) + (index * 4);
                    rx = (imageData.data[index3] & 0xFF) << 16;
                    gx = (imageData.data[index3 + 1] & 0xFF) << 8;
                    bx = (imageData.data[index3 + 2] & 0xFF);
                    if (rx != 0 || gx != 0 || bx != 0) {
                        imageData.data[index3] = cast(byte) (r);
                        imageData.data[index3 + 1] = cast(byte) (g);
                        imageData.data[index3 + 2] = cast(byte) (b);
                    }
                }
            }
        }
    }
    

    void changeColor(Image unusedOriginalImage, Image image, int imageIndex, BasicColor basicColor)
    {
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance();
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent();
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent();
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent();
                return;
            }
        }
        org_eclipse_swt_graphics_Image.Image newBufferedImage;
        if (image.isMutable()) {
            SwtMutableImage swtImage = jcast!(SwtMutableImage)(image);
            newBufferedImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
        } else {
            SwtImmutableImage swtImage = jcast!(SwtImmutableImage)(image);
            newBufferedImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
        }
        float MAX = 255.0f;
        float r = (cast(float) (basicColor.red)) / MAX;
        float g = (cast(float) (basicColor.green)) / MAX;
        float b = (cast(float) (basicColor.blue)) / MAX;
        int rx;
        int gx;
        int bx;
        ImageData imageData = newBufferedImage.getImageData();
        if (imageData.depth == 24) {
            int size = cast(int) imageData.data.length;
            for (int index = 0; index < size; index += 4) {
                rx = (imageData.data[index] & 0xFF) << 16;
                gx = (imageData.data[index + 1] & 0xFF) << 8;
                bx = (imageData.data[index + 2] & 0xFF);
                rx = jdoubleToInt(rx * r);
                gx = jdoubleToInt(gx * g);
                bx = jdoubleToInt(bx * b);
                imageData.data[index] = cast(byte) (rx);
                imageData.data[index + 1] = cast(byte) (gx);
                imageData.data[index + 2] = cast(byte) (bx);
            }
        }
    }
    

    void setAlpha(Image unusedOriginalImage, Image image, int imageIndex, int alphaInt)
    {
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance();
                openGLESImage.openGLESImageProperties.alphaf = (cast(float) (alphaInt)) / 255.0f;
                return;
            }
        }
        this.setAlphaSWT(image, alphaInt);
    }
    

    void setAlphaSWT(Image image, int alphaInt)
    {
        byte alpha = cast(byte) (alphaInt);
        org_eclipse_swt_graphics_Image.Image newBufferedImage;
        if (image.isMutable()) {
            SwtMutableImage swtImage = jcast!(SwtMutableImage)(image);
            newBufferedImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
        } else {
            SwtImmutableImage swtImage = jcast!(SwtImmutableImage)(image);
            newBufferedImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
        }
        newBufferedImage.getImageData().alpha = alpha;
    }
    

    Image[] getImageArray(Image[] originalImageArray)
    {
        try {
            Image[] newImageArray = new Image[](cast(int) originalImageArray.length);
            int size = cast(int) newImageArray.length;
            Image originalImage;
            for (int index = 0; index < size; index++) {
                originalImage = originalImageArray[index];
                Image image = this.imageCopyUtil.createImage(originalImage);
                newImageArray[index] = image;
            }
            return newImageArray;
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "getImageArray", e);
            return originalImageArray;
        }
        return null;
    }
    

    void handleImage(Image[] imageArray, int index, Image image)
    {
    }
    

    void reset()
    {
    }
}

