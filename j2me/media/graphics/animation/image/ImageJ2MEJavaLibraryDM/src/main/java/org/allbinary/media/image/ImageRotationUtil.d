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
static import org_allbinary_graphics_Anchor;

class ImageRotationUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Anchor = org_allbinary_graphics_Anchor.Anchor;
    private int anchor;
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
    this.anchor = Anchor.TOP_LEFT;
}
    

    static ImageRotationUtil getInstance()
    {
        return ImageRotationUtil.instance;
    }
    

    this()
    {
        this.jfields_ImageRotationUtil();
    }
    

    Image createRotatedImage(Image originalImage, int rotationInDegrees)
    {
        return originalImage;
    }
}

