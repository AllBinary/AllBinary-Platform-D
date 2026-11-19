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
module org_allbinary_thread_ThreadPoolStrings;

import jall;

class ThreadPoolStrings : JObjectBase
{
    string ADD_TASK = "addTask";
    string START_TASK = "Started Task: ";
    string COMPLETE_TASK = "Completed Task: ";
    private static __gshared ThreadPoolStrings jcell_instance;
    private static ref ThreadPoolStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ThreadPoolStrings();
}
    

    static ThreadPoolStrings getInstance()
    {
        return ThreadPoolStrings.instance;
    }
}

