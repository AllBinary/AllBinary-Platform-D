/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_configuration_persistance_NullRecordFilter;

import jall;
static import javax_microedition_rms_RecordFilter;

class NullRecordFilter : JObjectBase, javax_microedition_rms_RecordFilter.RecordFilter
{
    alias RecordFilter = javax_microedition_rms_RecordFilter.RecordFilter;
    private static __gshared NullRecordFilter jcell_NULL_RECORD_FILTER;
    static ref NullRecordFilter NULL_RECORD_FILTER() { jclinit(); return jcell_NULL_RECORD_FILTER; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_RECORD_FILTER = new NullRecordFilter();
}
    

    bool matches(byte[] candidate)
    {
        return true;
    }
}

