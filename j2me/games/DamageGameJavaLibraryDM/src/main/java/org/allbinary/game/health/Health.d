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
module org_allbinary_game_health_Health;

import jall;
static import org_allbinary_logic_communication_log_ForcedLogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_game_health_HealthInterface;
static import org_allbinary_game_health_NullHealthListener;
static import org_allbinary_game_health_HealthListenerInterface;

class Health : JObjectBase, org_allbinary_game_health_HealthInterface.HealthInterface
{
    alias ForcedLogUtil = org_allbinary_logic_communication_log_ForcedLogUtil.ForcedLogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias HealthInterface = org_allbinary_game_health_HealthInterface.HealthInterface;
    alias NullHealthListener = org_allbinary_game_health_NullHealthListener.NullHealthListener;
    alias HealthListenerInterface = org_allbinary_game_health_HealthListenerInterface.HealthListenerInterface;
    private int health;
    private int maxHealth;
    private HealthListenerInterface healthListenerInterface;
    private static __gshared Health jcell_NULL_HEALTH;
    static ref Health NULL_HEALTH() { jclinit(); return jcell_NULL_HEALTH; }
    enum string NAME = "Health Resource";
    enum string HEALTH_LABEL = "Health: ";
    enum string MAX_HEALTH_LABEL = " Max: ";
private static __gshared bool jclinitDone;
static void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_HEALTH = new Health(0);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_Health()
{
    this.healthListenerInterface = NullHealthListener.NULL_HEALTH_LISTENER;
}
    

    this(int maxHealth)
    {
        this.jfields_Health();
        this.setMaxHealth(maxHealth);
        this.setHealth(maxHealth);
    }
    

    void heal(int ahealth)
    {
        int newHealth = this.getHealth() + ahealth;
        if (newHealth > this.getMaxHealth()) {
            this.setHealth(this.getMaxHealth());
        } else {
            this.setHealth(newHealth);
        }
    }
    

    void healMax()
    {
        this.setHealth(this.getMaxHealth());
    }
    

    bool isDamaged()
    {
        if (this.getHealth() != this.getMaxHealth()) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void damage(int ahealth)
    {
        if (ahealth < 0) {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append("******* Trying to heal when damaging. Damage: ");
            stringBuffer.appendint(ahealth);
            stringBuffer.append(CommonSeps.getInstance().SPACE);
            stringBuffer.append(this.toString());
            ForcedLogUtil.log(jstr(stringBuffer), this);
            return;
        }
        int health = this.getHealth() - ahealth;
        this.setHealth(health);
    }
    

    bool isAlive()
    {
        if (this.getHealth() <= 0) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    int getMaxHealth()
    {
        return this.maxHealth;
    }
    

    void setMaxHealth(int maxHealth)
    {
        this.maxHealth = maxHealth;
    }
    

    void setHealth(int health)
    {
        if (health > this.getMaxHealth()) {
            this.health = this.getMaxHealth();
        } else if (health < 0) {
            this.health = 0;
        } else {
            this.health = health;
        }
        if (this.healthListenerInterface !is null) {
            this.healthListenerInterface.onHealthChange();
        }
    }
    

    int getHealth()
    {
        return this.health;
    }
    

    void addListener(HealthListenerInterface healthGraphic)
    {
        this.healthListenerInterface = healthGraphic;
    }
    

    override string toString()
    {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append(Health.HEALTH_LABEL);
        stringBuffer.appendint(this.health);
        stringBuffer.append(Health.MAX_HEALTH_LABEL);
        stringBuffer.appendint(this.maxHealth);
        return jstr(stringBuffer);
    }
}

