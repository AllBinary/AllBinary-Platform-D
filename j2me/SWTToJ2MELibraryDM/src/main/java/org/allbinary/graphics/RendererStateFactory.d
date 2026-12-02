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
module org_allbinary_graphics_RendererStateFactory;

import jall;

class RendererStateFactory : JObjectBase
{
    private bool loaded = false;
    private bool surfaceChanged = false;
    private static __gshared RendererStateFactory jcell_instance;
    private static ref RendererStateFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new RendererStateFactory();
}
    

    static RendererStateFactory getInstance()
    {
        return RendererStateFactory.instance;
    }
    

    void setLoaded(bool loaded)
    {
        this.loaded = loaded;
    }
    

    bool isLoaded()
    {
        return this.loaded;
    }
    

    void setSurfaceChanged(bool initialized)
    {
        this.surfaceChanged = initialized;
    }
    

    bool isSurfaceChanged()
    {
        return this.surfaceChanged;
    }
}

