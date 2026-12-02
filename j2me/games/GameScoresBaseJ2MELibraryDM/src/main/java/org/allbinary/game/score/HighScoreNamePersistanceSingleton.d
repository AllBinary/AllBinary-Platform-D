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
module org_allbinary_game_score_HighScoreNamePersistanceSingleton;

import jall;
static import java_io_ByteArrayInputStream;
static import java_io_ByteArrayOutputStream;
static import java_io_DataInputStream;
static import java_io_DataOutputStream;
static import javax_microedition_rms_RecordEnumeration;
static import javax_microedition_rms_RecordStore;
static import javax_microedition_rms_RecordStoreException;
static import org_allbinary_TsUtil;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_configuration_persistance_NullRecordComparator;
static import org_allbinary_game_configuration_persistance_NullRecordFilter;
static import org_allbinary_game_configuration_persistance_NullRecordStore;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_java_exception_ExceptionUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_persistance_PlatformRecordIdUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class HighScoreNamePersistanceSingleton : JObjectBase
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias DataOutputStream = java_io_DataOutputStream.DataOutputStream;
    alias RecordEnumeration = javax_microedition_rms_RecordEnumeration.RecordEnumeration;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias RecordStoreException = javax_microedition_rms_RecordStoreException.RecordStoreException;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias NullRecordComparator = org_allbinary_game_configuration_persistance_NullRecordComparator.NullRecordComparator;
    alias NullRecordFilter = org_allbinary_game_configuration_persistance_NullRecordFilter.NullRecordFilter;
    alias NullRecordStore = org_allbinary_game_configuration_persistance_NullRecordStore.NullRecordStore;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias ExceptionUtil = org_allbinary_logic_java_exception_ExceptionUtil.ExceptionUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias PlatformRecordIdUtil = org_allbinary_persistance_PlatformRecordIdUtil.PlatformRecordIdUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    LogUtil logUtil;
    private TsUtil tsUtil;
    private CommonStrings commonStrings;
    private PlatformRecordIdUtil platformRecordIdUtil;
    private string RECORD_ID = "_SN";
    private string name;
    private BasicArrayList nameBasicArrayList;
    private static __gshared HighScoreNamePersistanceSingleton jcell_SINGLETON;
    private static ref HighScoreNamePersistanceSingleton SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new HighScoreNamePersistanceSingleton();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_HighScoreNamePersistanceSingleton()
{
    this.logUtil = LogUtil.getInstance();
    this.tsUtil = TsUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.platformRecordIdUtil = PlatformRecordIdUtil.getInstance();
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.nameBasicArrayList = new BasicArrayListD();
}

this()
{
    this.jfields_HighScoreNamePersistanceSingleton();
}
    

    static HighScoreNamePersistanceSingleton getInstance()
    {
        return HighScoreNamePersistanceSingleton.SINGLETON;
    }
    

    void clear()
    {
        this.name = StringUtil.getInstance().EMPTY_STRING;
    }
    

    void deleteAll(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo)
    {
        int size = this.nameBasicArrayList.size();
        for (int index = 0; index < size; index++) {
            Integer integer = jcast!(Integer)(this.nameBasicArrayList.objectArray[index]);
            this.delete_(abeClientInformation, gameInfo, integer.intValue());
        }
        this.clear();
    }
    

    private string getRecordId(AbeClientInformationInterface abeClientInformation)
    {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, this.RECORD_ID);
    }
    

    void delete_(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, int deleteId)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            this.logUtil.putF(jstr(new StringMaker().append("Deleting: ").appendint(deleteId)), this, this.commonStrings.delete_);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            recordStore.deleteRecord(deleteId);
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            if (recordStore !is null) {
                PreLogUtil.put("Closing RecordStore", this, this.commonStrings.delete_);
                recordStore.closeRecordStore();
            }
        }
    }
    

    BasicArrayList getIds()
    {
        return this.nameBasicArrayList;
    }
    

    string load(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            if (this.name == StringUtil.getInstance().EMPTY_STRING) {
                string LOADING_ID = "Loading id: ";
                recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
                RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
                SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
                byte[] recordAsBytes;
                ByteArrayInputStream byteArrayInputStream;
                DataInputStream inputStream;
                while (recordEnum.hasNextElement()) {
                    int id = recordEnum.nextRecordId();
                    this.logUtil.putF(jstr(new StringMaker().append(LOADING_ID).appendint(id)), this, this.commonStrings.LOAD);
                    recordAsBytes = this.tsUtil.getRecord(recordStore, id);
                    byteArrayInputStream = new ByteArrayInputStream(recordAsBytes);
                    inputStream = new DataInputStream(byteArrayInputStream);
                    while (inputStream.available() > 0) {
                        this.name = inputStream.readUTF();
                    }
                    this.nameBasicArrayList.add(smallIntegerSingletonFactory.getAt(id));
                }
            }
        } catch (JException e) {
            this.save(abeClientInformation, gameInfo, this.name);
            this.logUtil.putF(jstr(new StringMaker().append(this.commonStrings.EXCEPTION_LABEL).append(ExceptionUtil.getInstance().getStackTrace(e))), this, this.commonStrings.LOAD);
        } finally { (){
            try {
                if (recordStore !is null) {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.LOAD);
                    recordStore.closeRecordStore();
                }
            } catch (RecordStoreException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e);
            } }();
        }
        return this.name;
    }
    

    void save(AbeClientInformationInterface abeClientInformation, GameInfo gameInfo, string name)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            this.logUtil.putF(jstr(new StringMaker().append("Saving: ").append(name)), this, this.commonStrings.SAVE);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
            outputStream.writeUTF(name);
            byte[] savedGameBytes = byteArrayOutputStream.toByteArray();
            recordStore.addRecord(savedGameBytes, 0, cast(int) savedGameBytes.length);
            this.name = name;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
        } finally { (){
            try {
                if (recordStore !is null) {
                    PreLogUtil.put("Closing RecordStore", this, this.commonStrings.SAVE);
                    recordStore.closeRecordStore();
                }
            } catch (RecordStoreException e) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            } }();
        }
    }
}

