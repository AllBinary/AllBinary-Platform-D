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
module org_allbinary_emulator_device_TrueTypeFontUtil;

import jall;
static import javax_microedition_khronos_opengles_GL10;
static import javax_microedition_lcdui_Image;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_image_opengles_OpenGLESImage;
static import org_allbinary_emulator_device_TrueTypeFontUtilBase;

class TrueTypeFontUtil : org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase
{
    alias GL10 = javax_microedition_khronos_opengles_GL10.GL10;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias OpenGLESImage = org_allbinary_image_opengles_OpenGLESImage.OpenGLESImage;
    alias TrueTypeFontUtilBase = org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase;
    OpenGLESImage fontImage;
    private static __gshared TrueTypeFontUtil jcell_instance;
    private static ref TrueTypeFontUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TrueTypeFontUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TrueTypeFontUtil()
{
    this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
}
    static if (__traits(hasMember, org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase, "getAsTextureSize") && __traits(getOverloads, org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase, "getAsTextureSize").length > 0) alias getAsTextureSize = org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase.getAsTextureSize;
    static if (__traits(hasMember, org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase, "getCellSize") && __traits(getOverloads, org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase, "getCellSize").length > 0) alias getCellSize = org_allbinary_emulator_device_TrueTypeFontUtilBase.TrueTypeFontUtilBase.getCellSize;
    

    static TrueTypeFontUtil getInstance()
    {
        return TrueTypeFontUtil.instance;
    }
    

    this()
    {
        super(1);
        this.jfields_TrueTypeFontUtil();
    }
    

    override int getAsTextureSize(int textureSize)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override int getCellSize(int cellSize)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    Image getFontBitmap(string filename, int fontSize, int cellSize, BasicColor basicColor)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    void saveFontAtlasAsFile()
    {
    }
    

    Image getFontBitmapGL(GL10 gl, string filename, int cellSize, BasicColor basicColor)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int[] getFontWidths(string filename, int fontSize)
    {
        throw jthrowable(new JRuntimeException());
    }
}

