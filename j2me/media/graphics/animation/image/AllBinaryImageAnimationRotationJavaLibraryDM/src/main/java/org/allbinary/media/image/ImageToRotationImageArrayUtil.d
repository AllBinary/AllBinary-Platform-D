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
module org_allbinary_media_image_ImageToRotationImageArrayUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_media_image_ImageRotationUtil;

class ImageToRotationImageArrayUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias ImageRotationUtil = org_allbinary_media_image_ImageRotationUtil.ImageRotationUtil;
    private static __gshared ImageToRotationImageArrayUtil jcell_instance;
    private static ref ImageToRotationImageArrayUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageToRotationImageArrayUtil();
}
    

    static ImageToRotationImageArrayUtil getInstance()
    {
        return ImageToRotationImageArrayUtil.instance;
    }
    

    this()
    {
    }
    

    Image[] generate(Image image, int angleIncrement, int totalAngle)
    {
        ImageRotationUtil imageRotationUtil = ImageRotationUtil.getInstance();
        int totalFrames = totalAngle / angleIncrement;
        Image[] imageArray = new Image[](totalFrames);
        imageArray[0] = image;
        for (int index = 1; index < totalFrames; index++) {
            imageArray[index] = imageRotationUtil.createRotatedImage(image, index * angleIncrement);
        }
        return imageArray;
    }
}

