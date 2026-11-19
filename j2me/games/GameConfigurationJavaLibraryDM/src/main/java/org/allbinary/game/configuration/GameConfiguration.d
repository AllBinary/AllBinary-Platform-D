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
module org_allbinary_game_configuration_GameConfiguration;

import jall;
static import org_allbinary_game_configuration_event_GameFeatureEvent;
static import org_allbinary_game_configuration_event_GameFeatureEventHandler;
static import org_allbinary_logic_java_bool_BooleanFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_game_configuration_GameConfigurationSingleton;

class GameConfiguration : JObjectBase
{
    alias GameFeatureEvent = org_allbinary_game_configuration_event_GameFeatureEvent.GameFeatureEvent;
    alias GameFeatureEventHandler = org_allbinary_game_configuration_event_GameFeatureEventHandler.GameFeatureEventHandler;
    alias BooleanFactory = org_allbinary_logic_java_bool_BooleanFactory.BooleanFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias GameConfigurationSingleton = org_allbinary_game_configuration_GameConfigurationSingleton.GameConfigurationSingleton;
    private string name;
    private Integer defaultValue;
    private Integer value;
    private Integer minValue;
    private Integer maxValue;
    private Boolean modifiable;
    private static __gshared Integer jcell_MIN_VALUE;
    private static ref Integer MIN_VALUE() { jclinit(); return jcell_MIN_VALUE; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_MIN_VALUE = new Integer(Integer.MIN_VALUE);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameConfiguration()
{
    this.name = StringUtil.getInstance().EMPTY_STRING;
    this.defaultValue = SmallIntegerSingletonFactory.getInstance().getAt(0);
    this.value = GameConfiguration.MIN_VALUE;
    this.minValue = this.defaultValue;
    this.maxValue = this.defaultValue;
    this.modifiable = BooleanFactory.getInstance().TRUE;
}
    

    this(string name, Integer defaultValue, Integer minValue, Integer maxValue)
    {
        this.jfields_GameConfiguration();
        this.setName(name);
        this.setDefaultValue(defaultValue);
        this.value = this.getDefaultValue();
        this.setMinValue(minValue);
        this.setMaxValue(maxValue);
        GameConfigurationSingleton.getInstance().getHashtable().put(this.getName(), this);
    }
    

    void setValue(Integer value)
    {
        if (this.value != value) {
            Integer oldValue = this.value;
            this.value = value;
            GameFeatureEventHandler.getInstance().fireEvent(new GameFeatureEvent(this, jstr(new StringMaker().append(this.name).append(" value: from: ").appendint(cast(int) (oldValue.intValue())).append(" to ").appendint(cast(int) (this.value.intValue())))));
        }
    }
    

    Integer getValue()
    {
        return this.value;
    }
    

    void setMaxValue(Integer maxValue)
    {
        this.maxValue = maxValue;
    }
    

    Integer getMaxValue()
    {
        return this.maxValue;
    }
    

    void setMinValue(Integer minValue)
    {
        this.minValue = minValue;
    }
    

    Integer getMinValue()
    {
        return this.minValue;
    }
    

    void setName(string name)
    {
        this.name = name;
    }
    

    string getName()
    {
        return this.name;
    }
    

    void setDefaultValue(Integer defaultValue)
    {
        this.defaultValue = defaultValue;
    }
    

    Integer getDefaultValue()
    {
        return this.defaultValue;
    }
    

    void setDefault()
    {
        this.setValue(this.getDefaultValue());
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Name: ");
        stringBuffer.append(this.name);
        stringBuffer.append(" Min: ");
        stringBuffer.appendint(cast(int) (this.getMinValue().intValue()));
        stringBuffer.append(" Max: ");
        stringBuffer.appendint(cast(int) (this.getMaxValue().intValue()));
        stringBuffer.append(" Value: ");
        stringBuffer.appendint(cast(int) (this.getValue().intValue()));
        stringBuffer.append(" Default: ");
        stringBuffer.appendint(cast(int) (this.getDefaultValue().intValue()));
        stringBuffer.append(" Modifiable: ");
        stringBuffer.appendboolean(this.isModifiable().booleanValue());
        return jstr(stringBuffer);
    }
    

    void setModifiable(Boolean modifiable)
    {
        this.modifiable = modifiable;
    }
    

    Boolean isModifiable()
    {
        return this.modifiable;
    }
}

