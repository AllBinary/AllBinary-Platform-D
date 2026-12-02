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
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_graphics_displayable_DisplayInfoSingleton;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_graphics_opengles_OpenGLUtil;
static import org_allbinary_image_opengles_OpenGLESDeviceImageTranslate;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_image_opengles_OpenGLESImageExclusionUtil;
static import org_allbinary_image_opengles_OpenGLESImageProperties;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_eclipse_swt_graphics_ImageData;
static import org_microemu_app_ui_swt_SwtDeviceComponent;
static import org_microemu_device_swt_PostLoadSwtImmutableImageProcessor;
static import org_microemu_device_swt_PostLoadSwtMutableImageProcessor;
static import org_microemu_device_swt_SwtImmutableImage;
static import org_microemu_device_swt_SwtMutableImage;
static import org_allbinary_media_image_SwtOpenGLESImageBridge;

class ImageCopyUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias DisplayInfoSingleton = org_allbinary_graphics_displayable_DisplayInfoSingleton.DisplayInfoSingleton;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLUtil = org_allbinary_graphics_opengles_OpenGLUtil.OpenGLUtil;
    alias OpenGLESDeviceImageTranslate = org_allbinary_image_opengles_OpenGLESDeviceImageTranslate.OpenGLESDeviceImageTranslate;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias OpenGLESImageExclusionUtil = org_allbinary_image_opengles_OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil;
    alias OpenGLESImageProperties = org_allbinary_image_opengles_OpenGLESImageProperties.OpenGLESImageProperties;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias SwtDeviceComponent = org_microemu_app_ui_swt_SwtDeviceComponent.SwtDeviceComponent;
    alias PostLoadSwtImmutableImageProcessor = org_microemu_device_swt_PostLoadSwtImmutableImageProcessor.PostLoadSwtImmutableImageProcessor;
    alias PostLoadSwtMutableImageProcessor = org_microemu_device_swt_PostLoadSwtMutableImageProcessor.PostLoadSwtMutableImageProcessor;
    alias SwtImmutableImage = org_microemu_device_swt_SwtImmutableImage.SwtImmutableImage;
    alias SwtMutableImage = org_microemu_device_swt_SwtMutableImage.SwtMutableImage;
    alias SwtOpenGLESImageBridge = org_allbinary_media_image_SwtOpenGLESImageBridge.SwtOpenGLESImageBridge;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private GameFeatureFactory gameFeatureFactory;
    private Features features;
    private OpenGLFeatureFactory openGLFeatureFactory;
    private OpenGLUtil openGLUtil;
    private OpenGLESImageExclusionUtil openGLESImageExclusionUtil;
    private string NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    private string UNABLE = "Unable to scale image without dimensions";
    private string INFORMATION = "about_";
    private string LEADERBOARD = "leaderboard";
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
    this.gameFeatureFactory = GameFeatureFactory.getInstance();
    this.features = Features.getInstance();
    this.openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
    this.openGLUtil = OpenGLUtil.getInstance();
    this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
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
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            Image image = originalImage;
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
            return image;
        } else {
            return this.createImage(originalImage);
        }
        return null;
    }
    

    Image createImage(Image originalImage)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        Image originalImage2 = originalImage;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (originalImage.getType() >= OpenGLESImage.TYPE) {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        Image image = null;
        if (originalImage2.isMutable()) {
            SwtMutableImage originalMutableImage = jcast!(SwtMutableImage)(originalImage2);
            image = new SwtMutableImage(SwtDeviceComponent.createImage(originalMutableImage.image.getImageData()));
        } else {
            SwtImmutableImage originalImmutableImage = jcast!(SwtImmutableImage)(originalImage2);
            image = new SwtMutableImage(SwtDeviceComponent.createImage(originalImmutableImage.image.getImageData()));
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return image;
    }
    

    Image createImageWH(Image originalImage, int width, int height, bool mutable)
    {
        Image originalImage2 = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            if (SwtOpenGLESImageBridge.isCustomScaling(this.openGLESImageExclusionUtil, originalImage)) {
                return this.createImage2(originalImage, width, height, mutable);
            }
            if (originalImage.getType() >= OpenGLESImage.TYPE) {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage);
            }
        }
        Image image = null;
        if (originalImage2.isMutable() && mutable) {
            SwtMutableImage originalMutableImage = jcast!(SwtMutableImage)(originalImage2);
            if (originalMutableImage.getImage() !is null) {
                ImageData imageData2 = originalMutableImage.image.getImageData();
                ImageData imageData = imageData2.scaledTo(width, height);
                image = new SwtMutableImage(SwtDeviceComponent.createImage(imageData));
            } else {
                image = new SwtMutableImage(originalMutableImage.getName(), new PostLoadSwtMutableImageProcessor(originalMutableImage));
            }
        } else {
            SwtImmutableImage originalImmutableImage = jcast!(SwtImmutableImage)(originalImage2);
            if (originalImmutableImage.getImage() !is null) {
                ImageData imageData2 = originalImmutableImage.image.getImageData();
                if (width > 0 && height > 0) {
                    ImageData imageData = imageData2.scaledTo(width, height);
                    image = new SwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                } else {
                    this.logUtil.putF(UNABLE, this, this.commonStrings.CONSTRUCTOR);
                    image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            } else {
                image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
            }
        }
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        return image;
    }
    

    Image createImage2(Image originalImage, int width, int height, bool mutable)
    {
        Image originalImage2 = originalImage;
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        Image image = null;
        if (this.features.isFeature(this.openGLFeatureFactory.OPENGL)) {
            DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
            if (originalImage.getType() >= OpenGLESImage.TYPE) {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage);
                OpenGLESImageProperties openGLESImageProperties = openGLESImage.openGLESImageProperties;
                int openGLWidth = openGLESImage.openGLBitmap.getWidth();
                int openGLHeight = openGLESImage.openGLBitmap.getHeight();
                openGLESImageProperties.scaleX2 = ((cast(float) (width)) / cast(float) (openGLWidth));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((cast(float) (height)) / cast(float) (openGLHeight));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                if (originalImage.getHeight() % 2 != 0) {
                    openGLESImageProperties.scaleX2 += 1.0f / cast(float) (openGLWidth);
                    openGLESImageProperties.scaleY2 += 1.0f / cast(float) (openGLHeight);
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            } else {
                image = originalImage;
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(this.openGLUtil, image));
                OpenGLESImageProperties openGLESImageProperties = openGLESImage.openGLESImageProperties;
                openGLESImageProperties.scaleX2 = ((cast(float) (width)) / cast(float) (openGLESImage.getWidth()));
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2;
                openGLESImageProperties.scaleY2 = ((cast(float) (height)) / cast(float) (openGLESImage.getHeight()));
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2;
                if (jstring_startsWith(image.getName(), this.INFORMATION)) {
                    openGLESImage.openGLESImageTranslate = new OpenGLESDeviceImageTranslate();
                    OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate = jcast!(OpenGLESDeviceImageTranslate)(openGLESImage.openGLESImageTranslate);
                    openGLESDeviceImageTranslate.translateX = cast(float) (displayInfoSingleton.getLastWidth()) / 1.4f / openGLESImageProperties.scaleX;
                    openGLESDeviceImageTranslate.translateY = cast(float) (displayInfoSingleton.getLastHeight() / 4) / openGLESImageProperties.scaleY;
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25f;
                } else {
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f;
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f;
                    if (jstring_startsWith(image.getName(), this.LEADERBOARD)) {
                        openGLESImage.openGLESImageTranslate = new OpenGLESDeviceImageTranslate();
                        OpenGLESDeviceImageTranslate openGLESDeviceImageTranslate = jcast!(OpenGLESDeviceImageTranslate)(openGLESImage.openGLESImageTranslate);
                        openGLESDeviceImageTranslate.translateX = cast(float) (-displayInfoSingleton.getLastWidth() / 40) / openGLESImageProperties.scaleX;
                    }
                    if (jstring_startsWith(image.getName(), this.LEADERBOARD)) {
                    } else {
                        openGLESImageProperties.scaleX = 1.0f;
                        openGLESImageProperties.scaleY = 1.0f;
                    }
                }
                image = SwtOpenGLESImageBridge.asImage(openGLESImage);
            }
        } else {
            if (originalImage2.isMutable() && mutable) {
                SwtMutableImage originalMutableImage = jcast!(SwtMutableImage)(originalImage2);
                if (originalMutableImage.getImage() !is null) {
                    ImageData imageData2 = originalMutableImage.image.getImageData();
                    ImageData imageData = imageData2.scaledTo(width, height);
                    image = new SwtMutableImage(SwtDeviceComponent.createImage(imageData));
                } else {
                    image = new SwtMutableImage(originalMutableImage.getName(), new PostLoadSwtMutableImageProcessor(originalMutableImage));
                }
            } else {
                SwtImmutableImage originalImmutableImage = jcast!(SwtImmutableImage)(originalImage2);
                if (originalImmutableImage.getImage() !is null) {
                    ImageData imageData2 = originalImmutableImage.image.getImageData();
                    ImageData imageData = imageData2.scaledTo(width, height);
                    image = new SwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData));
                } else {
                    image = new SwtImmutableImage(originalImmutableImage.getName(), new PostLoadSwtImmutableImageProcessor(originalImmutableImage));
                }
            }
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image);
        }
        return image;
    }
    

    Image createImageScale(Image originalImage, float canvasScale, bool resize)
    {
        if (!this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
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
        Image image = this.createImageWH(originalImage, newWidth, newHeight, true);
        if (image.isMutable()) {
            ImageData originalImageData = (jcast!(org_eclipse_swt_graphics_Image.Image)(originalImage.getImage())).getImageData();
            SwtMutableImage mutableImage2 = jcast!(SwtMutableImage)(image);
            int halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            int[] originalPixelArray = new int[](originalImage.getWidth() * originalImage.getHeight());
            int[] newPixelArray = new int[](image.getWidth() * image.getHeight());
            int width = originalImage.getWidth();
            int height = originalImage.getHeight();
            for (int i = 0; i < height; i++) {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int index = halfWidthDelta; index < width; index++) {
                for (int index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            (jcast!(org_eclipse_swt_graphics_Image.Image)(mutableImage2.getImage())).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        } else {
            SwtImmutableImage originalImmutableImage = jcast!(SwtImmutableImage)(image);
            ImageData originalImageData = (jcast!(org_eclipse_swt_graphics_Image.Image)(originalImage.getImage())).getImageData();
            int halfWidthDelta = (newWidth - originalImage.getWidth()) / 2;
            int halfHeightDelta = (newHeight - originalImage.getHeight()) / 2;
            int[] originalPixelArray = new int[](originalImage.getWidth() * originalImage.getHeight());
            int[] newPixelArray = new int[](image.getWidth() * image.getHeight());
            int width = originalImage.getWidth();
            int height = originalImage.getHeight();
            for (int i = 0; i < height; i++) {
                originalImageData.getPixels(0, i, width, originalPixelArray, (i * width));
            }
            for (int index = halfWidthDelta; index < width; index++) {
                for (int index2 = halfHeightDelta; index2 < height; index2++) {
                    newPixelArray[index + (index2 * width)] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width)];
                }
            }
            (jcast!(org_eclipse_swt_graphics_Image.Image)(originalImmutableImage.getImage())).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0);
            return image;
        }
        return null;
    }
}

