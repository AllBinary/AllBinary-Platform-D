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
module org_allbinary_graphics_threed_SWTJOGLProcessor;

import jall;
static import javax_microedition_lcdui_Font;
static import javax_microedition_midlet_MIDlet;
static import org_allbinary_graphics_threed_GLHolder;
static import org_allbinary_graphics_threed_RatioProcessor;

//SWTWithoutJOGL
class SWTJOGLProcessor : JObjectBase, Runnable
{
    alias Font = javax_microedition_lcdui_Font.Font;
    alias MIDlet = javax_microedition_midlet_MIDlet.MIDlet;
    alias GLHolder = org_allbinary_graphics_threed_GLHolder.GLHolder;
    alias RatioProcessor = org_allbinary_graphics_threed_RatioProcessor.RatioProcessor;
    GLHolder glHolder;
    private static __gshared SWTJOGLProcessor jcell_instance;
    private static ref SWTJOGLProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new SWTJOGLProcessor();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_SWTJOGLProcessor()
{
    this.glHolder = new class GLHolder
    {

        override void run(JObject renderer)
        {
        }
    };
}

this()
{
    this.jfields_SWTJOGLProcessor();
}
    

    static SWTJOGLProcessor getInstance()
    {
        return SWTJOGLProcessor.instance;
    }
    

    void init_(JObject display, JObject comp)
    {
    }
    

    bool isHolderCreated()
    {
        return glHolder.isCreated;
    }
    

    void setRenderer(JObject renderer)
    {
    }
    

    bool isJOGL()
    {
        return false;
    }
    

    void createSurface()
    {
    }
    

    void onSurfaceCreated()
    {
    }
    

    void onSurfaceChangedForEvent(JObject event)
    {
    }
    

    void onSurfaceChanged()
    {
    }
    

    void onSurfaceChangedWH(int width, int height)
    {
    }
    

    void addListener()
    {
    }
    

    void addListeners(MIDlet midlet)
    {
    }
    

    void run()
    {
    }
    

    void clear()
    {
    }
    

    void setCustom(int width, int height, float ratio)
    {
    }
    

    void setRatioProcessor(RatioProcessor ratioProcessor)
    {
    }
    

    int charWidth(Font font, wchar ch)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int charsWidth(Font font, wchar[] ch, int offset, int length)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int stringWidth(Font font, string str)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    int substringWidth(Font font, string str, int offset, int len)
    {
        throw jthrowable(new JRuntimeException());
    }
}

