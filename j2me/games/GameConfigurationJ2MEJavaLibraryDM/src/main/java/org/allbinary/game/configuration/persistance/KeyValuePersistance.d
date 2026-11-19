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
module org_allbinary_game_configuration_persistance_KeyValuePersistance;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_ByteArrayOutputStream;
static import java_io_DataInputStream;
static import java_io_DataOutputStream;
static import javax_microedition_rms_RecordEnumeration;
static import javax_microedition_rms_RecordStore;
static import org_allbinary_TsUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_game_configuration_persistance_BasicPersitance;
static import org_allbinary_game_configuration_persistance_NullRecordStore;
static import org_allbinary_game_configuration_persistance_NullRecordFilter;
static import org_allbinary_game_configuration_persistance_NullRecordComparator;

class KeyValuePersistance : org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias DataOutputStream = java_io_DataOutputStream.DataOutputStream;
    alias RecordEnumeration = javax_microedition_rms_RecordEnumeration.RecordEnumeration;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias BasicPersitance = org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance;
    alias NullRecordStore = org_allbinary_game_configuration_persistance_NullRecordStore.NullRecordStore;
    alias NullRecordFilter = org_allbinary_game_configuration_persistance_NullRecordFilter.NullRecordFilter;
    alias NullRecordComparator = org_allbinary_game_configuration_persistance_NullRecordComparator.NullRecordComparator;
    private TsUtil tsUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_KeyValuePersistance()
{
    this.tsUtil = TsUtil.getInstance();
}
    

    this(string recordId)
    {
        super(recordId);
        this.jfields_KeyValuePersistance();
    }
    

    void loadAll(AbeClientInformationInterface abeClientInformation)
    {
        this.loadAllSize(abeClientInformation, 1);
    }
    

    void loadAllSize(AbeClientInformationInterface abeClientInformation, int size)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            ABHashtable hashtable;
            string name;
            string value;
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            StringMaker stringBuffer = new StringMaker();
            byte[] recordAsBytes;
            ByteArrayInputStream byteArrayInputStream;
            DataInputStream inputStream;
            while (recordEnum.hasNextElement()) {
                int id = recordEnum.nextRecordId();
                stringBuffer.delete_(0, stringBuffer.length());
                this.logUtil.putF(jstr(stringBuffer.append(this.persistanceStrings.LOADING_ID).appendint(id)), this, this.persistanceStrings.LOAD_ALL);
                recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                if (recordAsBytes !is null) {
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    hashtable = new ABHashtable();
                    for (int index = 0; index < size; index++) {
                        name = inputStream.readUTF();
                        inputStream.readUTF();
                        value = inputStream.readUTF();
                        hashtable.put(name, value);
                    }
                    this.valueList.add(hashtable);
                    this.idList.add(smallIntegerSingletonFactory.getAt(id));
                }
            }
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            if (recordStore !is null) {
                PreLogUtil.put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.persistanceStrings.LOAD_ALL);
                recordStore.closeRecordStore();
            }
        }
    }
    

    void save(AbeClientInformationInterface abeClientInformation, ABHashtable hashtable)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            this.logUtil.putF(jstr(new StringMaker().append(this.persistanceStrings.SAVING).append(StringUtil.getInstance().toString(hashtable))), this, this.commonStrings.SAVE);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
            string value;
            CommonSeps commonSeps = CommonSeps.getInstance();
            JObject[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
            JObject anyType;
            int size = cast(int) objectArray.length;
            for (int index = 0; index < size; index++) {
                outputStream.writeUTF(jstringOf(objectArray[index]));
                outputStream.writeUTF(commonSeps.EQUALS);
                anyType = objectArray[index];
                value = jstringOf(hashtable.get(anyType));
                outputStream.writeUTF(value);
            }
            TsUtil tsUtil = TsUtil.getInstance();
            byte[] savedGameBytes = tsUtil.getByteArray(jstr(byteArrayOutputStream));
            recordStore.addRecord(savedGameBytes, 0, cast(int) savedGameBytes.length);
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            if (recordStore !is null) {
                PreLogUtil.put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.SAVE);
                recordStore.closeRecordStore();
            }
        }
    }
    

    ABHashtable get(int index)
    {
        ABHashtable hashtable = jcast!(ABHashtable)(this.valueList.objectArray[index]);
        return hashtable;
    }
}

