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
module org_allbinary_image_opengles_OpenGLImageSpecificFactory;

import jall;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_image_opengles_OpenGLImageFactory;

class OpenGLImageSpecificFactory : JObjectBase
{
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias OpenGLImageFactory = org_allbinary_image_opengles_OpenGLImageFactory.OpenGLImageFactory;
    private OpenGLImageFactory imageFactory;
    bool updating = false;
    private static __gshared OpenGLImageSpecificFactory jcell_instance;
    private static ref OpenGLImageSpecificFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLImageSpecificFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLImageSpecificFactory()
{
    this.imageFactory = OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY;
}

this()
{
    this.jfields_OpenGLImageSpecificFactory();
}
    

    static OpenGLImageSpecificFactory getInstance()
    {
        return OpenGLImageSpecificFactory.instance;
    }
    

    void setImageFactory(OpenGLImageFactory imageFactory)
    {
        this.imageFactory = imageFactory;
        PreLogUtil.put(jstr(new StringMaker().append("Selected Image Factory: ").append(StringUtil.getInstance().toString(this.imageFactory))), this, "setImageFactory");
    }
    

    OpenGLImageFactory getImageFactory()
    {
        return this.imageFactory;
    }
}

