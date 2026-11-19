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
module org_allbinary_game_configuration_persistance_BasicPersitance;

import jall;
static import javax_microedition_rms_RecordStore;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_persistance_PlatformRecordIdUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_configuration_persistance_PersistanceStrings;
static import org_allbinary_game_configuration_persistance_NullRecordStore;

class BasicPersitance : JObjectBase
{
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias PlatformRecordIdUtil = org_allbinary_persistance_PlatformRecordIdUtil.PlatformRecordIdUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias PersistanceStrings = org_allbinary_game_configuration_persistance_PersistanceStrings.PersistanceStrings;
    alias NullRecordStore = org_allbinary_game_configuration_persistance_NullRecordStore.NullRecordStore;
    LogUtil logUtil;
    CommonStrings commonStrings;
    PersistanceStrings persistanceStrings;
    private PlatformRecordIdUtil platformRecordIdUtil;
    private string recordId;
    BasicArrayList valueList;
    BasicArrayList idList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicPersitance()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.persistanceStrings = PersistanceStrings.getInstance();
    this.platformRecordIdUtil = PlatformRecordIdUtil.getInstance();
    this.valueList = new BasicArrayListD();
    this.idList = new BasicArrayListD();
}
    

    this(string recordId)
    {
        this.jfields_BasicPersitance();
        this.recordId = recordId;
    }
    

    void deleteRecoreStore(AbeClientInformationInterface abeClientInformation)
    {
        RecordStore.deleteRecordStore(this.getRecordId(abeClientInformation));
    }
    

    void deleteAll(AbeClientInformationInterface abeClientInformation)
    {
        int size = this.idList.size();
        for (int index = 0; index < size; index++) {
            Integer integer = jcast!(Integer)(this.idList.objectArray[index]);
            this.delete_(abeClientInformation, integer.intValue());
        }
        this.clear();
    }
    

    void delete_(AbeClientInformationInterface abeClientInformation, int deleteId)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            this.logUtil.putF(jstr(new StringMaker().append(this.persistanceStrings.DELETING_WITH_ID).appendint(deleteId)), this, this.commonStrings.delete_);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            recordStore.deleteRecord(deleteId);
        } catch (JException e) {
            throw jthrowable(e);
        } finally {
            if (recordStore !is null) {
                PreLogUtil.put(this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.delete_);
                recordStore.closeRecordStore();
            }
        }
    }
    

    string getRecordId(AbeClientInformationInterface abeClientInformation)
    {
        return this.platformRecordIdUtil.getRecordId(abeClientInformation, this.recordId);
    }
    

    BasicArrayList getList()
    {
        return this.valueList;
    }
    

    BasicArrayList getIds()
    {
        return this.idList;
    }
    

    void clear()
    {
        this.valueList.clear();
        this.idList.clear();
    }
}

