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
module org_allbinary_image_opengles_OpenGLESImageExclusionUtil;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class OpenGLESImageExclusionUtil : JObjectBase
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    BasicArrayList list;
    private static __gshared OpenGLESImageExclusionUtil jcell_instance;
    private static ref OpenGLESImageExclusionUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLESImageExclusionUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESImageExclusionUtil()
{
    this.list = new BasicArrayListD();
}

this()
{
    this.jfields_OpenGLESImageExclusionUtil();
}
    

    static OpenGLESImageExclusionUtil getInstance()
    {
        return OpenGLESImageExclusionUtil.instance;
    }
    

    bool isCustomScaling(Image image)
    {
        return false;
    }
}

