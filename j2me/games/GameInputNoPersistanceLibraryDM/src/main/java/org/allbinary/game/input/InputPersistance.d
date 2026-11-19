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
module org_allbinary_game_input_InputPersistance;

import jall;
static import javax_microedition_rms_RecordEnumeration;
static import javax_microedition_rms_RecordStore;
static import org_allbinary_game_configuration_persistance_BasicPersitance;
static import org_allbinary_game_configuration_persistance_NullRecordComparator;
static import org_allbinary_game_configuration_persistance_NullRecordFilter;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_input_Input;

//GameInputNoPersistanceLibrary
class InputPersistance : org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance
{
    alias RecordEnumeration = javax_microedition_rms_RecordEnumeration.RecordEnumeration;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias BasicPersitance = org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance;
    alias NullRecordComparator = org_allbinary_game_configuration_persistance_NullRecordComparator.NullRecordComparator;
    alias NullRecordFilter = org_allbinary_game_configuration_persistance_NullRecordFilter.NullRecordFilter;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias Input = org_allbinary_game_input_Input.Input;
    private HashtableUtil hashtableUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputPersistance()
{
    this.hashtableUtil = HashtableUtil.getInstance();
}
    

    this(string name)
    {
        super(name);
        this.jfields_InputPersistance();
    }
    

    void loadAll(AbeClientInformationInterface abeClientInformation)
    {
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
        ABHashtable hashtable;
        StringMaker stringBuffer = new StringMaker();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        int id;
        while (recordEnum.hasNextElement()) {
            id = recordEnum.nextRecordId();
            stringBuffer.delete_(0, stringBuffer.length());
            this.logUtil.putF(jstr(stringBuffer.append(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL);
            hashtable = StdUtil.getInstance().createHashtable();
            this.valueList.add(hashtable);
            this.idList.add(smallIntegerSingletonFactory.getAt(id));
        }
        recordStore.closeRecordStore();
    }
    

    void save(AbeClientInformationInterface abeClientInformation, ABHashtable hashtable)
    {
        PreLogUtil.put(jstr(new StringMaker().append(this.persistanceStrings.NOT_SAVING).append(StringUtil.getInstance().toString(hashtable))), this, this.commonStrings.SAVE);
        RecordStore recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
        Input gameActionInput;
        BasicArrayList list;
        Input input;
        JObject[] inputObjectArray = this.hashtableUtil.getKeysAsArray(hashtable);
        int size = cast(int) inputObjectArray.length;
        for (int index = 0; index < size; index++) {
            gameActionInput = jcast!(Input)(inputObjectArray[index]);
            list = jcast!(BasicArrayList)(hashtable.get(inputObjectArray[index]));
            for (int index2 = 0; index2 < list.size(); index2++) {
                input = jcast!(Input)(list.get(index2));
            }
        }
        recordStore.closeRecordStore();
    }
}

