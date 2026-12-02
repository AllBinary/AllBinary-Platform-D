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
module org_allbinary_thread_BaseImageLoadingProcessor;

import jall;

class BaseImageLoadingProcessor : JObjectBase
{
    private static __gshared BaseImageLoadingProcessor jcell_instance;
    private static ref BaseImageLoadingProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BaseImageLoadingProcessor();
}
    

    static BaseImageLoadingProcessor getInstance()
    {
        return BaseImageLoadingProcessor.instance;
    }
    

    void runTask()
    {
    }
}

