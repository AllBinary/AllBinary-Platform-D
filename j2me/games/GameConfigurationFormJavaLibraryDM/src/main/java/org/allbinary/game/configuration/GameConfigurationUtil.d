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
module org_allbinary_game_configuration_GameConfigurationUtil;

import jall;
static import javax_microedition_lcdui_Item;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_configuration_GameConfigurationSingleton;
static import org_allbinary_game_configuration_GameConfiguration;
static import org_allbinary_game_configuration_GameOptionsForm;
static import org_allbinary_game_configuration_GameConfigurationGauge;
static import org_allbinary_game_configuration_GameConfigurationCentral;

class GameConfigurationUtil : JObjectBase
{
    alias Item = javax_microedition_lcdui_Item.Item;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GameConfigurationSingleton = org_allbinary_game_configuration_GameConfigurationSingleton.GameConfigurationSingleton;
    alias GameConfiguration = org_allbinary_game_configuration_GameConfiguration.GameConfiguration;
    alias GameOptionsForm = org_allbinary_game_configuration_GameOptionsForm.GameOptionsForm;
    alias GameConfigurationGauge = org_allbinary_game_configuration_GameConfigurationGauge.GameConfigurationGauge;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    LogUtil logUtil;
    private CommonStrings commonStrings;
    private string GAUGE_UPDATE = "Gauge Update: ";
    private string FROM = " from: ";
    private string TO = " to: ";
    private int COMPETITION_VALUE = 1;
    private static __gshared GameConfigurationUtil jcell_instance;
    private static ref GameConfigurationUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GameConfigurationUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GameConfigurationUtil()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
}

this()
{
    this.jfields_GameConfigurationUtil();
}
    

    static GameConfigurationUtil getInstance()
    {
        return GameConfigurationUtil.instance;
    }
    

    void change(GameOptionsForm gameOptionsForm, GameConfigurationGauge gauge)
    {
        this.update(gauge);
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfiguration gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        this.updateChallange(gameOptionsForm, gameConfiguration);
    }
    

    void update(GameConfigurationGauge gauge)
    {
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfiguration gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        Integer value = smallIntegerSingletonFactory.getAt(gauge.getValue() + gameConfiguration.getMinValue().intValue());
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(this.GAUGE_UPDATE);
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.FROM);
        stringBuffer.appendint(cast(int) (gameConfiguration.getValue().intValue()));
        stringBuffer.append(this.TO);
        stringBuffer.appendint(cast(int) (value.intValue()));
        this.logUtil.putF(jstr(stringBuffer), this, this.commonStrings.UPDATE);
        gameConfiguration.setValue(value);
    }
    

    void setDefault(GameConfigurationGauge gauge)
    {
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfiguration gameConfiguration = gameConfigurationSingleton.getInstanceByName(gauge.getLabel());
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append("Gauge Default: ");
        stringBuffer.append(gameConfiguration.getName());
        stringBuffer.append(this.TO);
        stringBuffer.appendint(cast(int) (gameConfiguration.getDefaultValue().intValue()));
        this.logUtil.putF(jstr(stringBuffer), this, "setDefault");
        gauge.setValue(gameConfiguration.getDefaultValue().intValue() - gameConfiguration.getMinValue().intValue());
        gameConfiguration.setValue(gameConfiguration.getDefaultValue());
    }
    

    void updateChallange(GameOptionsForm gameOptionsForm, GameConfiguration gameConfiguration)
    {
        GameConfigurationSingleton gameConfigurationSingleton = GameConfigurationSingleton.getInstance();
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        if (gameConfiguration is gameConfigurationCentral.CHALLENGE_LEVEL) {
            this.logUtil.putF(this.commonStrings.START, this, "updateChallange");
            gameConfigurationCentral.COLLIDE_DAMAGE.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue(gameConfiguration.getValue());
            int size = gameOptionsForm.size();
            for (int index = 0; index < size; index++) {
                Item item = jcast!(Item)(gameOptionsForm.get(index));
                if ((jcast!(GameConfigurationGauge)(item) !is null)) {
                    GameConfigurationGauge gauge = jcast!(GameConfigurationGauge)(item);
                    string name = item.getLabel();
                    GameConfiguration nextGameConfiguration = gameConfigurationSingleton.getInstanceByName(name);
                    if (nextGameConfiguration is gameConfigurationCentral.COLLIDE_DAMAGE) {
                        gauge.setValue(gameConfigurationCentral.COLLIDE_DAMAGE.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    } else if (nextGameConfiguration is gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL) {
                        gauge.setValue(gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    } else if (nextGameConfiguration is gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL) {
                        gauge.setValue(gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    } else if (nextGameConfiguration is gameConfigurationCentral.SPEED_CHALLENGE_LEVEL) {
                        gauge.setValue(gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue().intValue() - gameConfiguration.getMinValue().intValue());
                    }
                }
            }
        }
    }
    

    void updateCompetitionValue()
    {
        this.logUtil.putF(this.commonStrings.START, this, "updateCompetitionValue");
        GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
        this.COMPETITION_VALUE = gameConfigurationCentral.COLLIDE_DAMAGE.getValue().intValue() + gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue().intValue() + gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue().intValue() + gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue().intValue();
        this.COMPETITION_VALUE = (this.COMPETITION_VALUE >> 2);
    }
    

    int getCompetitionValue()
    {
        return this.COMPETITION_VALUE;
    }
}

