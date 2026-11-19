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
module org_allbinary_image_opengles_OpenGLImageUtilBase;

import jall;
static import java_io_IOException;
static import java_io_InputStream;
static import org_allbinary_graphics_OpenGLBitmap;
static import org_allbinary_graphics_color_BasicColor;

class OpenGLImageUtilBase : JObjectBase
{
    alias JIOException = java_io_IOException.JIOException;
    alias InputStream = java_io_InputStream.InputStream;
    alias OpenGLBitmap = org_allbinary_graphics_OpenGLBitmap.OpenGLBitmap;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    

    OpenGLBitmap paint(OpenGLBitmap alphaBitmap, OpenGLBitmap originalBitmap, int index)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    OpenGLBitmap paint(OpenGLBitmap colorBitmap, OpenGLBitmap originalBitmap, int alpha, BasicColor basicColor)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    OpenGLBitmap createImage(string name)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    OpenGLBitmap createImageFromInputStream(InputStream inputStream)
    {
        throw jthrowable(new JRuntimeException());
    }
}

