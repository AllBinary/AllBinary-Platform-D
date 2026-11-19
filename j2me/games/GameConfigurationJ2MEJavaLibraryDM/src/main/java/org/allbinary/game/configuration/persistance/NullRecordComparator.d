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
module org_allbinary_game_configuration_persistance_NullRecordComparator;

import jall;
static import javax_microedition_rms_RecordComparator;

class NullRecordComparator : JObjectBase, javax_microedition_rms_RecordComparator.RecordComparator
{
    alias RecordComparator = javax_microedition_rms_RecordComparator.RecordComparator;
    private static __gshared NullRecordComparator jcell_NULL_RECORD_COMPARATOR;
    static ref NullRecordComparator NULL_RECORD_COMPARATOR() { jclinit(); return jcell_NULL_RECORD_COMPARATOR; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_RECORD_COMPARATOR = new NullRecordComparator();
}
    

    int compare(byte[] rec1, byte[] rec2)
    {
        return 0;
    }
}

