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
module org_allbinary_logic_java_FileExtensionData;

import jall;

class FileExtensionData : JObjectBase
{
    string DOT_JAVA_SOURCE = ".java";
    string JAVA_SOURCE = "java";
    private static __gshared FileExtensionData jcell_instance;
    private static ref FileExtensionData instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new FileExtensionData();
}
    

    static FileExtensionData getInstance()
    {
        return FileExtensionData.instance;
    }
    

    this()
    {
    }
}

