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

class OpenGLImageSpecificFactory : JObjectBase
{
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
    

    static OpenGLImageSpecificFactory getInstance()
    {
        return OpenGLImageSpecificFactory.instance;
    }
}

