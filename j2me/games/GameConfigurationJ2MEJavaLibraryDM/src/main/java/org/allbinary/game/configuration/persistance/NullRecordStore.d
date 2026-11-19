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
module org_allbinary_game_configuration_persistance_NullRecordStore;

import jall;
static import javax_microedition_rms_RecordStore;

class NullRecordStore : javax_microedition_rms_RecordStore.RecordStore
{
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    private static __gshared NullRecordStore jcell_NULL_RECORD_STORE;
    static ref NullRecordStore NULL_RECORD_STORE() { jclinit(); return jcell_NULL_RECORD_STORE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_RECORD_STORE = new NullRecordStore();
}
}

