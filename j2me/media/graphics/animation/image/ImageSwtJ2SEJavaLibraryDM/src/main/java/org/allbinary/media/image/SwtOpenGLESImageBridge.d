// Generated Code Do Not Modify
module org_allbinary_media_image_SwtOpenGLESImageBridge;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_opengles_OpenGLUtil;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_image_opengles_OpenGLESImageExclusionUtil;

//Shares image operations between the SWT and OpenGL implementations.
final class SwtOpenGLESImageBridge : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias OpenGLUtil = org_allbinary_graphics_opengles_OpenGLUtil.OpenGLUtil;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias OpenGLESImageExclusionUtil = org_allbinary_image_opengles_OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil;
    

    this()
    {
    }
    

    static Image addImage(OpenGLUtil util, Image image)
    {
        return util.addImage(image);
    }
    

    static bool isCustomScaling(OpenGLESImageExclusionUtil util, Image image)
    {
        return util.isCustomScaling(image);
    }
    

    static OpenGLESImage getOpenGLESImage(Image image)
    {
        return jcast!(OpenGLESImage)(image);
    }
    

    static Image getBitmapImage(OpenGLESImage image)
    {
        return image.openGLBitmap.getImage();
    }
    

    static Image asImage(OpenGLESImage image)
    {
        return image;
    }
}

