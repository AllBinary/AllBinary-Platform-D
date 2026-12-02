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
module org_allbinary_game_input_J2MEGameInputMapping;

import jall;
static import org_allbinary_game_configuration_persistance_GamePersistanceStrings;
static import org_allbinary_game_input_mapping_PersistentInputMapping;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_input_J2MEKeyFactory;
static import org_allbinary_game_input_GameKeyFactory;
static import org_allbinary_game_input_Input;

class J2MEGameInputMapping : org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping
{
    alias GamePersistanceStrings = org_allbinary_game_configuration_persistance_GamePersistanceStrings.GamePersistanceStrings;
    alias PersistentInputMapping = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias J2MEKeyFactory = org_allbinary_game_input_J2MEKeyFactory.J2MEKeyFactory;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    alias Input = org_allbinary_game_input_Input.Input;
    static if (__traits(hasMember, org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping, "init_") && __traits(getOverloads, org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping, "init_").length > 0) alias init_ = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping.init_;
    static if (__traits(hasMember, org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping, "isDelete") && __traits(getOverloads, org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping, "isDelete").length > 0) alias isDelete = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping.isDelete;
    static if (__traits(hasMember, org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping, "isSystemInput") && __traits(getOverloads, org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping, "isSystemInput").length > 0) alias isSystemInput = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping.isSystemInput;
    

    this()
    {
        super(GamePersistanceStrings.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID);
    }
    

    override void init_(AbeClientInformationInterface abeClientInformation)
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        J2MEKeyFactory.getInstance().init_();
        super.init_(abeClientInformation);
        if (this.getTotalMapped() == 0 || this.isDefaultNew()) {
            this.getInputMapping().addMapping(this.getDefault());
            this.save(abeClientInformation);
        }
    }
    

    override bool isDelete(Input input)
    {
        if (input is GameKeyFactory.getInstance().GAME_D) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    override bool isSystemInput(Input input)
    {
        return false;
    }
}

