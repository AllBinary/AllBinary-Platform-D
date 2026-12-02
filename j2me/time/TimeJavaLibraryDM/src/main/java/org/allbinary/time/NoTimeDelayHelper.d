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
module org_allbinary_time_NoTimeDelayHelper;

import jall;
static import org_allbinary_time_TimeDelayHelper;

class NoTimeDelayHelper : org_allbinary_time_TimeDelayHelper.TimeDelayHelper
{
    alias TimeDelayHelper = org_allbinary_time_TimeDelayHelper.TimeDelayHelper;
    private static __gshared NoTimeDelayHelper jcell_SINGLETON;
    static ref NoTimeDelayHelper SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new NoTimeDelayHelper();
}
    static if (__traits(hasMember, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTimeTNT") && __traits(getOverloads, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTimeTNT").length > 0) alias isTimeTNT = org_allbinary_time_TimeDelayHelper.TimeDelayHelper.isTimeTNT;
    static if (__traits(hasMember, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTimeSinceTNT") && __traits(getOverloads, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTimeSinceTNT").length > 0) alias isTimeSinceTNT = org_allbinary_time_TimeDelayHelper.TimeDelayHelper.isTimeSinceTNT;
    static if (__traits(hasMember, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTime") && __traits(getOverloads, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTime").length > 0) alias isTime = org_allbinary_time_TimeDelayHelper.TimeDelayHelper.isTime;
    static if (__traits(hasMember, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTimeSince") && __traits(getOverloads, org_allbinary_time_TimeDelayHelper.TimeDelayHelper, "isTimeSince").length > 0) alias isTimeSince = org_allbinary_time_TimeDelayHelper.TimeDelayHelper.isTimeSince;
    

    this()
    {
        super(0);
    }
    

    override bool isTimeTNT()
    {
        return true;
    }
    

    override bool isTimeSinceTNT(int delay)
    {
        return true;
    }
    

    override bool isTime(long currentTime)
    {
        return true;
    }
    

    override bool isTimeSince(int delay, long currentTime)
    {
        return true;
    }
}

