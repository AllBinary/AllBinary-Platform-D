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
module org_allbinary_game_input_PlatformInputMappingFactory;

import jall;
static import org_allbinary_game_input_mapping_PersistentInputMapping;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_MotionLaptopGameInputMapping;

class PlatformInputMappingFactory : JObjectBase
{
    alias PersistentInputMapping = org_allbinary_game_input_mapping_PersistentInputMapping.PersistentInputMapping;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias MotionLaptopGameInputMapping = org_allbinary_game_input_MotionLaptopGameInputMapping.MotionLaptopGameInputMapping;
    LogUtil logUtil;
    private PersistentInputMapping inputToGameKeyMapping;
    private static __gshared PlatformInputMappingFactory jcell_instance;
    private static ref PlatformInputMappingFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PlatformInputMappingFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlatformInputMappingFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.inputToGameKeyMapping = PersistentInputMapping.getNullInstance();
}

this()
{
    this.jfields_PlatformInputMappingFactory();
}
    

    static PlatformInputMappingFactory getInstance()
    {
        return PlatformInputMappingFactory.instance;
    }
    

    PersistentInputMapping getPersistentInputMappingInstance()
    {
        try {
            if (this.inputToGameKeyMapping is PersistentInputMapping.getNullInstance()) {
                this.inputToGameKeyMapping = new MotionLaptopGameInputMapping();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.inputToGameKeyMapping;
    }
}

