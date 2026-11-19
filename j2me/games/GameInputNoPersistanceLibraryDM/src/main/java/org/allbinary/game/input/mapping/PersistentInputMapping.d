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
module org_allbinary_game_input_mapping_PersistentInputMapping;

import jall;
static import java_util_Enumeration;
static import org_allbinary_game_configuration_persistance_GamePersistanceStrings;
static import org_allbinary_game_input_Input;
static import org_allbinary_game_input_InputPersistance;
static import org_allbinary_game_input_mapping_event_InputMappingEvent;
static import org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface;
static import org_allbinary_game_input_mapping_event_NullInputMappingEventListener;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_EnumerationUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;

//GameInputNoPersistanceLibrary
class PersistentInputMapping : JObjectBase
{
    alias Enumeration = java_util_Enumeration.Enumeration;
    alias GamePersistanceStrings = org_allbinary_game_configuration_persistance_GamePersistanceStrings.GamePersistanceStrings;
    alias Input = org_allbinary_game_input_Input.Input;
    alias InputPersistance = org_allbinary_game_input_InputPersistance.InputPersistance;
    alias InputMappingEvent = org_allbinary_game_input_mapping_event_InputMappingEvent.InputMappingEvent;
    alias InputMappingEventListenerInterface = org_allbinary_game_input_mapping_event_InputMappingEventListenerInterface.InputMappingEventListenerInterface;
    alias NullInputMappingEventListener = org_allbinary_game_input_mapping_event_NullInputMappingEventListener.NullInputMappingEventListener;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias EnumerationUtil = org_allbinary_util_EnumerationUtil.EnumerationUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    LogUtil logUtil;
    CommonStrings commonStrings;
    private EnumerationUtil enumerationUtil;
    private InputToGameKeyMapping inputMapping;
    private InputMappingEventListenerInterface inputMappingEventListenerInterface;
    private InputPersistance inputPersistance;
    private InputMappingEvent inputMappingEvent;
    private static __gshared JObject jcell_instance;
    static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PersistentInputMapping()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.enumerationUtil = EnumerationUtil.getInstance();
    this.inputMapping = new InputToGameKeyMapping();
    this.inputMappingEventListenerInterface = NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER;
    this.inputMappingEvent = new InputMappingEvent(this);
}
    

    static PersistentInputMapping getNullInstance()
    {
        if (PersistentInputMapping.instance is NullUtil.getInstance().NULL_OBJECT) {
            PersistentInputMapping.instance = new PersistentInputMapping(GamePersistanceStrings.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID);
        }
        return jcast!(PersistentInputMapping)(PersistentInputMapping.instance);
    }
    

    this(string name)
    {
        this.jfields_PersistentInputMapping();
        this.inputPersistance = new InputPersistance(name);
    }
    

    int getTotalMapped()
    {
        return this.getInputMapping().getHashtable().size();
    }
    

    bool isDefaultNew()
    {
        return false;
    }
    

    InputToGameKeyMapping getDefault()
    {
        return InputToGameKeyMapping.getNullInstance();
    }
    

    void setDefault(AbeClientInformationInterface abeClientInformation)
    {
        this.getInputMapping().removeAll();
        this.getInputMapping().addMapping(this.getDefault());
        this.save(abeClientInformation);
    }
    

    void update(AbeClientInformationInterface abeClientInformation)
    {
        this.inputPersistance.deleteAll(abeClientInformation);
        this.save(abeClientInformation);
    }
    

    void save(AbeClientInformationInterface abeClientInformation)
    {
        this.inputPersistance.save(abeClientInformation, this.getInputMapping().getHashtable());
        this.inputMappingEvent.setInputToGameKeyMapping(this.getInputMapping());
        if (this.getInputMappingEventListenerInterface() !is null) {
            this.getInputMappingEventListenerInterface().onInputMappingEvent(this.inputMappingEvent);
        }
    }
    

    void init_(AbeClientInformationInterface abeClientInformation)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        try {
            this.inputPersistance.loadAll(abeClientInformation);
        } catch (JException e) {
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            this.inputPersistance.deleteRecoreStore(abeClientInformation);
            this.setDefault(abeClientInformation);
            this.inputPersistance.loadAll(abeClientInformation);
        }
        BasicArrayList list = this.inputPersistance.getList();
        int totalMappedTo = 0;
        int size = list.size();
        ABHashtable hashtable;
        Enumeration enumeration;
        Input mappedToInput;
        Input gameActionInput;
        for (int index = 0; index < size; index++) {
            hashtable = jcast!(ABHashtable)(list.objectArray[index]);
            enumeration = hashtable.keys();
            while (this.enumerationUtil.hasMoreElements(enumeration)) {
                mappedToInput = jcast!(Input)(this.enumerationUtil.nextElement(enumeration));
                gameActionInput = jcast!(Input)(hashtable.get(mappedToInput));
                totalMappedTo++;
                this.getInputMapping().add(gameActionInput, mappedToInput);
            }
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("End - Total Loaded Keys Mapped: ");
        stringBuffer.appendint(this.getTotalMapped());
        stringBuffer.append(" to: ");
        stringBuffer.appendint(totalMappedTo);
        this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.INIT);
    }
    

    void setInputMappingEventListenerInterface(InputMappingEventListenerInterface inputMappingEventListenerInterface)
    {
        this.inputMappingEventListenerInterface = inputMappingEventListenerInterface;
    }
    

    private InputMappingEventListenerInterface getInputMappingEventListenerInterface()
    {
        return this.inputMappingEventListenerInterface;
    }
    

    InputToGameKeyMapping getInputMapping()
    {
        return this.inputMapping;
    }
    

    bool isDelete(Input input)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
    

    bool isSystemInput(Input input)
    {
        throw jthrowable(new JException(this.commonStrings.NOT_IMPLEMENTED));
    }
}

