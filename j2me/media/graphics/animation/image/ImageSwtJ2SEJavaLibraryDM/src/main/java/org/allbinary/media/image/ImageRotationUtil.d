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
module org_allbinary_media_image_ImageRotationUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_eclipse_swt_graphics_GC;
static import org_microemu_device_swt_SwtMutableImage;
static import org_allbinary_media_image_ImageSwtRotationUtil;
static import org_allbinary_media_image_SwtOpenGLESImageBridge;

class ImageRotationUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias GC = org_eclipse_swt_graphics_GC.GC;
    alias SwtMutableImage = org_microemu_device_swt_SwtMutableImage.SwtMutableImage;
    alias ImageSwtRotationUtil = org_allbinary_media_image_ImageSwtRotationUtil.ImageSwtRotationUtil;
    alias SwtOpenGLESImageBridge = org_allbinary_media_image_SwtOpenGLESImageBridge.SwtOpenGLESImageBridge;
    private ImageSwtRotationUtil imageSwtRotationUtil;
    private Features features;
    private static __gshared ImageRotationUtil jcell_instance;
    private static ref ImageRotationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageRotationUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ImageRotationUtil()
{
    this.imageSwtRotationUtil = ImageSwtRotationUtil.getInstance();
    this.features = Features.getInstance();
}
    

    static ImageRotationUtil getInstance()
    {
        return ImageRotationUtil.instance;
    }
    

    this()
    {
        this.jfields_ImageRotationUtil();
    }
    

    void rotateImage(Image originalImage, Image image, int totalAngle)
    {
        Image originalImage2 = originalImage;
        if (this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL)) {
            if (image.getType() >= OpenGLESImage.TYPE) {
                OpenGLESImage openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image);
                openGLESImage.openGLESImageProperties.angle = totalAngle;
                return;
            } else {
                PreLogUtil.put("OpenGL but image is: " ~ jstr(image) ~ " type: " ~ jstr(image.getType()), this, "rotateImage");
            }
        }
        org_eclipse_swt_graphics_Image.Image originalSwtImage = (jcast!(org_eclipse_swt_graphics_Image.Image)(originalImage2.getImage()));
        GC gc = null;
        org_eclipse_swt_graphics_Image.Image copySwtImage = null;
        if (image.isMutable()) {
            SwtMutableImage swtImage = jcast!(SwtMutableImage)(image);
            copySwtImage = jcast!(org_eclipse_swt_graphics_Image.Image)(swtImage.getImage());
            gc = swtImage.getGc();
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle);
        } else {
            PreLogUtil.put("No rotation for: " ~ jstr(image), this, "rotateImage");
        }
    }
    

    Image createRotatedImage(Image originalImage, int rotationInDegrees)
    {
        return originalImage;
    }
}

