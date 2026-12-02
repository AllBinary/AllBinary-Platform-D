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
module org_allbinary_media_image_ImageCompleteUtil;

import jall;
static import javax_microedition_lcdui_Image;

class ImageCompleteUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    private static __gshared ImageCompleteUtil jcell_instance;
    private static ref ImageCompleteUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageCompleteUtil();
}
    

    static ImageCompleteUtil getInstance()
    {
        return ImageCompleteUtil.instance;
    }
    

    void waitForImage(Image image, string name)
    {
    }
}

