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
module org_allbinary_game_combat_weapon_WeaponProperties;

import jall;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_logic_math_BasicDecimal;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_combat_weapon_SimpleWeaponProperties;

class WeaponProperties : org_allbinary_game_combat_weapon_SimpleWeaponProperties.SimpleWeaponProperties
{
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias BasicDecimal = org_allbinary_logic_math_BasicDecimal.BasicDecimal;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias SimpleWeaponProperties = org_allbinary_game_combat_weapon_SimpleWeaponProperties.SimpleWeaponProperties;
    private long reloadTime;
    private long targetingTime;
    private BasicDecimal speed;
    private long MAX = 10240L;
    private short ZERO = 0;
    private static __gshared WeaponProperties jcell_NULL_WEAPON_PROPERTIES;
    static ref WeaponProperties NULL_WEAPON_PROPERTIES() { jclinit(); return jcell_NULL_WEAPON_PROPERTIES; }
    private static __gshared bool jcell_messageSent;
    private static ref bool messageSent() { jclinit(); return jcell_messageSent; }
    enum string DAMAGE = "Damage: ";
    enum string RANGE = "Range: ";
    enum string RELOAD = "Reload: ";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_WEAPON_PROPERTIES = new WeaponProperties(0L, 0L, 0L, 0, cast(short) (0));
    jcell_messageSent = false;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_WeaponProperties()
{
    this.speed = BasicDecimal.ZERO_BIGDECIMAL;
}
    

    this(long reloadTime, long targetingTime, long speed, int damage, short dissipation)
    {
        this.jfields_WeaponProperties();
        if (speed < this.MAX && speed != 0L && !WeaponProperties.messageSent) {
            string MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ";
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(jstr(new StringMaker().append(MESSAGE).appendlong(speed)), this, commonStrings.CONSTRUCTOR);
            WeaponProperties.messageSent = true;
        }
        this.setReloadTime(reloadTime);
        this.setTargetingTime(targetingTime);
        this.setDamage(damage);
        this.setDissipation(dissipation);
        this.setSpeed(new BasicDecimal(speed));
        if (dissipation != this.ZERO) {
            long unscaledDamage = this.speed.getUnscaled() * cast(long) (damage);
            int scaledDissipation = cast(int) (dissipation) * this.speed.getScaledFactorValue();
            long value = (unscaledDamage / cast(long) (scaledDissipation));
            this.setRange(cast(int) ((value * 9L)) / 10);
        }
    }
    

    private void setReloadTime(long reloadTime)
    {
        this.reloadTime = reloadTime;
    }
    

    long getReloadTime()
    {
        return this.reloadTime;
    }
    

    private void setTargetingTime(long targetingTime)
    {
        this.targetingTime = targetingTime;
    }
    

    long getTargetingTime()
    {
        return this.targetingTime;
    }
    

    BasicDecimal getSpeed()
    {
        return this.speed;
    }
    

    void setSpeed(BasicDecimal speed)
    {
        this.speed = speed;
    }
    

    int getDamageI(int range)
    {
        return this.getDamage() - ((cast(int) (this.getDissipation()) * range) / this.speed.getScaled());
    }
    

    string[] toStringArray()
    {
        int index = 0;
        string[] stringArray = new string[](3);
        StringMaker stringBuffer = new StringMaker();
        stringArray[index++] = jstr(stringBuffer.append(WeaponProperties.DAMAGE).appendint(this.getDamage()));
        stringBuffer.delete_(0, stringBuffer.length());
        stringArray[index++] = jstr(stringBuffer.append(WeaponProperties.RANGE).appendint(this.getRange()));
        stringBuffer.delete_(0, stringBuffer.length());
        stringArray[index++] = jstr(stringBuffer.append(WeaponProperties.RELOAD).appendlong(this.getReloadTime()));
        return stringArray;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(WeaponProperties.DAMAGE).appendint(this.getDamage());
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(WeaponProperties.RANGE).appendint(this.getRange());
        stringBuffer.append(CommonSeps.getInstance().SPACE);
        stringBuffer.append(WeaponProperties.RELOAD).appendlong(this.getReloadTime());
        return jstr(stringBuffer);
    }
}

