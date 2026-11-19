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
module org_allbinary_time_TimeStampUtil;

import jall;
static import java_util_Calendar;
static import java_util_Date;

//ActualPlatform
class TimeStampUtil : JObjectBase
{
    alias Calendar = java_util_Calendar.Calendar;
    alias Date = java_util_Date.Date;
    private static __gshared TimeStampUtil jcell_instance;
    private static ref TimeStampUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TimeStampUtil();
}
    

    static TimeStampUtil getInstance()
    {
        return TimeStampUtil.instance;
    }
    

    this()
    {
    }
    

    string getAsString()
    {
        Calendar calendar = Calendar.getInstance();
        Date date = calendar.getTime();
        return jstr(date);
    }
}

