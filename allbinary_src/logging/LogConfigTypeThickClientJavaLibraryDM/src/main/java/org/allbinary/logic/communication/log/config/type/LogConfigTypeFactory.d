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
module org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory;

import jall;
static import org_allbinary_logic_communication_log_config_type_LogConfigType;
static import org_allbinary_logic_communication_log_config_type_LogConfigTypes;

class LogConfigTypeFactory : JObjectBase
{
    alias LogConfigType = org_allbinary_logic_communication_log_config_type_LogConfigType.LogConfigType;
    alias LogConfigTypes = org_allbinary_logic_communication_log_config_type_LogConfigTypes.LogConfigTypes;
    private string NO_DESCRIPTION = "No Description";
    LogConfigType OS;
    LogConfigType FACTORYERROR;
    LogConfigType FILE;
    LogConfigType FILEERROR;
    LogConfigType IDLOGGING;
    LogConfigType REPLACE;
    LogConfigType REPLACE_INFO;
    LogConfigType REPLACEERROR;
    private static __gshared LogConfigTypeFactory jcell_instance;
    private static ref LogConfigTypeFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new LogConfigTypeFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_LogConfigTypeFactory()
{
    this.OS = new LogConfigType("Operating System", this.NO_DESCRIPTION);
    this.FACTORYERROR = new LogConfigType("Factory Error", this.NO_DESCRIPTION);
    this.FILE = new LogConfigType("File", this.NO_DESCRIPTION);
    this.FILEERROR = new LogConfigType("File Error", this.NO_DESCRIPTION);
    this.IDLOGGING = new LogConfigType("ID Logging", this.NO_DESCRIPTION);
    this.REPLACE = new LogConfigType("Replace", this.NO_DESCRIPTION);
    this.REPLACE_INFO = new LogConfigType("Replace Info", this.NO_DESCRIPTION);
    this.REPLACEERROR = new LogConfigType("Replace Error", this.NO_DESCRIPTION);
}
    

    static LogConfigTypeFactory getInstance()
    {
        return LogConfigTypeFactory.instance;
    }
    

    this()
    {
        this.jfields_LogConfigTypeFactory();
        LogConfigTypes.LOGGING.add(OS);
        LogConfigTypes.LOGGING.add(this.FACTORYERROR);
    }
}

