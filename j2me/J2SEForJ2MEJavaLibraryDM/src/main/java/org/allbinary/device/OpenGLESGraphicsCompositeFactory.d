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
module org_allbinary_device_OpenGLESGraphicsCompositeFactory;

import jall;
static import org_allbinary_device_OpenGLESGraphicsFactory;

class OpenGLESGraphicsCompositeFactory : JObjectBase
{
    alias OpenGLESGraphicsFactory = org_allbinary_device_OpenGLESGraphicsFactory.OpenGLESGraphicsFactory;
    private OpenGLESGraphicsFactory openGLESGraphicsFactory;
    private static __gshared OpenGLESGraphicsCompositeFactory jcell_instance;
    private static ref OpenGLESGraphicsCompositeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OpenGLESGraphicsCompositeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_OpenGLESGraphicsCompositeFactory()
{
    this.openGLESGraphicsFactory = new OpenGLESGraphicsFactory();
}

this()
{
    this.jfields_OpenGLESGraphicsCompositeFactory();
}
    

    static OpenGLESGraphicsCompositeFactory getInstance()
    {
        return OpenGLESGraphicsCompositeFactory.instance;
    }
    

    void set(OpenGLESGraphicsFactory openGLESGraphicsFactory)
    {
        this.openGLESGraphicsFactory = openGLESGraphicsFactory;
    }
    

    OpenGLESGraphicsFactory get()
    {
        return this.openGLESGraphicsFactory;
    }
}

