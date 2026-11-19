/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2023 AllBinary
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
module org_allbinary_media_image_ImageJ2MEScaleUtil;

import jall;
static import javax_microedition_lcdui_Image;

class ImageJ2MEScaleUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    private static __gshared ImageJ2MEScaleUtil jcell_instance;
    private static ref ImageJ2MEScaleUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageJ2MEScaleUtil();
}
    

    static ImageJ2MEScaleUtil getInstance()
    {
        return ImageJ2MEScaleUtil.instance;
    }
    

    this()
    {
    }
    

    Image[] scaleArray(Image[] images, int width, int height)
    {
        Image[] scaledImages = new Image[](cast(int) images.length);
        for (int index = cast(int) images.length; --index >= 0; ) {
            scaledImages[index] = this.scale(images[index], width, height);
        }
        return scaledImages;
    }
    

    Image scale(Image image, int width, int height)
    {
        int sourceWidth = image.getWidth();
        int sourceHeight = image.getHeight();
        int[] originalData = new int[](image.getWidth() * image.getHeight());
        image.getRGB(originalData, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight());
        int[] scaledData = new int[](width * height);
        int heightRatioFactor = (8 * sourceHeight) / height;
        int widthRatioFactor = (8 * sourceWidth) / width;
        int scaledIndex = cast(int) scaledData.length - 1;
        int dx;
        int dy;
        for (int index = height; --index >= 0; ) {
            dy = (index * heightRatioFactor) >> 3;
            for (int index2 = width; --index2 >= 0; ) {
                dx = (index2 * widthRatioFactor) >> 3;
                scaledData[scaledIndex--] = originalData[(sourceWidth * dy) + dx];
            }
        }
        Image scaledImage = Image.createRGBImage(scaledData, width, height, true);
        return scaledImage;
    }
}

