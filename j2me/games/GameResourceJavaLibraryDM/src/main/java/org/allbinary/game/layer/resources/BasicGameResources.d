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
module org_allbinary_game_layer_resources_BasicGameResources;

import jall;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_resources_GameGraphicsResourceUtil;

class BasicGameResources : JObjectBase
{
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameGraphicsResourceUtil = org_allbinary_game_layer_resources_GameGraphicsResourceUtil.GameGraphicsResourceUtil;
    LogUtil logUtil;
    string RESOURCE;
    string RESOURCE_DESTROY;
    private static __gshared StringMaker jcell_stringBuffer;
    static ref StringMaker stringBuffer() { jclinit(); return jcell_stringBuffer; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_stringBuffer = new StringMaker();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_BasicGameResources()
{
    this.logUtil = LogUtil.getInstance();
    this.RESOURCE = StringUtil.getInstance().EMPTY_STRING;
    this.RESOURCE_DESTROY = StringUtil.getInstance().EMPTY_STRING;
}
    

    this()
    {
        this.jfields_BasicGameResources();
    }
    

    void init_(string ROOT, string[] SIZE)
    {
        try {
            int scale = GameConfigurationCentral.getInstance().SCALE.getValue().intValue();
            if (scale > 1 && scale - 1 < cast(int) SIZE.length) {
                this.append(ROOT, SIZE[scale - 1]);
            } else {
                throw jthrowable(new JException(jstr(new StringMaker().append("Invalid Value: ").appendint(scale))));
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
        }
    }
    

    void append(string ROOT, string sizeString)
    {
        string DESTROY = "_destroy";
        string string_ = this.getString();
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(string_);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE = jstr(BasicGameResources.stringBuffer);
        BasicGameResources.stringBuffer.delete_(0, BasicGameResources.stringBuffer.length());
        BasicGameResources.stringBuffer.append(ROOT);
        BasicGameResources.stringBuffer.append(DESTROY);
        BasicGameResources.stringBuffer.append(string_);
        BasicGameResources.stringBuffer.append(sizeString);
        this.RESOURCE_DESTROY = jstr(BasicGameResources.stringBuffer);
    }
    

    string getString()
    {
        return GameGraphicsResourceUtil.getInstance().getName();
    }
}

