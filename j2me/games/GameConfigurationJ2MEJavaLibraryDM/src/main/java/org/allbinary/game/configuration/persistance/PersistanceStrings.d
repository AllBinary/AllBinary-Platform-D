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
module org_allbinary_game_configuration_persistance_PersistanceStrings;

import jall;

class PersistanceStrings : JObjectBase
{
    string SAVING = "Saving: ";
    string NUMBER_OF_RECORDS = "Number of records: ";
    string LOADING_ID = "Loading data with id: ";
    string LOAD_ALL = "loadAll";
    string DELETING_WITH_ID = "Deleting data with id: ";
    string CLOSING_RECORDSTORE = "Closing RecordStore";
    string NOT_SAVING = "Not Saving: ";
    string ERROR_LOADING = "Error Loading gameActionInput: ";
    string ERROR_LOADING_ID = "Error Loading id: ";
    string ID = " id: ";
    string GAME_ACTION_INPUT = " GameActionInput: ";
    private static __gshared PersistanceStrings jcell_instance;
    private static ref PersistanceStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PersistanceStrings();
}
    

    static PersistanceStrings getInstance()
    {
        return PersistanceStrings.instance;
    }
}

