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
module org_allbinary_game_input_PlatformFormInputMappingFactory;

import jall;
static import org_allbinary_game_input_mapping_InputToGameKeyMapping;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_input_GameKeyFactory;

class PlatformFormInputMappingFactory : JObjectBase
{
    alias InputToGameKeyMapping = org_allbinary_game_input_mapping_InputToGameKeyMapping.InputToGameKeyMapping;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameKeyFactory = org_allbinary_game_input_GameKeyFactory.GameKeyFactory;
    LogUtil logUtil;
    private InputToGameKeyMapping inputToGameKeyMapping;
    private static __gshared JObject jcell_instance;
    private static ref JObject instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = NullUtil.getInstance().NULL_OBJECT;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_PlatformFormInputMappingFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.inputToGameKeyMapping = InputToGameKeyMapping.getNullInstance();
}

this()
{
    this.jfields_PlatformFormInputMappingFactory();
}
    

    static PlatformFormInputMappingFactory getInstance()
    {
        if (PlatformFormInputMappingFactory.instance is NullUtil.getInstance().NULL_OBJECT) {
            PlatformFormInputMappingFactory.instance = new PlatformFormInputMappingFactory();
        }
        return jcast!(PlatformFormInputMappingFactory)(PlatformFormInputMappingFactory.instance);
    }
    

    InputToGameKeyMapping getOrCreate()
    {
        try {
            if (this.inputToGameKeyMapping is InputToGameKeyMapping.getNullInstance()) {
                InputToGameKeyMapping inputToGameKeyMapping = new InputToGameKeyMapping();
                GameKeyFactory gameKeyFactory = GameKeyFactory.getInstance();
                inputToGameKeyMapping.add(gameKeyFactory.UP, gameKeyFactory.UP);
                inputToGameKeyMapping.add(gameKeyFactory.DOWN, gameKeyFactory.DOWN);
                inputToGameKeyMapping.add(gameKeyFactory.LEFT, gameKeyFactory.LEFT);
                inputToGameKeyMapping.add(gameKeyFactory.RIGHT, gameKeyFactory.RIGHT);
                inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, gameKeyFactory.GAME_A);
                this.inputToGameKeyMapping = inputToGameKeyMapping;
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
        }
        return this.inputToGameKeyMapping;
    }
}

