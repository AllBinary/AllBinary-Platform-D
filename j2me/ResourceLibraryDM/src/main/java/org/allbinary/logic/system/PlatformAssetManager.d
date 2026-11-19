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
module org_allbinary_logic_system_PlatformAssetManager;

import jall;
static import java_io_InputStream;
static import org_allbinary_data_resource_ResourceUtil;

class PlatformAssetManager : JObjectBase
{
    alias InputStream = java_io_InputStream.InputStream;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    private static __gshared PlatformAssetManager jcell_instance;
    private static ref PlatformAssetManager instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PlatformAssetManager();
}
    

    static PlatformAssetManager getInstance()
    {
        return PlatformAssetManager.instance;
    }
    

    InputStream getResourceAsStream(string resource)
    {
        ResourceUtil resourceUtil = ResourceUtil.getInstance();
        InputStream inputStream = resourceUtil.getResourceAsStream(resource);
        return inputStream;
    }
}

