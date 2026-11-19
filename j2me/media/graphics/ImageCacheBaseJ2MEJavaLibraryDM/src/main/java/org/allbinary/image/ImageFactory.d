/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_image_ImageFactory;

import jall;
static import java_io_InputStream;
static import javax_microedition_lcdui_Image;
static import org_allbinary_MIDPUtil;

//ImageCacheBaseJavaLibrary - J2ME
class ImageFactory : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias MIDPUtil = org_allbinary_MIDPUtil.MIDPUtil;
    private static __gshared ImageFactory jcell_instance;
    private static ref ImageFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ImageFactory();
}
    

    static ImageFactory getInstance()
    {
        return ImageFactory.instance;
    }
    

    Image createImageUrl(string url)
    {
        return Image.createImage(url);
    }
    

    Image createImage(string caller, int width, int height)
    {
        return MIDPUtil.getInstance().createImageWH(width, height);
    }
    

    Image createImageFromInputStream(JObject key, InputStream inputStream)
    {
        Image image = MIDPUtil.getInstance().createImageFromInputStream(inputStream);
        return image;
    }
    

    Image createImageFromInputStream(InputStream inputStream)
    {
        return MIDPUtil.getInstance().createImageFromInputStream(inputStream);
    }
}

