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
module org_allbinary_globals_PATH_GLOBALS;

import jall;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;

class PATH_GLOBALS : JObjectBase
{
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    string DATA_PATH;
    string INIT_PATH;
    string VIEWS_PATH;
    string LOG_PATH;
    string BACKUP_PATH;
    private static __gshared PATH_GLOBALS jcell_instance;
    private static ref PATH_GLOBALS instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PATH_GLOBALS();
}
    

    static PATH_GLOBALS getInstance()
    {
        return PATH_GLOBALS.instance;
    }
    

    this()
    {
        StringMaker stringBuffer = new StringMaker();
        AbPathData abPathData = AbPathData.getInstance();
        stringBuffer.append("data");
        stringBuffer.append(abPathData.SEPARATOR);
        this.DATA_PATH = jstr(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.DATA_PATH);
        stringBuffer.append(CommonStrings.getInstance().INIT);
        stringBuffer.append(abPathData.SEPARATOR);
        this.INIT_PATH = jstr(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.DATA_PATH);
        stringBuffer.append("log");
        stringBuffer.append(abPathData.SEPARATOR);
        this.LOG_PATH = jstr(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.DATA_PATH);
        stringBuffer.append("backup");
        stringBuffer.append(abPathData.SEPARATOR);
        this.BACKUP_PATH = jstr(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.INIT_PATH);
        stringBuffer.append("views");
        stringBuffer.append(abPathData.SEPARATOR);
        this.VIEWS_PATH = jstr(stringBuffer);
    }
}

