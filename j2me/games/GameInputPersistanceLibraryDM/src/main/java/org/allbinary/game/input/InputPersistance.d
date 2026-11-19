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
static import java_io_ByteArrayInputStream;
static import java_io_ByteArrayOutputStream;
static import java_io_DataInputStream;
static import java_io_DataOutputStream;
static import javax_microedition_rms_RecordEnumeration;
static import javax_microedition_rms_RecordStore;
static import org_allbinary_TsUtil;
static import org_allbinary_game_configuration_persistance_BasicPersitance;
static import org_allbinary_game_configuration_persistance_NullRecordComparator;
static import org_allbinary_game_configuration_persistance_NullRecordFilter;
static import org_allbinary_game_configuration_persistance_NullRecordStore;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_HashtableUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_GameKeyMappingFactory;
static import org_allbinary_game_input_InputFactory;

//GameInputPersistanceLibrary
class InputPersistance : org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance
{
    alias ByteArrayInputStream = java_io_ByteArrayInputStream.ByteArrayInputStream;
    alias ByteArrayOutputStream = java_io_ByteArrayOutputStream.ByteArrayOutputStream;
    alias DataInputStream = java_io_DataInputStream.DataInputStream;
    alias DataOutputStream = java_io_DataOutputStream.DataOutputStream;
    alias RecordEnumeration = javax_microedition_rms_RecordEnumeration.RecordEnumeration;
    alias RecordStore = javax_microedition_rms_RecordStore.RecordStore;
    alias TsUtil = org_allbinary_TsUtil.TsUtil;
    alias BasicPersitance = org_allbinary_game_configuration_persistance_BasicPersitance.BasicPersitance;
    alias NullRecordComparator = org_allbinary_game_configuration_persistance_NullRecordComparator.NullRecordComparator;
    alias NullRecordFilter = org_allbinary_game_configuration_persistance_NullRecordFilter.NullRecordFilter;
    alias NullRecordStore = org_allbinary_game_configuration_persistance_NullRecordStore.NullRecordStore;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias HashtableUtil = org_allbinary_util_HashtableUtil.HashtableUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias Input = org_allbinary_game_input_Input.Input;
    alias GameKeyMappingFactory = org_allbinary_game_input_GameKeyMappingFactory.GameKeyMappingFactory;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    private TsUtil tsUtil;
    private HashtableUtil hashtableUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_InputPersistance()
{
    this.tsUtil = TsUtil.getInstance();
    this.hashtableUtil = HashtableUtil.getInstance();
}
    

    this(string name)
    {
        super(name);
        this.jfields_InputPersistance();
    }
    

    void loadAll(AbeClientInformationInterface abeClientInformation)
    {
        RecordStore recordStore = NullRecordStore.NULL_RECORD_STORE;
        try {
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            RecordEnumeration recordEnum = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true);
            long gameActionInputId;
            long inputId;
            Input gameActionInput;
            Input input;
            ABHashtable hashtable;
            GameKeyMappingFactory gameKeyFactory = GameKeyMappingFactory.getInstance();
            StringMaker stringBuffer = new StringMaker();
            InputFactory inputFactory = InputFactory.getInstance();
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            StdUtil stdUtil = StdUtil.getInstance();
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
                    hashtable = stdUtil.createHashtable();
                    int value;
                    while (inputStream.available() > 0) {
                        string gameActionInputIdAsString = inputStream.readUTF();
                        value = Integer.parseInt(gameActionInputIdAsString);
                        gameActionInputId = cast(long) (value);
                        inputStream.readUTF();
                        value = Integer.parseInt(inputStream.readUTF());
                        inputId = cast(long) (value);
                        gameActionInput = gameKeyFactory.getGameKey(cast(int) (gameActionInputId));
                        input = inputFactory.getInstanceById(cast(int) (inputId));
                        if (input is inputFactory.NO_INPUT || gameActionInput is null) {
                            stringBuffer.delete_(0, stringBuffer.length());
                            if (input is inputFactory.NO_INPUT) {
                                stringBuffer.append(this.persistanceStrings.ERROR_LOADING_ID);
                                stringBuffer.appendlong(inputId);
                                stringBuffer.append(this.persistanceStrings.GAME_ACTION_INPUT);
                                stringBuffer.appendlong(gameActionInputId);
                                PreLogUtil.put(jstr(stringBuffer), this, this.persistanceStrings.LOAD_ALL);
                            }
                            if (gameActionInput is null) {
                                stringBuffer.delete_(0, stringBuffer.length());
                                stringBuffer.append(this.persistanceStrings.ERROR_LOADING);
                                stringBuffer.appendlong(gameActionInputId);
                                stringBuffer.append(this.persistanceStrings.ID);
                                stringBuffer.appendlong(inputId);
                                PreLogUtil.put(jstr(stringBuffer), this, this.persistanceStrings.LOAD_ALL);
                            }
                        } else {
                        }
                        hashtable.put(input, gameActionInput);
                    }
                    this.valueList.add(hashtable);
                    this.idList.add(smallIntegerSingletonFactory.getAt(id));
                } else {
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
            StringMaker stringBuffer = new StringMaker();
            PreLogUtil.put(jstr(stringBuffer.append(this.persistanceStrings.SAVING).append(StringUtil.getInstance().toString(hashtable))), this, this.commonStrings.SAVE);
            recordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
            Input gameActionInput;
            BasicArrayList list;
            Input input;
            byte[] savedGameBytes;
            CommonSeps commonSeps = CommonSeps.getInstance();
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            JObject[] inputObjectArray = this.hashtableUtil.getKeysAsArray(hashtable);
            int size = cast(int) inputObjectArray.length;
            for (int index = 0; index < size; index++) {
                gameActionInput = jcast!(Input)(inputObjectArray[index]);
                list = jcast!(BasicArrayList)(hashtable.get(inputObjectArray[index]));
                for (int index2 = 0; index2 < list.size(); index2++) {
                    string gameActionInputIdAsString = jstr(smallIntegerSingletonFactory.getAt(gameActionInput.getId()));
                    outputStream.writeUTF(gameActionInputIdAsString);
                    outputStream.writeUTF(commonSeps.EQUALS);
                    input = jcast!(Input)(list.objectArray[index2]);
                    string inputIdAsString = jstr(smallIntegerSingletonFactory.getAt(input.getId()));
                    outputStream.writeUTF(inputIdAsString);
                }
            }
            savedGameBytes = byteArrayOutputStream.toByteArray();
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
}

