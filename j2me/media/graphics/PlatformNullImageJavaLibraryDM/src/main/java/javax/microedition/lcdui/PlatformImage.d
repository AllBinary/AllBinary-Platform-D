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
module javax_microedition_lcdui_PlatformImage;

import jall;
static import org_allbinary_logic_NullUtil;
static import javax_microedition_lcdui_NullImage;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_Graphics;

//PlatformNullImageJavaLibrary
class PlatformImage : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias NullImage = javax_microedition_lcdui_NullImage.NullImage;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    

    JObject getImage(JObject graphicsSurface2)
    {
        return jboxAny(NullImage.NULL_IMAGE);
    }
    

    int getSurfaceWidth(JObject graphicsSurface2, int width)
    {
        return width;
    }
    

    int getSurfaceHeight(JObject graphicsSurface2, int height)
    {
        return height;
    }
    

    int getWidth(Image image, int width)
    {
        return width;
    }
    

    int getHeight(Image image, int height)
    {
        return height;
    }
    

    Graphics getGraphics(JObject graphicsSurface, int width, int height, Image image)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void drawImage(Image image, int x, int y, int anchor, Graphics g2, JObject g)
    {
    }
    

    void drawRegion(Image image, int x_src, int y_src, int width, int height, int transform, int x_dst, int y_dst, int anchor, Graphics g)
    {
    }
    

    void getRGB(int[] argb, int offset, int scanlength, int x, int y, int width, int height, Image image)
    {
    }
    

    void setRGB(int[] argb, int offset, int scanlength, int x, int y, int width, int height, Image image)
    {
    }
    

    int[] getData(Image image)
    {
        return NullUtil.getInstance().NULL_INT_ARRAY;
    }
}

